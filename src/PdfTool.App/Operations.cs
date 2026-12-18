namespace PdfTool.App;

public static class Helpers
{
    public static IResult Bad(string msg, int code = 400) => Results.Json(new { error = msg }, statusCode: code);

    public static bool ValidSource(string? path, out string error)
    {
        error = "";
        if (string.IsNullOrWhiteSpace(path) || !path.EndsWith(".pdf", StringComparison.OrdinalIgnoreCase))
        { error = "Choose a PDF file."; return false; }
        if (!File.Exists(path)) { error = "File not found."; return false; }
        return true;
    }

    public static string SafeName(string? requested, string fallback)
    {
        var n = string.IsNullOrWhiteSpace(requested) ? fallback : requested.Trim();
        n = Path.GetFileNameWithoutExtension(n);
        foreach (var c in Path.GetInvalidFileNameChars()) n = n.Replace(c, '_');
        return string.IsNullOrWhiteSpace(n) ? "output" : n;
    }
}

public record MergeRequest(string[]? Files);
public record MergeFolderRequest(string? Folder, bool Recursive, string? OrderBy, bool Reverse);
public record RotateRequest(string? Path, string? Pages, bool AllPages, int Angle, bool Retain);
public record WatermarkRequest(string? Path, string? Method, string? Mark, bool Retain, string? CustomText = null,
    string? QrUrl = null, int? QrPage = null, string? QrPosition = null, string? QrSize = null);
public record MultiRequest(string? Folder, bool Recursive, bool Overwrite, string? OutputFolder, bool UseAsRoot,
    bool Rename, string? RenameMode, string? RenameText, string? Action, string? Source, string? Pages, bool AsIs,
    string? Location, int? PageNo, string? Method, string? Mark, bool Retain, string? CustomText = null,
    string? QrUrl = null, int? QrPage = null, string? QrPosition = null, string? QrSize = null);
public record AttachListRequest(string? Path);
public record AttachExtractRequest(string? Path, string[]? Names);
public record AttachRunRequest(string? Path, bool Remove, string[]? Names, string? Folder);

public static class Operations
{
    static readonly Dictionary<string, string> Marks = new()
    {
        ["draft"] = "watermark-draft-a4-24pct", ["review"] = "watermark-for-review-a4-24pct",
        ["final"] = "watermark-final-a4-24pct", ["archived"] = "watermark-archived-a4-24pct",
        ["confidential"] = "watermark-confidential-a4-24pct", ["mostconfidential"] = "watermark-most-confidential-a4-24pct",
        ["dontcopy"] = "watermark-do-not-copy-a4-24pct", ["destroy"] = "watermark-destroy-a4-24pct",
        ["approved"] = "watermark-approved-a4-24pct", ["published"] = "watermark-published-a4-24pct",
        ["notfordistribution"] = "watermark-not-for-distribution-a4-24pct",
        ["draft-landscape"] = "watermark-draft-16x9-24pct", ["review-landscape"] = "watermark-for-review-16x9-24pct",
        ["final-landscape"] = "watermark-final-16x9-24pct", ["archived-landscape"] = "watermark-archived-16x9-24pct",
        ["confidential-landscape"] = "watermark-confidential-16x9-24pct",
        ["mostconfidential-landscape"] = "watermark-most-confidential-16x9-24pct",
        ["dontcopy-landscape"] = "watermark-do-not-copy-16x9-24pct", ["destroy-landscape"] = "watermark-destroy-16x9-24pct",
        ["approved-landscape"] = "watermark-approved-16x9-24pct", ["published-landscape"] = "watermark-published-16x9-24pct",
        ["notfordistribution-landscape"] = "watermark-not-for-distribution-16x9-24pct",
        ["pptdraft"] = "watermark-draft-16x9-24pct", ["pptreview"] = "watermark-for-review-16x9-24pct",
        ["pptfinal"] = "watermark-final-16x9-24pct", ["pptdestroy"] = "watermark-destroy-16x9-24pct",
    };

    static string? Template(SettingsStore s, string? method, string? mark, out string flag, out string error)
    {
        flag = ""; error = "";
        if (method is not ("overlay" or "underlay") || mark is null || !Marks.TryGetValue(mark, out var file))
        { error = "Please select a watermark method and a watermark."; return null; }
        flag = "--" + method;
        var path = Path.Combine(s.AppRoot, "templates", file + ".pdf");
        if (!File.Exists(path)) { error = $"Watermark template not found: {path}"; return null; }
        return path;
    }

    static string WatermarkLog(string source, string template, string output, bool templateIsLabel = false) =>
        $"Watermark | Original: {Path.GetFileName(source)} | Template: {(templateIsLabel ? template : Path.GetFileName(template))} | Output: {Path.GetFileName(output)}";

    static string? ValidateWatermark(WatermarkRequest req, SettingsStore s, out string? template, out string flag)
    {
        template = null;
        flag = "--overlay";
        if (req.Mark == "qr")
        {
            if (!Uri.TryCreate(req.QrUrl?.Trim(), UriKind.Absolute, out var uri) ||
                uri.Scheme is not ("http" or "https") || !string.IsNullOrEmpty(uri.UserInfo))
                return "Enter a valid HTTP or HTTPS URL without embedded credentials.";
            if (req.QrPage is null or < 1) return "Select a valid page number.";
            if (req.QrPosition is not ("top-left" or "top-right" or "bottom-left" or "bottom-right" or "centre"))
                return "Select a valid QR code position.";
            if (req.QrSize is not ("small" or "medium" or "large")) return "Select a valid QR code size.";
        }
        else if (req.Mark == "custom")
        {
            var text = req.CustomText?.Trim();
            if (string.IsNullOrWhiteSpace(text) || text.Length > 300 || text.Any(char.IsControl))
                return "Enter custom watermark text using up to 300 characters on one line.";
            if (req.Method is not ("overlay" or "underlay")) return "Please select a watermark method.";
            flag = "--" + req.Method;
        }
        else
        {
            template = Template(s, req.Method, req.Mark, out flag, out var error);
            if (template is null) return error;
        }
        return null;
    }

    static void GenerateWatermark(WatermarkRequest req, string source, string template)
    {
        if (req.Mark == "qr")
            QrWatermarkPdf.Create(source, req.QrPage!.Value, req.QrUrl!.Trim(), req.QrPosition!, req.QrSize!, template);
        else
            CustomWatermarkPdf.Create(source, req.CustomText!.Trim(), template);
    }

    static List<string> WatermarkArguments(WatermarkRequest req, string source, string flag, string template) =>
        req.Mark == "qr"
            ? [source, flag, template, $"--to={req.QrPage}", "--from=1", "--"]
            : [source, flag, template, "--from=", "--repeat=1", "--"];

    static string WatermarkLabel(WatermarkRequest req, string template) => req.Mark switch
    {
        "qr" => $"QR code: page {req.QrPage}, {req.QrPosition}, {req.QrSize}",
        "custom" => $"Custom text: {req.CustomText?.Trim()}",
        _ => template
    };

    static object Result(string outDir, List<string> files, bool warning, List<string> messages, string job, List<string>? logEntries = null) =>
        new { outputFolder = outDir, files, warning, messages, job, logEntries = logEntries ?? [] };

    public static void MapOperations(this WebApplication app)
    {
        // Runs one job at a time and maps failures to JSON errors.
        async Task<IResult> Job(SemaphoreSlim gate, CancellationToken ct, Func<Task<IResult>> body)
        {
            if (!await gate.WaitAsync(0, ct)) return Helpers.Bad("Another job is already running.", 409);
            try { return await body(); }
            catch (OperationCanceledException) { return Helpers.Bad("Cancelled.", 499); }
            catch (Exception ex) { return Helpers.Bad(ex.Message, 500); }
            finally { gate.Release(); }
        }

        app.MapPost("/api/dirinfo", (AttachListRequest req) =>
        {
            if (string.IsNullOrWhiteSpace(req.Path) || !Directory.Exists(req.Path)) return Helpers.Bad("Folder not found.", 404);
            try { return Results.Ok(new { pdfs = Directory.GetFiles(req.Path, "*.pdf").Length }); }
            catch (Exception ex) { return Helpers.Bad(ex.Message); }
        });

        // ---- Merge: selected files in the chosen order ----
        app.MapPost("/api/merge", (MergeRequest req, SettingsStore s, QpdfRunner q, SemaphoreSlim gate, CancellationToken ct) => Job(gate, ct, async () =>
        {
            var list = (req.Files ?? []).Where(f => !string.IsNullOrWhiteSpace(f)).ToList();
            if (list.Count < 2) return Helpers.Bad("Oh dear! You appear to have selected only one file or less to merge. Please make at least two selections!");
            foreach (var f in list) if (!Helpers.ValidSource(f, out var err)) return Helpers.Bad($"{Path.GetFileName(f)}: {err}");
            var outDir = s.OutputRoot(); Directory.CreateDirectory(outDir);
            var job = s.NextJob("merges");
            var outFile = Path.Combine(outDir, $"{Helpers.SafeName(null, Path.GetFileNameWithoutExtension(list[0]))}-{job}-merged.pdf");
            var args = new List<string> { list[0], "--pages", "." };
            args.AddRange(list.Skip(1));
            args.AddRange(["--", outFile]);
            var r = await q.RunAsync(args, ct);
            if (!r.Success) return Helpers.Bad($"qpdf failed (exit {r.ExitCode}): {r.Output}", 500);
            return Results.Ok(Result(outDir, [Path.GetFileName(outFile)], r.Warning, r.Output.Length > 0 ? [r.Output] : [], job));
        }));

        // ---- Merge: every PDF in a folder ----
        app.MapPost("/api/merge-folder", (MergeFolderRequest req, SettingsStore s, QpdfRunner q, SemaphoreSlim gate, CancellationToken ct) => Job(gate, ct, async () =>
        {
            if (string.IsNullOrWhiteSpace(req.Folder)) return Helpers.Bad("You have not selected a folder to get the merge files from! Please select a folder!");
            if (!Directory.Exists(req.Folder)) return Helpers.Bad("Please note: This folder does not exist! Please re-select.");
            var outDir = s.OutputRoot(); Directory.CreateDirectory(outDir);
            if (Path.TrimEndingDirectorySeparator(Path.GetFullPath(req.Folder)).Equals(Path.TrimEndingDirectorySeparator(Path.GetFullPath(outDir)), StringComparison.OrdinalIgnoreCase))
                return Helpers.Bad("The folder from which to merge files cannot be the same as the default output folder! please re-select");
            IEnumerable<FileInfo> found = new DirectoryInfo(req.Folder).EnumerateFiles("*.pdf", req.Recursive ? SearchOption.AllDirectories : SearchOption.TopDirectoryOnly);
            var files = (req.OrderBy == "date" ? found.OrderBy(f => f.LastWriteTimeUtc) : found.OrderBy(f => f.FullName, StringComparer.OrdinalIgnoreCase)).ToList();
            if (req.Reverse) files.Reverse();
            if (files.Count > 150) return Helpers.Bad("There are more than 150 files selected to merge. This operation may fail depending on folder structure. Please reduce the number of files per operation.");
            if (files.Count < 2) return Helpers.Bad("Oh dear! You appear to have selected only one file or less to merge. Please make at least two selections!");
            var job = s.NextJob("mergemultifile");
            var outFile = Path.Combine(outDir, $"MultifileMerge-{job}-with-{files.Count:D5}-files-merged.pdf");
            var args = new List<string> { "--empty", "--pages" };
            args.AddRange(files.Select(f => f.FullName));
            args.AddRange(["--", outFile]);
            var r = await q.RunAsync(args, ct);
            if (!r.Success) return Helpers.Bad($"qpdf failed (exit {r.ExitCode}): {r.Output}", 500);
            return Results.Ok(Result(outDir, [Path.GetFileName(outFile), $"({files.Count} files merged)"], r.Warning, r.Output.Length > 0 ? [r.Output] : [], job));
        }));

        // ---- Rotate ----
        app.MapPost("/api/rotate", (RotateRequest req, SettingsStore s, QpdfRunner q, SemaphoreSlim gate, CancellationToken ct) => Job(gate, ct, async () =>
        {
            if (string.IsNullOrWhiteSpace(req.Path)) return Helpers.Bad("Oh dear! The file selection has not been made!");
            if (!Helpers.ValidSource(req.Path, out var err)) return Helpers.Bad(err);
            if (req.Angle is not (90 or 180 or 270)) return Helpers.Bad("Please select the rotation angle (90, 180 or 270).");
            var total = await q.PageCountAsync(req.Path, ct);
            string spec;
            if (!string.IsNullOrWhiteSpace(req.Pages) && !req.AllPages)
            {
                try { spec = ":" + string.Join(',', PageRange.Expand(req.Pages, total)); }
                catch (FormatException ex) { return Helpers.Bad(ex.Message); }
            }
            else if (req.AllPages) spec = "";
            else return Helpers.Bad("Oh dear! The page selection has not been made! Enter page ranges or choose All pages.");
            var outDir = s.OutputRoot(); Directory.CreateDirectory(outDir);
            var job = s.NextJob("rotates");
            var outFile = Path.Combine(outDir, $"{Helpers.SafeName(null, Path.GetFileNameWithoutExtension(req.Path))}-{job}-rotated.pdf");
            var r = await q.RunAsync([req.Path, outFile, $"--rotate={req.Angle}{spec}"], ct);
            if (!r.Success) return Helpers.Bad($"qpdf failed (exit {r.ExitCode}): {r.Output}", 500);
            if (req.Retain) File.SetLastWriteTime(outFile, File.GetLastWriteTime(req.Path));
            return Results.Ok(Result(outDir, [Path.GetFileName(outFile)], r.Warning, r.Output.Length > 0 ? [r.Output] : [], job));
        }));

        // ---- Watermark one file ----
        app.MapPost("/api/watermark", (WatermarkRequest req, SettingsStore s, QpdfRunner q, SemaphoreSlim gate, CancellationToken ct) => Job(gate, ct, async () =>
        {
            if (string.IsNullOrWhiteSpace(req.Path)) return Helpers.Bad("Oh dear! The file selection has not been made!");
            if (!Helpers.ValidSource(req.Path, out var err)) return Helpers.Bad(err);
            var qr = req.Mark == "qr";
            var generated = req.Mark is "custom" or "qr";
            var error = ValidateWatermark(req, s, out var tpl, out var flag);
            if (error is not null) return Helpers.Bad(error);
            if (qr)
            {
                var pages = await q.PageCountAsync(req.Path, ct);
                if (req.QrPage > pages) return Helpers.Bad("The selected page does not exist.");
            }
            var outDir = s.OutputRoot(); Directory.CreateDirectory(outDir);
            var job = s.NextJob("watermarks");
            var outFile = Path.Combine(outDir, $"{Helpers.SafeName(null, Path.GetFileNameWithoutExtension(req.Path))}-{job}-watermarked.pdf");
            string? generatedTemplate = null;
            try
            {
                if (generated)
                {
                    generatedTemplate = Path.Combine(Path.GetTempPath(), $"pdftool-custom-watermark-{Guid.NewGuid():N}.pdf");
                    try { GenerateWatermark(req, req.Path, generatedTemplate); }
                    catch (QRCoder.Exceptions.DataTooLongException) { return Helpers.Bad("The URL is too long to fit in a QR code."); }
                    tpl = generatedTemplate;
                }

                var args = WatermarkArguments(req, req.Path, flag, tpl!);
                args.Add(outFile);
                var r = await q.RunAsync(args, ct);
                if (!r.Success) return Helpers.Bad($"qpdf failed (exit {r.ExitCode}): {r.Output}", 500);
                if (req.Retain) File.SetLastWriteTime(outFile, File.GetLastWriteTime(req.Path));
                return Results.Ok(Result(outDir, [Path.GetFileName(outFile)], r.Warning, r.Output.Length > 0 ? [r.Output] : [], job,
                    [WatermarkLog(req.Path, WatermarkLabel(req, tpl!), outFile, generated)]));
            }
            finally
            {
                if (generatedTemplate is not null) File.Delete(generatedTemplate);
            }
        }));

        // ---- Multi-file: insert pages / watermark every PDF in a folder ----
        app.MapPost("/api/multifile", (MultiRequest req, SettingsStore s, QpdfRunner q, SemaphoreSlim gate, CancellationToken ct) => Job(gate, ct, async () =>
        {
            if (string.IsNullOrWhiteSpace(req.Folder) || !Directory.Exists(req.Folder))
                return Helpers.Bad("The source folder does not exist or has not been selected! Please select a folder.");
            var folder = Path.TrimEndingDirectorySeparator(Path.GetFullPath(req.Folder));
            string? outBase = null;
            if (!req.Overwrite)
            {
                // Simple mode hides the output folder, so fall back to the Settings output folder.
                var chosen = string.IsNullOrWhiteSpace(req.OutputFolder) ? s.OutputRoot() : req.OutputFolder;
                if (!Directory.Exists(chosen))
                    return Helpers.Bad("The output folder does not exist! Please re-select.");
                outBase = Path.TrimEndingDirectorySeparator(Path.GetFullPath(chosen));
                if (!req.UseAsRoot) outBase = Path.Combine(outBase, Path.GetFileName(folder));
            }
            var rename = req.Rename && !req.Overwrite;
            if (rename)
            {
                if (string.IsNullOrWhiteSpace(req.RenameText)) return Helpers.Bad("You have selected to rename the new versions but have not provided the text to add.");
                if (req.RenameMode is not ("prefix" or "suffix")) return Helpers.Bad("Please select whether to add the text as a prefix or a suffix.");
                if (req.RenameText.IndexOfAny(Path.GetInvalidFileNameChars()) >= 0) return Helpers.Bad("The rename text contains characters that are not allowed in file names.");
            }

            var insert = req.Action == "insert";
            var watermark = new WatermarkRequest(null, req.Method, req.Mark, req.Retain, req.CustomText,
                req.QrUrl, req.QrPage, req.QrPosition, req.QrSize);
            var generated = req.Mark is "custom" or "qr";
            string? tpl = null, pageArg = "", err;
            var flag = "";
            int? n = req.PageNo;
            var loc = req.Location?.ToLowerInvariant() ?? "end";
            if (insert)
            {
                if (string.IsNullOrWhiteSpace(req.Source)) return Helpers.Bad("Please select the file to insert pages from.");
                if (!Helpers.ValidSource(req.Source, out err)) return Helpers.Bad(err);
                if (loc is not ("start" or "end" or "before" or "after")) return Helpers.Bad("Choose where to insert the pages.");
                if (loc is "before" or "after" && !(n >= 1)) return Helpers.Bad("Please add the page number to insert before or after.");
                var srcPages = await q.PageCountAsync(req.Source, ct);
                if (req.AsIs && !string.IsNullOrWhiteSpace(req.Pages)) pageArg = req.Pages.Trim();
                else if (!string.IsNullOrWhiteSpace(req.Pages))
                {
                    try { pageArg = string.Join(',', PageRange.Expand(req.Pages, srcPages)); }
                    catch (FormatException ex) { return Helpers.Bad(ex.Message); }
                }
            }
            else if (req.Action == "watermark")
            {
                err = ValidateWatermark(watermark, s, out tpl, out flag);
                if (err is not null) return Helpers.Bad(err);
            }
            else return Helpers.Bad("Please select an action.");

            var search = req.Recursive ? SearchOption.AllDirectories : SearchOption.TopDirectoryOnly;
            var files = new DirectoryInfo(folder).EnumerateFiles("*.pdf", search).OrderBy(f => f.FullName, StringComparer.OrdinalIgnoreCase).ToList();
            if (files.Count == 0) return Helpers.Bad("There are no PDF files in the selected folder.");

            var job = s.NextJob(insert ? "multifileinsert" : req.Mark == "qr" ? "multifileqr" : "multifilewatermark");
            var done = 0; var skipped = 0; var warning = false;
            var messages = new List<string>();
            var logEntries = new List<string>();
            foreach (var f in files)
            {
                ct.ThrowIfCancellationRequested();
                string? target = null;
                if (!req.Overwrite)
                {
                    var rel = Path.GetDirectoryName(Path.GetRelativePath(folder, f.FullName)) ?? "";
                    var name = f.Name;
                    if (rename)
                    {
                        var b = Path.GetFileNameWithoutExtension(f.Name);
                        name = req.RenameMode == "prefix" ? $"{req.RenameText}_{b}.pdf" : $"{b}_{req.RenameText}.pdf";
                    }
                    var dir = Path.Combine(outBase!, rel);
                    Directory.CreateDirectory(dir);
                    target = Path.Combine(dir, name);
                    if (target.Equals(f.FullName, StringComparison.OrdinalIgnoreCase))
                    { messages.Add($"Skipped {f.Name}: output would overwrite the original."); skipped++; continue; }
                }

                List<string> args;
                if (insert)
                {
                    var pages = await q.PageCountAsync(f.FullName, ct);
                    var l = loc; var p = n ?? 0;
                    if (l == "before" && p > pages || l == "after" && p > pages) { skipped++; continue; }
                    if (l == "before" && p <= 1) l = "start";
                    if (l == "after" && p >= pages) l = "end";
                    args = [f.FullName, "--pages"];
                    void Src() { args.Add(req.Source!); if (pageArg.Length > 0) args.Add(pageArg); }
                    switch (l)
                    {
                        case "start": Src(); args.Add("."); break;
                        case "end": args.Add("."); Src(); break;
                        case "before": args.AddRange([".", $"1-{p - 1}"]); Src(); args.AddRange([".", $"{p}-z"]); break;
                        default: args.AddRange([".", $"1-{p}"]); Src(); args.AddRange([".", $"{p + 1}-z"]); break;
                    }
                    args.Add("--");
                }
                else args = [];
                string? generatedTemplate = null;
                try
                {
                    if (!insert)
                    {
                        if (req.Mark == "qr" && req.QrPage > await q.PageCountAsync(f.FullName, ct))
                        {
                            messages.Add($"Skipped {Path.GetRelativePath(folder, f.FullName)}: QR page {req.QrPage} does not exist.");
                            skipped++;
                            continue;
                        }
                        var template = tpl;
                        if (generated)
                        {
                            generatedTemplate = Path.Combine(Path.GetTempPath(), $"pdftool-custom-watermark-{Guid.NewGuid():N}.pdf");
                            try { GenerateWatermark(watermark, f.FullName, generatedTemplate); }
                            catch (QRCoder.Exceptions.DataTooLongException) { return Helpers.Bad("The URL is too long to fit in a QR code."); }
                            template = generatedTemplate;
                        }
                        args = WatermarkArguments(watermark, f.FullName, flag, template!);
                    }
                    if (req.Overwrite) args.Add("--replace-input"); else args.Add(target!);

                    var stamp = f.LastWriteTime;
                    var r = await q.RunAsync(args, ct);
                    if (!r.Success) { messages.Add($"{f.Name}: exit {r.ExitCode} {r.Output}"); warning = true; continue; }
                    warning |= r.Warning;
                    if (!insert && req.Retain) File.SetLastWriteTime(target ?? f.FullName, stamp);
                    if (!insert) logEntries.Add(WatermarkLog(f.FullName, WatermarkLabel(watermark, tpl ?? generatedTemplate!), target ?? f.FullName, generated));
                    done++;
                }
                finally
                {
                    if (generatedTemplate is not null) File.Delete(generatedTemplate);
                }
            }
            if (done == 0 && skipped == 0) return Helpers.Bad("No files were processed. " + string.Join(' ', messages), 500);
            warning |= messages.Count > 0;
            var summary = new List<string> { $"{done} file(s) processed" + (skipped > 0 ? $", {skipped} skipped" : "") };
            return Results.Ok(Result(req.Overwrite ? folder : outBase!, summary, warning, messages.Take(10).ToList(), job, logEntries));
        }));

        // ---- Attachments ----
        app.MapPost("/api/attachments", async (AttachListRequest req, SettingsStore s, QpdfRunner q, CancellationToken ct) =>
        {
            if (!Helpers.ValidSource(req.Path, out var err)) return Helpers.Bad(err);
            var r = await q.RunAsync(["--list-attachments", req.Path!], ct);
            if (!r.Success) return Helpers.Bad($"Could not read attachments: {r.Output}", 500);
            var names = r.Output.Split('\n', StringSplitOptions.RemoveEmptyEntries | StringSplitOptions.TrimEntries)
                .Select(l => l.LastIndexOf(" -> ", StringComparison.Ordinal) is var i and > 0 ? l[..i] : null)
                .Where(x => x != null).ToList();
            return Results.Ok(new { names });
        });

        app.MapPost("/api/attachments/extract", (AttachExtractRequest req, SettingsStore s, QpdfRunner q, SemaphoreSlim gate, CancellationToken ct) => Job(gate, ct, async () =>
        {
            if (!Helpers.ValidSource(req.Path, out var err)) return Helpers.Bad(err);
            var names = req.Names ?? [];
            if (names.Length == 0) return Helpers.Bad("Select one or more of the attachments and click \"Extract\".");
            var outDir = s.OutputRoot(); Directory.CreateDirectory(outDir);
            var created = new List<string>(); var messages = new List<string>(); var warning = false;
            foreach (var key in names)
            {
                var safe = Path.GetFileName(key);
                foreach (var c in Path.GetInvalidFileNameChars()) safe = safe.Replace(c, '_');
                if (string.IsNullOrWhiteSpace(safe)) safe = "attachment";
                var dest = Path.Combine(outDir, safe);
                var r = await q.RunToFileAsync([req.Path!, $"--show-attachment={key}"], dest, ct);
                if (!r.Success) { messages.Add($"{key}: {r.Output}"); warning = true; continue; }
                created.Add(safe);
            }
            if (created.Count == 0) return Helpers.Bad("No attachments were extracted. " + string.Join(' ', messages), 500);
            return Results.Ok(Result(outDir, created, warning, messages, ""));
        }));

        app.MapPost("/api/attachments/run", (AttachRunRequest req, SettingsStore s, QpdfRunner q, SemaphoreSlim gate, CancellationToken ct) => Job(gate, ct, async () =>
        {
            if (string.IsNullOrWhiteSpace(req.Path)) return Helpers.Bad("Oh dear! The target file selection has not been made!");
            if (!Helpers.ValidSource(req.Path, out var err)) return Helpers.Bad(err);
            var args = new List<string>();
            if (req.Remove)
            {
                if ((req.Names ?? []).Length == 0) return Helpers.Bad("Select the attachments to remove from the list.");
                foreach (var n in req.Names!) args.Add($"--remove-attachment={n}");
            }
            else
            {
                if (string.IsNullOrWhiteSpace(req.Folder) || !Directory.Exists(req.Folder))
                    return Helpers.Bad("Please note: This folder does not exist! Please re-select.");
                var pdfs = Directory.GetFiles(req.Folder, "*.pdf").Order(StringComparer.OrdinalIgnoreCase).ToList();
                if (pdfs.Count == 0) return Helpers.Bad("There are no PDF files in the attachments folder.");
                foreach (var p in pdfs) args.AddRange(["--add-attachment", p, "--"]);
            }
            var outDir = s.OutputRoot(); Directory.CreateDirectory(outDir);
            var job = s.NextJob("attachments");
            var outFile = Path.Combine(outDir, $"{Helpers.SafeName(null, Path.GetFileNameWithoutExtension(req.Path))}-{job}-with-attachments.pdf");
            args.Add(req.Path); args.Add(outFile);
            var r = await q.RunAsync(args, ct);
            if (!r.Success) return Helpers.Bad($"qpdf failed (exit {r.ExitCode}): {r.Output}", 500);
            return Results.Ok(Result(outDir, [Path.GetFileName(outFile)], r.Warning, r.Output.Length > 0 ? [r.Output] : [], job));
        }));
    }
}
