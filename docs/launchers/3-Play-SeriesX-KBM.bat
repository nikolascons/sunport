@echo off
setlocal
title Sunport - Series X (Keyboard + Mouse)
set "SUNPORT_ROOT=%~dp0"
if "%SUNPORT_ROOT:~-1%"=="\" set "SUNPORT_ROOT=%SUNPORT_ROOT:~0,-1%"

if not exist "%SUNPORT_ROOT%\game-dir.txt" (
    echo ERROR: game-dir.txt not found!
    echo Please run 1-Select-Game-Folder.bat first to choose your game folder.
    pause
    exit /b 1
)

rem game-dir.txt is UTF-8 (written by 1-Select-Game-Folder.bat): read it with code page 65001, then restore.
set "SUNPORT_OLD_CP="
for /f "tokens=2 delims=:." %%c in ('chcp') do set /a "SUNPORT_OLD_CP=%%c"
chcp 65001 >nul
set /p "SUNPORT_GAME_DIR="<"%SUNPORT_ROOT%\game-dir.txt"
if defined SUNPORT_OLD_CP chcp %SUNPORT_OLD_CP% >nul
set "SUNPORT_GAME_DIR=%SUNPORT_GAME_DIR:"=%"
if "%SUNPORT_GAME_DIR:~-1%"=="\" set "SUNPORT_GAME_DIR=%SUNPORT_GAME_DIR:~0,-1%"
set "SUNPORT_GAME_EXE=%SUNPORT_GAME_DIR%\game_scarlett_master.exe"
if exist "%SUNPORT_GAME_EXE%" goto :sunport_dir_ok
rem A hand-made game-dir.txt is written in the system code page, not UTF-8: re-read it there.
for /f "tokens=3" %%a in ('reg query "HKLM\SYSTEM\CurrentControlSet\Control\Nls\CodePage" /v ACP 2^>nul') do set "SUNPORT_ANSI_CP=%%a"
set "SUNPORT_GAME_DIR="
if defined SUNPORT_ANSI_CP chcp %SUNPORT_ANSI_CP% >nul
set /p "SUNPORT_GAME_DIR="<"%SUNPORT_ROOT%\game-dir.txt"
if defined SUNPORT_OLD_CP chcp %SUNPORT_OLD_CP% >nul
set "SUNPORT_GAME_DIR=%SUNPORT_GAME_DIR:"=%"
if "%SUNPORT_GAME_DIR:~-1%"=="\" set "SUNPORT_GAME_DIR=%SUNPORT_GAME_DIR:~0,-1%"
set "SUNPORT_GAME_EXE=%SUNPORT_GAME_DIR%\game_scarlett_master.exe"
:sunport_dir_ok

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
if not exist "%SUNPORT_ROOT%\mods" mkdir "%SUNPORT_ROOT%\mods"

set "SUNPORT_CACHE_DIR=%SUNPORT_ROOT%\cache"
set "SUNPORT_DATA_DIR=%SUNPORT_ROOT%\data"
set "SUNPORT_DLSS_PATH=%SUNPORT_ROOT%\bin\dlss"
set "SUNPORT_FSR_PATH=%SUNPORT_ROOT%\bin\fsr"
set "SUNPORT_SHADER_REPLACE=%SUNPORT_ROOT%\bin\shader-replace"
set "SUNPORT_CONTROLS=mnk"
set "SUNPORT_CONTROLS_INI=%SUNPORT_ROOT%\controls.ini"
set "SUNPORT_PROMPTS=keys"
set "SUNPORT_MOUSE_CAMERA=direct"
set "SUNPORT_KEYBOARD_DRIVING=1"
set "SUNPORT_VEHICLE_AUTO_CENTER=0"
set "SUNPORT_DISPLAY_MODE=borderless"
set "SUNPORT_PRELOAD_THREADS=high"

echo Starting Sunport (Series X, Keyboard + Mouse)...
echo Game:     %SUNPORT_GAME_DIR%
echo Mode:     Keyboard + Mouse (PC key prompts, direct 1:1 mouse, keyboard driving)
echo Data:     %SUNPORT_DATA_DIR%
echo Cache:    %SUNPORT_CACHE_DIR%
echo In-game:  F10 = Settings, F9 = Overlay, F7 = 1st-Person, Alt+Enter = Fullscreen
echo.

pushd "%SUNPORT_ROOT%"
powershell.exe -NoProfile -ExecutionPolicy Bypass -Command "$log = Join-Path (Join-Path $env:SUNPORT_ROOT 'logs') ('sunport-seriesx-kbm-{0:yyyyMMdd-HHmmss}.log' -f (Get-Date)); Write-Host ('Log: ' + $log); & (Join-Path $env:SUNPORT_ROOT 'bin\sunport.exe') run $env:SUNPORT_GAME_EXE --console series-x --execute 2>&1 | ForEach-Object { $_.ToString() } | Tee-Object -LiteralPath $log; exit $LASTEXITCODE"
set "RC=%ERRORLEVEL%"
popd
if not "%RC%"=="0" (
    echo.
    echo Sunport ended with code %RC%. Bundling the logs for a bug report:
    "%SUNPORT_ROOT%\bin\sunport.exe" zip-logs
    echo Attach the zip named above to your report. Review it for personal information first.
    pause
)
exit /b %RC%