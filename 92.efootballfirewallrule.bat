@echo off
:: === 1. Check for admin rights and self-elevate ===
>nul 2>&1 net session
if %errorlevel% neq 0 (
    echo Requesting administrator privileges...
    powershell -Command "Start-Process '%~f0' -Verb runAs"
    exit /b
)

:: Set default game path
set "defaultpath=D:\SteamLibrary\steamapps\common\eFootball\eFootball\Binaries\Win64\efootball.exe"

:: Use default path if none is specified
if "%gamepath%"=="" (
    set "gamepath=%defaultpath%"
)

:: === 2. Display and confirm game path ===
:path_confirm
echo Current game path: %gamepath%
echo.
echo Please confirm if the path is correct:
echo [Y] Correct, continue execution
echo [N] Incorrect, enter path manually
echo.
choice /c YN /n /m "Select (Y/N): "
if %errorlevel% equ 2 (
    set /p "gamepath=Please enter the correct game path: "
    goto path_confirm
)

echo Using path: %gamepath%

:: === 3. Remove existing rule (to avoid duplicates) ===
netsh advfirewall firewall delete rule name="efootballnmt" >nul 2>&1

:: === 4. Add firewall rule to block TCP ports 30000~35000 and 5736 outbound ===
netsh advfirewall firewall add rule name="efootballnmt" ^
    dir=out action=block program="%gamepath%" protocol=TCP ^
    remoteport=30000-35000,5736 enable=yes

echo Firewall rule added: efootballnmt
echo.
echo ===== Displaying newly added firewall rule (Command Line) =====
netsh advfirewall firewall show rule name="efootballnmt"

echo.
echo ===== Opening Windows Defender Firewall with Advanced Security =====
:: Open Windows Defender Firewall with Advanced Security and focus on outbound rules
start wf.msc

echo.
echo Graphical interface has been opened. Please check the "efootballnmt" rule in Outbound Rules.
echo Press any key to exit this script...
pause >nul