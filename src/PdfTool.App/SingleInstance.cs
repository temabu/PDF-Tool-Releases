using System.Security.Principal;

namespace PdfTool.App;

internal sealed class SingleInstance : IDisposable
{
    private readonly Mutex _mutex;
    private readonly EventWaitHandle _ready;

    public string Name { get; }
    public bool IsPrimary { get; }

    public SingleInstance(string urls)
    {
        using var identity = WindowsIdentity.GetCurrent();
        var user = identity.User?.Value ?? throw new InvalidOperationException("Cannot identify the current Windows user.");
        var ports = urls.Split(';', StringSplitOptions.RemoveEmptyEntries | StringSplitOptions.TrimEntries)
            .Select(url => Microsoft.AspNetCore.Http.BindingAddress.Parse(url).Port).Distinct().Order();
        Name = $@"Local\PdfTool.{user}.{string.Join("-", ports)}";
        _mutex = new Mutex(false, Name);
        try { IsPrimary = _mutex.WaitOne(0); }
        catch (AbandonedMutexException) { IsPrimary = true; }
        _ready = new EventWaitHandle(false, EventResetMode.ManualReset, Name + ".Ready");
        if (IsPrimary) _ready.Reset();
    }

    public bool WaitForReady() => _ready.WaitOne(TimeSpan.FromSeconds(15));
    public void SetReady() => _ready.Set();

    public void Dispose()
    {
        _ready.Dispose();
        if (IsPrimary) _mutex.ReleaseMutex();
        _mutex.Dispose();
    }
}
