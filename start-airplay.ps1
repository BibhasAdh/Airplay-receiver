# Restart uxplay-windows (tray app) so it re-reads arguments.txt
Get-Process uxplay-windows,uxplay -ErrorAction SilentlyContinue | Stop-Process -Force
Copy-Item "$PSScriptRoot\arguments.txt" "$env:APPDATA\leapbtw\uxplay-windows\arguments.txt" -Force
Start-Process "C:\Program Files\uxplay-windows\uxplay-windows.exe"
