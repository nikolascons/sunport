@echo off
setlocal
title Sunport - Safe Mode (Crash Recovery)
set "SUNPORT_ROOT=%~dp0"
if "%SUNPORT_ROOT:~-1%"=="\" set "SUNPORT_ROOT=%SUNPORT_ROOT:~0,-1%"

if not exist "%SUNPORT_ROOT%\game-dir.txt" (
    echo ERROR: game-dir.txt not found!
    echo Please run 1-Select-Game-Folder.bat first to choose your game folder.
    pause
    exit /b 1
)

set /p "SUNPORT_GAME_DIR="<"%SUNPORT_ROOT%\game-dir.txt"
set "SUNPORT_GAME_DIR=%SUNPORT_GAME_DIR:"=%"
if "%SUNPORT_GAME_DIR:~-1%"=="\" set "SUNPORT_GAME_DIR=%SUNPORT_GAME_DIR:~0,-1%"
set "SUNPORT_GAME_EXE=%SUNPORT_GAME_DIR%\game_scarlett_master.exe"

if not exist "%SUNPORT_GAME_EXE%" (
    echo ERROR: game_scarlett_master.exe not found at:
    echo   %SUNPORT_GAME_EXE%
    echo Please re-run 1-Select-Game-Folder.bat and pick the correct folder.
    pause
    exit /b 1
)

if not exist "%SUNPORT_ROOT%\cache" mkdir "%SUNPORT_ROOT%\cache"
if not exist "%SUNPORT_ROOT%\data" mkdir "%SUNPORT_ROOT%\data"
if not exist "%SUNPORT_ROOT%\logs" mkdir "%SUNPORT_ROOT%\logs"

set "SUNPORT_CACHE_DIR=%SUNPORT_ROOT%\cache"
set "SUNPORT_DATA_DIR=%SUNPORT_ROOT%\data"
set "SUNPORT_DLSS_PATH=%SUNPORT_ROOT%\bin\dlss"
set "SUNPORT_FSR_PATH=%SUNPORT_ROOT%\bin\fsr"
set "SUNPORT_SHADER_REPLACE=%SUNPORT_ROOT%\bin\shader-replace"
set "SUNPORT_DISPLAY_MODE=borderless"
set "SUNPORT_PRELOAD_THREADS=high"

rem Safe Mode suppresses sunport's mod loader and MFG Unlocker loader, not
rem every third-party DLL Windows can load: a winmm.dll proxy beside
rem sunport.exe can still be loaded by NVIDIA's API even with the mod loader
rem off. Remove that file if it is the suspect.
rem sunport also writes a crash marker before it starts the title; a forced
rem termination makes the next start of the same executable try Safe Mode
rem once. An updated executable clears the stale marker.
echo Starting Sunport normally first. If it exits with an error, it is started
echo once more in Safe Mode (no mods, no MFG Unlocker, no frame generation,
echo windowed, a separate pipeline cache, conservative budgets).
echo Game:     %SUNPORT_GAME_DIR%
echo Data:     %SUNPORT_DATA_DIR%
echo Cache:    %SUNPORT_CACHE_DIR%
echo Logs:     %SUNPORT_ROOT%\logs
echo.

pushd "%SUNPORT_ROOT%"
powershell.exe -NoProfile -ExecutionPolicy Bypass -Command "$log = Join-Path (Join-Path $env:SUNPORT_ROOT 'logs') ('sunport-recovery-first-{0:yyyyMMdd-HHmmss}.log' -f (Get-Date)); Write-Host ('Log: ' + $log); & (Join-Path $env:SUNPORT_ROOT 'bin\sunport.exe') run $env:SUNPORT_GAME_EXE --execute 2>&1 | Tee-Object -FilePath $log; exit $LASTEXITCODE"
set "RC=%ERRORLEVEL%"
popd

if "%RC%"=="0" goto done

echo.
echo Sunport exited with %RC%. Relaunching once in Safe Mode...
echo Use the SAFE MODE lines at the top of the log for the report.
echo.
set "SUNPORT_SAFE_MODE=1"
pushd "%SUNPORT_ROOT%"
powershell.exe -NoProfile -ExecutionPolicy Bypass -Command "$log = Join-Path (Join-Path $env:SUNPORT_ROOT 'logs') ('sunport-recovery-safe-{0:yyyyMMdd-HHmmss}.log' -f (Get-Date)); Write-Host ('Safe Mode log: ' + $log); & (Join-Path $env:SUNPORT_ROOT 'bin\sunport.exe') run $env:SUNPORT_GAME_EXE --execute 2>&1 | Tee-Object -FilePath $log; exit $LASTEXITCODE"
set "RC=%ERRORLEVEL%"
popd

if not "%RC%"=="0" (
    echo.
    echo Safe Mode also exited with %RC%.
    echo Logs are in: %SUNPORT_ROOT%\logs
    echo Report the first SAFE MODE lines and the crash address from:
    echo   %SUNPORT_DATA_DIR%\7952987A\crashes.log
    echo or run: bin\sunport.exe zip-logs
)

:done
if not "%RC%"=="0" pause
exit /b %RC%
