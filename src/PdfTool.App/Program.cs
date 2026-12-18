using System.Diagnostics;
using Microsoft.AspNetCore.StaticFiles;
using PdfTool.App;
using static PdfTool.App.Helpers;

var builder = WebApplication.CreateBuilder(args);
if (builder.Configuration["urls"] is null && Environment.GetEnvironmentVariable("ASPNETCORE_URLS") is null)
    builder.WebHost.UseUrls("http://127.0.0.1:5080");

var configuredUrls = builder.Configuration["urls"] ?? "http://127.0.0.1:5080";
using var instance = new SingleInstance(configuredUrls);
var browserWindow = new BrowserWindow(instance.Name);
if (!instance.IsPrimary)
{
    Console.WriteLine("PDF Tool is already running.");
    if (!args.Contains("--no-browser"))
    {
        var ready = instance.WaitForReady();
        System.Windows.Forms.MessageBox.Show(
            ready ? "PDF Tool is already running. Click OK to show its window."
                : "PDF Tool is already running but is still starting. Please try again shortly.",
            "PDF Tool", System.Windows.Forms.MessageBoxButtons.OK, System.Windows.Forms.MessageBoxIcon.Information);
        if (ready) browserWindow.Open(configuredUrls.Split(';', StringSplitOptions.RemoveEmptyEntries | StringSplitOptions.TrimEntries)[0]);
    }
    return;
}

builder.Services.AddSingleton<SettingsStore>();
builder.Services.AddSingleton<QpdfRunner>();
builder.Services.AddSingleton(new SemaphoreSlim(1, 1));

var app = builder.Build();
var buildId = File.ReadAllText(Path.Combine(AppContext.BaseDirectory, "build-id.txt")).Trim();
var uninstaller = Path.Combine(AppContext.BaseDirectory, "Uninstall.exe");
if (File.Exists(uninstaller)) buildId += ":" + File.GetLastWriteTimeUtc(uninstaller).Ticks;
app.MapOperations();
var DropRoot = Drop.Root;
try { if (Directory.Exists(DropRoot)) Directory.Delete(DropRoot, true); } catch { }
Directory.CreateDirectory(DropRoot);

// Local-only guard: loopback Host header (anti DNS-rebinding) and a custom header on writes (anti cross-site POST).
app.Use(async (ctx, next) =>
{
    var host = ctx.Request.Host.Host;
    if (host is not ("127.0.0.1" or "localhost" or "[::1]"))
    { ctx.Response.StatusCode = 403; return; }
    if (!HttpMethods.IsGet(ctx.Request.Method) && ctx.Request.Headers["X-PdfTool"] != "1")
    { ctx.Response.StatusCode = 403; return; }
    await next();
});

app.UseDefaultFiles();
var staticContentTypes = new FileExtensionContentTypeProvider();
staticContentTypes.Mappings[".mjs"] = "text/javascript";
staticContentTypes.Mappings[".bcmap"] = "application/octet-stream";
staticContentTypes.Mappings[".pfb"] = "application/octet-stream";
staticContentTypes.Mappings[".wasm"] = "application/wasm";
app.UseStaticFiles(new StaticFileOptions
{
    ContentTypeProvider = staticContentTypes,
    OnPrepareResponse = context =>
    {
        if (Path.GetExtension(context.File.Name) is ".html" or ".css" or ".js")
            context.Context.Response.Headers.CacheControl = "no-cache";
    }
});

app.MapGet("/api/changelog", async (HttpResponse response, CancellationToken ct) =>
{
    response.Headers.CacheControl = "no-store";
    try
    {
        var text = await File.ReadAllTextAsync(Path.Combine(AppContext.BaseDirectory, "CHANGELOG.md"), ct);
        if (string.IsNullOrWhiteSpace(text)) return Bad("The bundled changelog is empty.", 500);
        return Results.Ok(new { text });
    }
    catch (IOException ex) { return Bad($"Unable to read the bundled changelog: {ex.Message}", 500); }
    catch (UnauthorizedAccessException ex) { return Bad($"Unable to read the bundled changelog: {ex.Message}", 500); }
});

app.MapGet("/api/settings", (SettingsStore s, HttpResponse response) =>
{
    response.Headers.CacheControl = "no-store";
    var exe = s.QpdfExe();
    return Results.Ok(new
    {
        buildId,
        qpdf_path = s.Get("qpdf_path"),
        source_path = s.Get("source_path"),
        output_path = s.Get("output_path"),
        qpdfExe = exe,
        qpdfFound = File.Exists(exe),
        sourceExists = Directory.Exists(s.Get("source_path")),
        outputExists = Directory.Exists(s.Get("output_path")),
        sourceRoot = s.SourceRoot(),
        outputRoot = s.OutputRoot(),
        extracts = s.Get("extracts"),
        copies = s.Get("copies"),
        counters = new { merges = s.Get("merges"), rotates = s.Get("rotates"), watermarks = s.Get("watermarks"), attachments = s.Get("attachments"), multifileinsert = s.Get("multifileinsert"), multifilewatermark = s.Get("multifilewatermark"), multifileqr = s.Get("multifileqr"), mergemultifile = s.Get("mergemultifile") },
    });
});

app.MapPut("/api/settings", (Dictionary<string, string> body, SettingsStore s) =>
{
    var allowed = new[] { "qpdf_path", "source_path", "output_path" };
    s.Set(body.Where(kv => allowed.Contains(kv.Key)).ToDictionary(kv => kv.Key, kv => kv.Value?.Trim() ?? ""));
    return Results.Ok();
});

app.MapGet("/api/browse", (string? path, string? mode, SettingsStore s) =>
{
    var filesMode = mode == "file";
    try
    {
        if (string.IsNullOrWhiteSpace(path))
        {
            if (!filesMode)
                return Results.Ok(new { path = "", parent = (string?)null,
                    dirs = DriveInfo.GetDrives().Where(d => d.IsReady).Select(d => d.Name).ToArray(), files = Array.Empty<string>() });
            path = s.SourceRoot();
        }
        var full = Path.GetFullPath(path);
        if (!Directory.Exists(full)) return Bad("Folder not found.", 404);

        var parent = Path.GetDirectoryName(Path.TrimEndingDirectorySeparator(full));

        string[] Safe(Func<string[]> f) { try { return f(); } catch { return []; } }
        var dirs = Safe(() => Directory.GetDirectories(full))
            .Where(d => (new DirectoryInfo(d).Attributes & FileAttributes.Hidden) == 0)
            .Select(d => Path.GetFileName(d)).Order(StringComparer.OrdinalIgnoreCase).ToArray();
        var files = filesMode
            ? Safe(() => Directory.GetFiles(full, "*.pdf")).Select(f => Path.GetFileName(f)).Order(StringComparer.OrdinalIgnoreCase).ToArray()
            : [];
        return Results.Ok(new { path = full, parent, dirs, files });
    }
    catch (Exception ex) { return Bad(ex.Message); }
});

app.MapPost("/api/pdfinfo", async (PathRequest req, QpdfRunner q, CancellationToken ct) =>
{
    if (!ValidSource(req.Path, out var err)) return Bad(err);
    try { return Results.Ok(new { pages = await q.PageCountAsync(req.Path, ct) }); }
    catch (Exception ex) { return Bad(ex.Message); }
});

app.MapPost("/api/page-selection", async (PageSelectionRequest req, QpdfRunner q, CancellationToken ct) =>
{
    if (!ValidSource(req.Path, out var err)) return Bad(err);
    try
    {
        var pages = await q.PageCountAsync(req.Path, ct);
        var selected = req.AllPages || !string.IsNullOrWhiteSpace(req.Pages)
            ? PageRange.Expand(req.AllPages ? "" : req.Pages!, pages) : [];
        return Results.Ok(new { pages, selected });
    }
    catch (FormatException ex) { return Bad(ex.Message); }
    catch (OperationCanceledException) { return Bad("Cancelled.", 499); }
    catch (Exception ex) { return Bad(ex.Message, 500); }
});

app.MapPost("/api/extract", async (ExtractRequest req, SettingsStore s, QpdfRunner q, SemaphoreSlim gate, CancellationToken ct) =>
{
    if (!ValidSource(req.Path, out var err)) return Bad(err);
    if (!await gate.WaitAsync(0, ct)) return Bad("Another job is already running.", 409);
    try
    {
        var total = await q.PageCountAsync(req.Path, ct);
        if (!req.AllPages && string.IsNullOrWhiteSpace(req.Pages))
            return Bad("Oh dear! The page selection has not been made!");
        List<int> selected;
        try { selected = PageRange.Expand(req.AllPages ? "" : req.Pages ?? "", total); }
        catch (FormatException ex) { return Bad(ex.Message); }
        var separate = req.Separate || req.AllPages;
        var pageArg = req.AsIs && !req.AllPages ? req.Pages!.Trim() : string.Join(',', selected);

        var remaining = req.RemoveCopy ? PageRange.Complement(selected, total) : [];
        if (req.RemoveCopy && remaining.Count == 0)
            return Bad("Every page is selected, so a copy with the pages removed would be empty.");

        var outDir = s.OutputRoot();
        Directory.CreateDirectory(outDir);
        var name = SafeName(req.Name, Path.GetFileNameWithoutExtension(req.Path));
        var job = s.NextJob("extracts");
        var extractOut = Path.Combine(outDir, $"{name}-{job}-extracted.pdf");
        var removedOut = Path.Combine(outDir, $"{name}-{job}-modified.pdf");

        var created = new List<string>();
        var messages = new List<string>();
        var warning = false;

        var a = new List<string> { req.Path };
        if (separate) a.Add("--split-pages");
        a.AddRange(["--pages", ".", pageArg, "--", extractOut]);
        var r = await q.RunAsync(a, ct);
        if (!r.Success) return Bad($"qpdf failed (exit {r.ExitCode}): {r.Output}", 500);
        warning |= r.Warning; if (r.Output.Length > 0) messages.Add(r.Output);
        created.Add(separate ? $"{name}-{job}-extracted-<page>.pdf (one file per page)" : Path.GetFileName(extractOut));

        if (req.RemoveCopy)
        {
            r = await q.RunAsync([req.Path, "--pages", ".", string.Join(',', remaining), "--", removedOut], ct);
            if (!r.Success) return Bad($"Extract succeeded but the removed-pages copy failed (exit {r.ExitCode}): {r.Output}", 500);
            warning |= r.Warning; if (r.Output.Length > 0) messages.Add(r.Output);
            created.Add(Path.GetFileName(removedOut));
        }
        return Results.Ok(new { outputFolder = outDir, files = created, warning, messages, job, jobs = s.Get("extracts") });
    }
    catch (OperationCanceledException) { return Bad("Cancelled.", 499); }
    catch (Exception ex) { return Bad(ex.Message, 500); }
    finally { gate.Release(); }
});

app.MapPost("/api/insert", async (InsertRequest req, SettingsStore s, QpdfRunner q, SemaphoreSlim gate, CancellationToken ct) =>
{
    if (string.IsNullOrWhiteSpace(req.File2)) return Bad("Oh dear! The file 2 selection has not been made!");
    if (string.IsNullOrWhiteSpace(req.File1)) return Bad("Oh dear! The file 1 selection has not been made!");
    if (!ValidSource(req.File2, out var err)) return Bad("File 2: " + err);
    if (!ValidSource(req.File1, out err)) return Bad("File 1: " + err);
    var loc = req.Location?.ToLowerInvariant();
    if (loc is not ("start" or "end" or "before" or "after")) return Bad("Choose where to insert the pages.");
    if (!await gate.WaitAsync(0, ct)) return Bad("Another job is already running.", 409);
    try
    {
        var total1 = await q.PageCountAsync(req.File1, ct);
        var total2 = await q.PageCountAsync(req.File2, ct);
        List<int> selected;
        try { selected = PageRange.Expand(req.AllPages ? "" : req.Pages ?? "", total2); }
        catch (FormatException ex) { return Bad(ex.Message); }
        var pageArg = req.AsIs && !req.AllPages && !string.IsNullOrWhiteSpace(req.Pages) ? req.Pages.Trim() : string.Join(',', selected);

        var n = req.PageNo ?? 0;
        if (loc is "before" or "after")
        {
            if (n < 2) return Bad("Please add a page number (less than the file 1 size and larger than 1) for where to insert the copied pages.");
            if (n > total1) return Bad("The insertion page number is larger than the file 1 page count.");
        }
        var remaining = req.RemoveCopy ? PageRange.Complement(selected, total2) : [];
        if (req.RemoveCopy && remaining.Count == 0)
            return Bad("Every page of file 2 is selected, so a copy with the pages removed would be empty.");

        var outDir = s.OutputRoot();
        Directory.CreateDirectory(outDir);
        var name = SafeName(req.Name, Path.GetFileNameWithoutExtension(req.File1) + "-" + Path.GetFileNameWithoutExtension(req.File2));
        var job = s.NextJob("copies");
        var suffix = loc switch { "start" => "prepend", "end" => "append", _ => "inserted" };
        var outFile = Path.Combine(outDir, $"{name}-{job}-{suffix}.pdf");

        List<string> args2 = loc switch
        {
            "start" => [req.File1, "--pages", req.File2, pageArg, ".", "--", outFile],
            "end" => [req.File1, "--pages", ".", req.File2, pageArg, "--", outFile],
            _ => BeforeAfter(),
        };
        List<string> BeforeAfter()
        {
            var brk = loc == "before" ? n - 1 : n;
            var l = new List<string> { req.File1, "--pages", ".", $"1-{brk}", req.File2, pageArg };
            if (brk + 1 <= total1) l.AddRange([".", $"{brk + 1}-{total1}"]);
            l.AddRange(["--", outFile]);
            return l;
        }

        var created = new List<string>();
        var messages = new List<string>();
        var warning = false;
        var r = await q.RunAsync(args2, ct);
        if (!r.Success) return Bad($"qpdf failed (exit {r.ExitCode}): {r.Output}", 500);
        warning |= r.Warning; if (r.Output.Length > 0) messages.Add(r.Output);
        created.Add(Path.GetFileName(outFile));

        if (req.RemoveCopy)
        {
            var removedOut = Path.Combine(outDir, $"{name}-{job}-removed.pdf");
            r = await q.RunAsync([req.File2, "--pages", ".", string.Join(',', remaining), "--", removedOut], ct);
            if (!r.Success) return Bad($"Insert succeeded but the file 2 copy failed (exit {r.ExitCode}): {r.Output}", 500);
            warning |= r.Warning; if (r.Output.Length > 0) messages.Add(r.Output);
            created.Add(Path.GetFileName(removedOut));
        }
        return Results.Ok(new { outputFolder = outDir, files = created, warning, messages, job, jobs = s.Get("copies") });
    }
    catch (OperationCanceledException) { return Bad("Cancelled.", 499); }
    catch (Exception ex) { return Bad(ex.Message, 500); }
    finally { gate.Release(); }
});

app.MapGet("/api/file", (string path) =>
    ValidSource(path, out var e)
        ? Results.File(path, "application/pdf", enableRangeProcessing: true)
        : Bad(e));

app.MapPost("/api/open-output", (SettingsStore s) =>
{
    var dir = s.OutputRoot();
    Directory.CreateDirectory(dir);
    Process.Start(new ProcessStartInfo("explorer.exe", $"\"{dir}\"") { UseShellExecute = true });
    return Results.Ok();
});

// Web equivalent of the original "grid view" file selection: every PDF under the Source folder.
app.MapGet("/api/pdfs", (SettingsStore s) =>
{
    var root = s.SourceRoot();
    var list = new List<object>();
    try
    {
        foreach (var f in Directory.EnumerateFiles(root, "*.pdf", new EnumerationOptions { RecurseSubdirectories = true, IgnoreInaccessible = true }))
        {
            if (list.Count >= 5000) break;
            list.Add(new { path = f, rel = Path.GetRelativePath(root, f) });
        }
    }
    catch { }
    return Results.Ok(new { root, files = list });
});

// A dropped file's real path is hidden by the browser; find it in the Source tree by name, size and modified time.
app.MapGet("/api/resolve", (string name, long size, long modified, SettingsStore s) =>
{
    try
    {
        var hits = Directory.EnumerateFiles(s.SourceRoot(), Path.GetFileName(name), new EnumerationOptions { RecurseSubdirectories = true, IgnoreInaccessible = true })
            .Where(f => { var i = new FileInfo(f); return i.Length == size && Math.Abs(new DateTimeOffset(i.LastWriteTimeUtc).ToUnixTimeMilliseconds() - modified) < 2000; })
            .Take(2).ToList();
        return Results.Ok(new { path = hits.Count == 1 ? hits[0] : null });
    }
    catch { return Results.Ok(new { path = (string?)null }); }
});

// Browsers never expose real paths for dropped files, so drops are uploaded to a private staging folder.
app.MapPost("/api/upload", async (string name, HttpRequest req, CancellationToken ct) =>
{
    var safe = SafeName(name, "dropped") + ".pdf";
    var dir = Path.Combine(Drop.Root, Guid.NewGuid().ToString("N"));
    Directory.CreateDirectory(dir);
    var dest = Path.Combine(dir, safe);
    await using (var fs = File.Create(dest)) await req.Body.CopyToAsync(fs, ct);
    using (var fs = File.OpenRead(dest))
    {
        var head = new byte[5];
        if (fs.Read(head, 0, 5) < 5 || System.Text.Encoding.ASCII.GetString(head) != "%PDF-")
        { fs.Close(); Directory.Delete(dir, true); return Bad("That file is not a PDF."); }
    }
    return Results.Ok(new { path = dest });
});

app.Lifetime.ApplicationStarted.Register(() =>
{
    var url = app.Urls.FirstOrDefault();
    Console.WriteLine($"PDF Tool running at {url}  (Ctrl+C to stop)");
    if (url != null && !args.Contains("--no-browser"))
    {
        browserWindow.OpenInitial(url);
        ConsoleWindow.Minimize();
    }
    instance.SetReady();
});

using var trayIcon = new TrayIconHost(app.Lifetime, () => app.Urls.FirstOrDefault(), browserWindow.Open);
trayIcon.Start();
app.Run();

static class ConsoleWindow
{
    [System.Runtime.InteropServices.DllImport("kernel32.dll")] static extern IntPtr GetConsoleWindow();
    [System.Runtime.InteropServices.DllImport("user32.dll")] static extern bool ShowWindow(IntPtr hWnd, int cmd);

    public static void Minimize()
    {
        if (!OperatingSystem.IsWindows()) return;
        var h = GetConsoleWindow();
        if (h != IntPtr.Zero) ShowWindow(h, 6); // SW_MINIMIZE
    }
}

record PathRequest(string Path);
record PageSelectionRequest(string Path, string? Pages, bool AllPages);
record ExtractRequest(string Path, string? Pages, bool Separate, bool RemoveCopy, string? Name, bool AllPages = false, bool AsIs = false);
record InsertRequest(string? File1, string? File2, string? Pages, bool AllPages, bool AsIs, string? Location, int? PageNo, bool RemoveCopy, string? Name);

static class Drop { public static readonly string Root = Path.Combine(Path.GetTempPath(), "PdfTool", "drop"); }
