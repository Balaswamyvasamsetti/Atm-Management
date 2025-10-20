@echo off
echo Starting ATM Simulator System...

REM Check if compiled classes exist
if not exist "build\classes\ASimulatorSystem\Login.class" (
    echo Classes not found! Please compile first using compile.bat
    pause
    exit /b 1
)

REM Run the application
java -cp "build\classes;lib\*" ASimulatorSystem.Login

pause