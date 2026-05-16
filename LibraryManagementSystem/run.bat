@echo off
echo ========================================
echo   Library Management System
echo   Starting Application...
echo ========================================
echo.

REM Check if MySQL is running
echo Checking MySQL service...
sc query MySQL80 | find "RUNNING" >nul
if errorlevel 1 (
    echo WARNING: MySQL service may not be running!
    echo Please start MySQL before continuing.
    echo.
    pause
)

REM Stop any existing instances
echo Stopping any existing instances...
taskkill /F /IM LibraryManagementSystem.exe 2>nul

REM Build the application
echo Building application...
dotnet build --nologo --verbosity quiet
if errorlevel 1 (
    echo ERROR: Build failed!
    pause
    exit /b 1
)

REM Run the application
echo.
echo ========================================
echo   Application Starting...
echo   URL: http://localhost:5158
echo ========================================
echo.
echo Press Ctrl+C to stop the application
echo.

dotnet run --no-build

pause
