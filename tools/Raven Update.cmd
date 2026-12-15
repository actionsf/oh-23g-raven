@echo off
setlocal EnableExtensions DisableDelayedExpansion
title Raven Update - 0.4.0 RC2
echo Raven updater for 0.4.0 RC2
echo This only checks or downloads. It will not install anything.
echo.
set "script=%~dp0Update-Raven.ps1"
if not exist "%script%" (
  echo Update-Raven.ps1 is missing. Extract the entire updater ZIP first.
  goto failed
)
"%SystemRoot%\System32\choice.exe" /C CDO /N /M "[C] Check for updates  [D] Download a newer release  [O] Open GitHub releases: "
if errorlevel 255 exit /b 1
if errorlevel 3 goto browser
if errorlevel 2 goto download
if not errorlevel 1 exit /b 1
"%SystemRoot%\System32\WindowsPowerShell\v1.0\powershell.exe" -NoLogo -NoProfile -File "%script%" -InstalledTag v0.4.0-rc2-public
if errorlevel 1 goto failed
goto done

:download
"%SystemRoot%\System32\WindowsPowerShell\v1.0\powershell.exe" -NoLogo -NoProfile -File "%script%" -InstalledTag v0.4.0-rc2-public -Download -Destination "%~dp0Raven Updates"
if errorlevel 1 goto failed
goto done

:failed
echo.
echo The updater could not finish. You can check releases on GitHub instead.
"%SystemRoot%\System32\choice.exe" /C YN /N /M "Open GitHub releases? [Y/N] "
if errorlevel 2 exit /b 1
if not errorlevel 1 exit /b 1

:browser
start "" "https://github.com/actionsf/oh-23g-raven/releases"
exit /b %errorlevel%

:done
echo.
pause
exit /b 0
