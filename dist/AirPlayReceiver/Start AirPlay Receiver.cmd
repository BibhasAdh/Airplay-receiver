@echo off
setlocal
set "CFG=%APPDATA%\leapbtw\uxplay-windows"
if not exist "%CFG%" mkdir "%CFG%"
copy /y "%~dp0arguments.txt" "%CFG%\arguments.txt" >nul
taskkill /f /im uxplay-windows.exe >nul 2>&1
start "" "%~dp0app\uxplay-windows.exe"
