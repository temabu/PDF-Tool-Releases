using System.Diagnostics;
using System.Text;

namespace PdfTool.App;

public record QpdfResult(int ExitCode, string Output)
{
    // qpdf: 0 = ok, 3 = completed with warnings, anything else = failure.
    public bool Success => ExitCode is 0 or 3;
    public bool Warning => ExitCode == 3;
}

public sealed class QpdfRunner(SettingsStore settings)
{
    public async Task<QpdfResult> RunAsync(IEnumerable<string> args, CancellationToken ct = default)
    {
        var exe = settings.QpdfExe();
        if (!File.Exists(exe)) return new QpdfResult(-1, $"qpdf.exe not found at '{exe}'. Check the QPDF folder in Settings.");

        var psi = new ProcessStartInfo(exe)
        {
            RedirectStandardOutput = true,
            RedirectStandardError = true,
            UseShellExecute = false,
            CreateNoWindow = true,
            StandardOutputEncoding = Encoding.UTF8,
            StandardErrorEncoding = Encoding.UTF8,
            WorkingDirectory = Path.GetDirectoryName(exe)!,
        };
        foreach (var a in args) psi.ArgumentList.Add(a);

        using var p = Process.Start(psi) ?? throw new InvalidOperationException("Could not start qpdf.");
        var stdout = p.StandardOutput.ReadToEndAsync(ct);
        var stderr = p.StandardError.ReadToEndAsync(ct);
        try { await p.WaitForExitAsync(ct); }
        catch (OperationCanceledException) { try { p.Kill(true); } catch { } throw; }
        return new QpdfResult(p.ExitCode, (await stdout + await stderr).Trim());
    }

    // For commands such as --show-attachment that write raw bytes to stdout.
    public async Task<QpdfResult> RunToFileAsync(IEnumerable<string> args, string outFile, CancellationToken ct = default)
    {
        var exe = settings.QpdfExe();
        if (!File.Exists(exe)) return new QpdfResult(-1, $"qpdf.exe not found at '{exe}'. Check the QPDF folder in Settings.");
        var psi = new ProcessStartInfo(exe)
        {
            RedirectStandardOutput = true, RedirectStandardError = true, UseShellExecute = false, CreateNoWindow = true,
            WorkingDirectory = Path.GetDirectoryName(exe)!,
        };
        foreach (var a in args) psi.ArgumentList.Add(a);
        using var p = Process.Start(psi) ?? throw new InvalidOperationException("Could not start qpdf.");
        var err = p.StandardError.ReadToEndAsync(ct);
        await using (var fs = File.Create(outFile)) await p.StandardOutput.BaseStream.CopyToAsync(fs, ct);
        await p.WaitForExitAsync(ct);
        return new QpdfResult(p.ExitCode, (await err).Trim());
    }

    public async Task<int> PageCountAsync(string pdf, CancellationToken ct = default)
    {
        var r = await RunAsync([pdf, "--show-npages"], ct);
        if (!r.Success || !int.TryParse(r.Output.Trim(), out var n))
            throw new InvalidOperationException($"Could not read the PDF: {r.Output}");
        return n;
    }
}
