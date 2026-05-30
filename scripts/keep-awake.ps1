# ============================================================================
# Hermes Portable - Keep Awake Utility
# ============================================================================
# Uses native Windows API (SetThreadExecutionState) to temporarily prevent
# the display and the system from entering sleep/standby mode.
# Does not modify system settings permanently. Just close this script to stop.
# ============================================================================

$code = @"
using System;
using System.Runtime.InteropServices;

public class Keeper {
    [DllImport("kernel32.dll", CharSet = CharSet.Auto, SetLastError = true)]
    public static extern uint SetThreadExecutionState(uint esFlags);
}
"@

try {
    Add-Type -TypeDefinition $code -ErrorAction SilentlyContinue
} catch {}

Write-Host ""
Write-Host "==========================================================" -ForegroundColor Green
Write-Host "   Hermes Keep-Awake Active (Screen & System Awake)" -ForegroundColor Green
Write-Host "==========================================================" -ForegroundColor Green
Write-Host "  * Screen will NOT turn off." -ForegroundColor Cyan
Write-Host "  * PC will NOT enter sleep mode." -ForegroundColor Cyan
Write-Host "  * Close this window or press Ctrl+C to return to normal." -ForegroundColor Yellow
Write-Host "==========================================================" -ForegroundColor Green
Write-Host ""

while ($true) {
    # ES_CONTINUOUS (0x80000000) | ES_SYSTEM_REQUIRED (0x00000001) | ES_DISPLAY_REQUIRED (0x00000002) = 2147483651
    [Keeper]::SetThreadExecutionState([uint32]2147483651) | Out-Null
    Start-Sleep -Seconds 30
}
