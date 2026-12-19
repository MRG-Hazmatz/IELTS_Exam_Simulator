@echo off
powershell.exe -NoProfile -ExecutionPolicy Bypass -File "%~dp0upload_to_github.ps1"
if errorlevel 1 echo Upload did not complete. Review the error above.
pause
