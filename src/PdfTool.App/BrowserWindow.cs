using System.ComponentModel;
using System.Diagnostics;
using System.Runtime.InteropServices;
using System.Text;
using System.Windows.Forms;

namespace PdfTool.App;

internal sealed class BrowserWindow(string instanceName)
{
    private readonly string _property = instanceName + ".Window";

    public void OpenInitial(string url)
    {
        // A new server session must load the current UI, not reuse an older build's page.
        EnumWindows((window, _) => { RemoveProp(window, _property); return true; }, IntPtr.Zero);
        Open(url);
    }

    public void Open(string url)
    {
        using var gate = new Mutex(false, instanceName + ".WindowLock");
        bool acquired;
        try { acquired = gate.WaitOne(TimeSpan.FromSeconds(20)); }
        catch (AbandonedMutexException) { acquired = true; }
        if (!acquired)
        {
            Console.Error.WriteLine("PDF Tool is already opening its window. Please try again shortly.");
            return;
        }

        try
        {
            var window = FindWindow(handle => GetProp(handle, _property) != IntPtr.Zero);
            if (window == IntPtr.Zero)
            {
                var previous = new Dictionary<IntPtr, string>();
                EnumWindows((handle, _) => { previous[handle] = Title(handle); return true; }, IntPtr.Zero);
                var pf = Environment.GetFolderPath(Environment.SpecialFolder.ProgramFiles);
                var pf86 = Environment.GetFolderPath(Environment.SpecialFolder.ProgramFilesX86);
                var local = Environment.GetFolderPath(Environment.SpecialFolder.LocalApplicationData);
                var candidates = new[]
                {
                    Path.Combine(pf86, @"Microsoft\Edge\Application\msedge.exe"), Path.Combine(pf, @"Microsoft\Edge\Application\msedge.exe"),
                    Path.Combine(pf, @"Google\Chrome\Application\chrome.exe"), Path.Combine(pf86, @"Google\Chrome\Application\chrome.exe"),
                    Path.Combine(local, @"Google\Chrome\Application\chrome.exe"),
                };
                var exe = candidates.FirstOrDefault(File.Exists);
                using var process = exe is not null
                    ? Process.Start(new ProcessStartInfo(exe)
                    {
                        ArgumentList = { $"--app={url}", $"--user-data-dir={Path.Combine(local, "PdfTool", "browser")}",
                            "--no-first-run", "--no-default-browser-check", "--window-size=1280,1000" },
                    })
                    : Process.Start(new ProcessStartInfo(url) { UseShellExecute = true });
                var timer = Stopwatch.StartNew();
                while (window == IntPtr.Zero && timer.Elapsed < TimeSpan.FromSeconds(15))
                {
                    window = FindWindow(handle =>
                    {
                        var title = Title(handle);
                        var className = new StringBuilder(128);
                        GetClassName(handle, className, className.Capacity);
                        return className.ToString() is "Chrome_WidgetWin_1" or "MozillaWindowClass" or "IEFrame"
                            && title.StartsWith("PDF Tool", StringComparison.Ordinal)
                            && (!previous.TryGetValue(handle, out var oldTitle) || oldTitle != title);
                    });
                    if (window == IntPtr.Zero) Thread.Sleep(100);
                }
                if (window == IntPtr.Zero)
                {
                    Console.Error.WriteLine("PDF Tool opened the browser, but could not identify its window. Please select it from the taskbar.");
                    return;
                }
                if (!SetProp(window, _property, new IntPtr(1)))
                    throw new Win32Exception(Marshal.GetLastWin32Error(), "Could not track the PDF Tool window.");
            }
            ShowWindowAsync(window, IsIconic(window) ? 9 : 5);
            if (!SetForegroundWindow(window))
            {
                FlashWindow(window, true);
                Console.WriteLine("PDF Tool is running. Select its flashing taskbar button if Windows keeps it in the background.");
            }
        }
        catch (Win32Exception ex)
        {
            Console.Error.WriteLine($"Unable to open PDF Tool: {ex.Message}");
            MessageBox.Show($"Unable to open PDF Tool: {ex.Message}", "PDF Tool", MessageBoxButtons.OK, MessageBoxIcon.Error);
        }
        finally { gate.ReleaseMutex(); }
    }

    private static string Title(IntPtr window)
    {
        var text = new StringBuilder(512);
        GetWindowText(window, text, text.Capacity);
        return text.ToString();
    }

    private static IntPtr FindWindow(Func<IntPtr, bool> matches)
    {
        var found = IntPtr.Zero;
        EnumWindows((window, _) =>
        {
            if (!matches(window)) return true;
            found = window;
            return false;
        }, IntPtr.Zero);
        return found;
    }

    private delegate bool EnumWindowsProc(IntPtr window, IntPtr parameter);
    [DllImport("user32.dll")] private static extern bool EnumWindows(EnumWindowsProc callback, IntPtr parameter);
    [DllImport("user32.dll", CharSet = CharSet.Unicode)] private static extern int GetWindowText(IntPtr window, StringBuilder text, int length);
    [DllImport("user32.dll", CharSet = CharSet.Unicode)] private static extern int GetClassName(IntPtr window, StringBuilder text, int length);
    [DllImport("user32.dll", CharSet = CharSet.Unicode)] private static extern IntPtr GetProp(IntPtr window, string name);
    [DllImport("user32.dll", CharSet = CharSet.Unicode)] private static extern IntPtr RemoveProp(IntPtr window, string name);
    [DllImport("user32.dll", CharSet = CharSet.Unicode, SetLastError = true)] private static extern bool SetProp(IntPtr window, string name, IntPtr value);
    [DllImport("user32.dll")] private static extern bool IsIconic(IntPtr window);
    [DllImport("user32.dll")] private static extern bool ShowWindowAsync(IntPtr window, int command);
    [DllImport("user32.dll")] private static extern bool SetForegroundWindow(IntPtr window);
    [DllImport("user32.dll")] private static extern bool FlashWindow(IntPtr window, bool invert);
}
