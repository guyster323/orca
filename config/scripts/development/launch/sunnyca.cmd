@echo off
setlocal
pushd "%~dp0..\..\..\.." || exit /b 1

set "SUNNYCA_TOOLS=%CD%\.cache\sunnyca-toolchain\node_modules"
if exist "%SUNNYCA_TOOLS%\node\bin\node.exe" set "PATH=%SUNNYCA_TOOLS%\node\bin;%PATH%"
if exist "%SUNNYCA_TOOLS%\pnpm\pnpm.exe" set "PATH=%SUNNYCA_TOOLS%\pnpm;%PATH%"

set "ELECTRON_RUN_AS_NODE="
set "ORCA_PNPM_GLOBAL_VIRTUAL_STORE=0"
set "ORCA_DEV_USER_DATA_PATH=%APPDATA%\orca-dev-sunnyca"
set "ORCA_DEV_DOCK_TITLE=Sunnyca"
set "ORCA_TELEMETRY_DISABLED=1"
call pnpm run dev %*
set "SUNNYCA_EXIT_CODE=%ERRORLEVEL%"
popd
exit /b %SUNNYCA_EXIT_CODE%
