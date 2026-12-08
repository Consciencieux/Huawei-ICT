@echo off
setlocal EnableExtensions DisableDelayedExpansion
pushd "%~dp0" || exit /b 1

where bun.exe >nul 2>&1
if errorlevel 1 (
    echo Bun was not found. Install Bun and add it to PATH. 1>&2
    popd
    exit /b 1
)

bun.exe run start
set "web_exit=%errorlevel%"
popd
exit /b %web_exit%
