@echo off
setlocal DisableDelayedExpansion
set "WINDOWS_PS=%SystemRoot%\System32\WindowsPowerShell\v1.0\powershell.exe"
if exist "%SystemRoot%\Sysnative\WindowsPowerShell\v1.0\powershell.exe" set "WINDOWS_PS=%SystemRoot%\Sysnative\WindowsPowerShell\v1.0\powershell.exe"
if not exist "%~dp0FayHub.ps1" (
  echo Extract the whole Fay-hub ZIP into one folder, then double-click this file again.
  pause
  exit /b 1
)
"%WINDOWS_PS%" -NoLogo -NoProfile -STA -File "%~dp0FayHub.ps1"
set "FAY_RESULT=%ERRORLEVEL%"
if not "%FAY_RESULT%"=="0" (
  echo.
  echo Fay-hub could not start. Read the error above or see README.md in this folder.
  pause
)
exit /b %FAY_RESULT%
