@echo off
REM Double-clickable wrapper for link.ps1 (Windows only).
powershell.exe -NoProfile -ExecutionPolicy Bypass -File "%~dp0link.ps1" %*
if errorlevel 1 pause
