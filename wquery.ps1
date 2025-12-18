# C# code to access Win32 API
$cSharpCode = @"
using System;
using System.Text;
using System.Collections.Generic;
using System.Runtime.InteropServices;

public class WindowManager {
    private delegate bool EnumWindowsProc(IntPtr hWnd, IntPtr lParam);

    [DllImport("user32.dll", CharSet = CharSet.Unicode)]
    private static extern int GetWindowText(IntPtr hWnd, StringBuilder strText, int maxCount);

    [DllImport("user32.dll", CharSet = CharSet.Unicode)]
    private static extern int GetClassName(IntPtr hWnd, StringBuilder strText, int maxCount);

    [DllImport("user32.dll")]
    private static extern bool EnumWindows(EnumWindowsProc enumProc, IntPtr lParam);

    [DllImport("user32.dll")]
    public static extern bool IsWindowVisible(IntPtr hWnd);

    public static List<Dictionary<string, string>> GetAllWindows() {
        var windows = new List<Dictionary<string, string>>();
        EnumWindows(delegate(IntPtr hWnd, IntPtr lParam) {
            if (IsWindowVisible(hWnd)) {
                StringBuilder windowText = new StringBuilder(256);
                GetWindowText(hWnd, windowText, windowText.Capacity);

                StringBuilder className = new StringBuilder(256);
                GetClassName(hWnd, className, className.Capacity);

                if (windowText.Length > 0) {
                    windows.Add(new Dictionary<string, string> {
                        { "Title", windowText.ToString() },
                        { "Class", className.ToString() },
                        { "Handle", hWnd.ToString() }
                    });
                }
            }
            return true;
        }, IntPtr.Zero);
        return windows;
    }
}
"@

# Add the C# type to the PowerShell session
Add-Type -TypeDefinition $cSharpCode -Language CSharp

# Get all windows, sort them by Title, and format as a table
[WindowManager]::GetAllWindows() | Sort-Object Title | Format-Table