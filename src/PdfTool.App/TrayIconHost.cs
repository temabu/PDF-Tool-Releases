using System.Drawing;
using System.Windows.Forms;
using Microsoft.Extensions.Hosting;

namespace PdfTool.App;

internal sealed class TrayIconHost : IDisposable
{
    private readonly IHostApplicationLifetime _lifetime;
    private readonly Func<string?> _getUrl;
    private readonly Action<string> _launchWindow;
    private readonly ManualResetEventSlim _ready = new(false);
    private Thread? _thread;
    private Control? _dispatcher;
    private Exception? _startupException;
    private int _stopRequested;

    public TrayIconHost(IHostApplicationLifetime lifetime, Func<string?> getUrl, Action<string> launchWindow)
    {
        _lifetime = lifetime;
        _getUrl = getUrl;
        _launchWindow = launchWindow;
    }

    public void Start()
    {
        _thread = new Thread(Run)
        {
            IsBackground = true,
            Name = "PDF Tool tray icon"
        };
        _thread.SetApartmentState(ApartmentState.STA);
        _thread.Start();
        _ready.Wait();

        if (_startupException is not null)
            throw new InvalidOperationException("Could not start the PDF Tool tray icon.", _startupException);

        _lifetime.ApplicationStopping.Register(StopMessageLoop);
    }

    private void Run()
    {
        try
        {
            using var dispatcher = new Control();
            _ = dispatcher.Handle;
            using var menu = new ContextMenuStrip();
            menu.Items.Add("Open PDF Tool", null, (_, _) =>
            {
                var url = _getUrl();
                if (url is null)
                {
                    Console.Error.WriteLine("Cannot open PDF Tool because the server URL is unavailable.");
                    return;
                }

                _launchWindow(url);
            });
            menu.Items.Add(new ToolStripSeparator());
            menu.Items.Add("Exit", null, (_, _) => _lifetime.StopApplication());
            using var trayIconImage = new Icon(Path.Combine(AppContext.BaseDirectory, "pdftool.ico"));
            using var icon = new NotifyIcon
            {
                Icon = trayIconImage,
                Text = "PDF Tool",
                ContextMenuStrip = menu,
                Visible = true
            };

            _dispatcher = dispatcher;
            _ready.Set();
            Application.Run();
        }
        catch (Exception ex)
        {
            if (_ready.IsSet)
                Console.Error.WriteLine($"PDF Tool tray icon stopped unexpectedly: {ex}");
            else
                _startupException = ex;
            _ready.Set();
        }
        finally
        {
            _dispatcher = null;
        }
    }

    private void StopMessageLoop()
    {
        if (Interlocked.Exchange(ref _stopRequested, 1) != 0)
            return;

        var dispatcher = _dispatcher;
        if (dispatcher is null || dispatcher.IsDisposed || !dispatcher.IsHandleCreated)
            return;

        try
        {
            dispatcher.BeginInvoke((Action)Application.ExitThread);
        }
        catch (InvalidOperationException) when (dispatcher.IsDisposed || !dispatcher.IsHandleCreated || _thread?.IsAlive != true)
        {
            // The tray control can be disposed after the host has already requested shutdown.
        }
    }

    public void Dispose()
    {
        StopMessageLoop();
        if (_thread?.IsAlive == true && Thread.CurrentThread != _thread)
            _thread.Join(TimeSpan.FromSeconds(5));
        _ready.Dispose();
    }
}
