@echo off
echo Compiling ATM Simulator System...

REM Create build directory if it doesn't exist
if not exist "build\classes" mkdir build\classes

REM Compile all Java files
javac -d build\classes -cp "lib\*;." src\ASimulatorSystem\*.java

if %ERRORLEVEL% EQU 0 (
    echo Compilation successful!
    echo.
    echo To run the application:
    echo java -cp "build\classes;lib\*" ASimulatorSystem.Login
    echo.
    echo Make sure you have:
    echo 1. MySQL server running
    echo 2. Database setup completed (run database_setup.sql)
    echo 3. Required JAR files in lib directory:
    echo    - mysql-connector-java-x.x.x.jar
    echo    - jcalendar-x.x.jar
) else (
    echo Compilation failed! Please check for errors above.
)

pause