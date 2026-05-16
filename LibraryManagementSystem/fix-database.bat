@echo off
echo ========================================
echo   Library Management System
echo   Database Fix Script
echo ========================================
echo.

echo Step 1: Dropping old database...
dotnet ef database drop --force

echo.
echo Step 2: Creating new database...
dotnet ef database update

echo.
echo ========================================
echo   DONE!
echo ========================================
echo.
echo Database is ready!
echo.
echo Default users:
echo   Admin:  admin / admin
echo   Member: member / member
echo.
echo Now run: dotnet run
echo.
pause
