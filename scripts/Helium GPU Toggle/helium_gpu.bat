@echo off
title Helium GPU Toggle
color 0B
setlocal EnableDelayedExpansion

set "KEY=HKCU\Software\Microsoft\DirectX\UserGpuPreferences"
set "EXE=C:\Users\heykay47\AppData\Local\imput\Helium\Application\chrome.exe"

cls
echo ==========================================================
echo                    HELIUM GPU TOGGLE
echo ==========================================================
echo.

set "CUR="

for /f "skip=2 tokens=3*" %%A in ('reg query "%KEY%" /v "%EXE%" 2^>nul') do (
    set "CUR=%%A %%B"
)

echo Current setting: !CUR!
echo.

echo !CUR! | findstr /C:"GpuPreference=2;" >nul

if !errorlevel!==0 (
    echo [*] Switching Helium to Integrated GPU...
    reg add "%KEY%" /v "%EXE%" /t REG_SZ /d "GpuPreference=1;" /f >nul
    echo.
    echo [SUCCESS] Helium is now set to Integrated GPU.
) else (
    echo [*] Switching Helium to NVIDIA High Performance GPU...
    reg add "%KEY%" /v "%EXE%" /t REG_SZ /d "GpuPreference=2;" /f >nul
    echo.
    echo [SUCCESS] Helium is now set to NVIDIA High Performance GPU.
)

echo.
echo ----------------------------------------------------------
reg query "%KEY%" /v "%EXE%"
echo ----------------------------------------------------------
echo.
echo Please restart Helium for the change to take effect.
echo.
pause