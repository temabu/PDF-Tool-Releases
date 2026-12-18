using System.Text.Json;
using System.Text.Json.Nodes;

namespace PdfTool.App;

// Reads/writes the existing pdfsettings.json, preserving keys this app does not know about.
public sealed class SettingsStore
{
    readonly object _lock = new();
    public string AppRoot { get; }
    public string FilePath { get; }

    public SettingsStore()
    {
        AppRoot = FindRoot();
        FilePath = Environment.GetEnvironmentVariable("PDFTOOL_SETTINGS") ?? Path.Combine(AppRoot, "pdfsettings.json");
    }

    static string FindRoot()
    {
        // A published copy carries its own qpdf folder; use it instead of walking up to a repo.
        if (Directory.Exists(Path.Combine(AppContext.BaseDirectory, "qpdf")))
            return AppContext.BaseDirectory;
        foreach (var start in new[] { Directory.GetCurrentDirectory(), AppContext.BaseDirectory })
            for (var d = new DirectoryInfo(start); d != null; d = d.Parent)
                if (File.Exists(Path.Combine(d.FullName, "pdfsettings.json")))
                    return d.FullName;
        return AppContext.BaseDirectory;
    }

    JsonObject Load()
    {
        try { return JsonNode.Parse(File.ReadAllText(FilePath)) as JsonObject ?? new(); }
        catch { return new(); }
    }

    public string Get(string key)
    {
        lock (_lock) return Load()[key]?.GetValue<string>() ?? "";
    }

    public void Set(IDictionary<string, string> values)
    {
        lock (_lock)
        {
            var o = Load();
            foreach (var (k, v) in values) o[k] = v;
            File.WriteAllText(FilePath, o.ToJsonString(new JsonSerializerOptions { WriteIndented = true }));
        }
    }

    // Per-operation counters are stored as zero-padded strings ("00008").
    public string NextJob(string key)
    {
        lock (_lock)
        {
            var o = Load();
            var n = int.TryParse(o[key]?.GetValue<string>(), out var v) ? v + 1 : 1;
            var s = n.ToString("D5");
            o[key] = s;
            File.WriteAllText(FilePath, o.ToJsonString(new JsonSerializerOptions { WriteIndented = true }));
            return s;
        }
    }

    public string QpdfExe()
    {
        var configured = Path.Combine(Get("qpdf_path"), "qpdf.exe");
        if (!string.IsNullOrWhiteSpace(Get("qpdf_path")) && File.Exists(configured)) return configured;
        var bundled = Path.Combine(AppRoot, "qpdf", "bin", "qpdf.exe");
        return File.Exists(bundled) ? bundled : configured;
    }

    public string SourceRoot()
    {
        var s = Get("source_path");
        return Directory.Exists(s) ? s : Environment.GetFolderPath(Environment.SpecialFolder.MyDocuments);
    }

    public string OutputRoot()
    {
        var s = Get("output_path");
        return string.IsNullOrWhiteSpace(s) ? Environment.GetFolderPath(Environment.SpecialFolder.MyDocuments) : s;
    }
}
