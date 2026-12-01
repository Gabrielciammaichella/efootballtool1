@echo off
chcp 65001 >nul

set "EXE_NAME=2.eFootball_network_monitor_QG143552766.exe"
set "EXE_ARG= "

REM Get the directory where the batch file is located
set "BAT_DIR=%~dp0"
set "EXE_PATH=%BAT_DIR%%EXE_NAME%"

REM Check if the file exists
if exist "%EXE_PATH%" (
    echo Starting program: %EXE_NAME%
    echo With argument: %EXE_ARG%
    echo.
    call "%EXE_PATH%" %EXE_ARG%
) else (
    echo Error: Program %EXE_NAME% not found
    echo Please ensure the program is in the same directory as this batch file
    echo.
    pause
    exit /b 1
)

echo.
echo Program has finished running
echo Press any key to close the window...
pause >nul