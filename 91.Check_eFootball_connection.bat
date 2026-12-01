@echo off
title eFootball Network Monitor
color 0A

:: Check if efootball.exe or efootballonline.exe is running
set TARGET_PROCESS=
for %%A in (efootball.exe efootballonline.exe) do (
    tasklist /FI "IMAGENAME eq %%A" 2>nul | findstr /I "%%A" >nul && set TARGET_PROCESS=%%A
)

if "%TARGET_PROCESS%"=="" (
    echo [!] efootball.exe or efootballonline.exe not found
    pause
    exit /b
)

:loop

echo ============================================
echo   Monitoring Process: %TARGET_PROCESS%
echo   Check Time: %date% %time%
echo   Press [Space] to refresh, [Ctrl+C] to exit
echo ============================================
echo.

:: Get main process PID
for /f "tokens=2" %%A in ('tasklist /FI "IMAGENAME eq %TARGET_PROCESS%" /FO LIST ^| findstr "PID:"') do (
    set MAIN_PID=%%A
)

echo [Main Process] %TARGET_PROCESS% (PID: %MAIN_PID%)
echo [Network Connections]:
netstat -ano | findstr "%MAIN_PID%"
echo.

echo [ESTABLISHED Connections]:
netstat -ano | findstr "%MAIN_PID%" | findstr "ESTABLISHED"
echo.


echo ============================================
pause >nul
goto loop