# Run Database Migrations Script
# This script creates the database tables for the Library Management System

Write-Host "========================================" -ForegroundColor Cyan
Write-Host "Library Management System - Database Setup" -ForegroundColor Cyan
Write-Host "========================================" -ForegroundColor Cyan
Write-Host ""

# Check if we're in the right directory
if (-not (Test-Path "LibraryManagementSystem.csproj")) {
    Write-Host "ERROR: Please run this script from the LibraryManagementSystem directory" -ForegroundColor Red
    Write-Host "Current directory: $(Get-Location)" -ForegroundColor Yellow
    Write-Host ""
    Write-Host "To fix: cd LibraryManagementSystem" -ForegroundColor Yellow
    exit 1
}

Write-Host "✓ Found project file" -ForegroundColor Green
Write-Host ""

# Check if dotnet-ef is installed
Write-Host "Checking for Entity Framework tools..." -ForegroundColor Yellow
$efTool = dotnet tool list -g | Select-String "dotnet-ef"

if (-not $efTool) {
    Write-Host "✗ dotnet-ef tool not found" -ForegroundColor Red
    Write-Host "Installing Entity Framework tools..." -ForegroundColor Yellow
    dotnet tool install --global dotnet-ef
    Write-Host "✓ Entity Framework tools installed" -ForegroundColor Green
} else {
    Write-Host "✓ Entity Framework tools found" -ForegroundColor Green
}

Write-Host ""
Write-Host "Running database migrations..." -ForegroundColor Yellow
Write-Host ""

# Run the migration
dotnet ef database update

if ($LASTEXITCODE -eq 0) {
    Write-Host ""
    Write-Host "========================================" -ForegroundColor Green
    Write-Host "✓ SUCCESS! Database tables created" -ForegroundColor Green
    Write-Host "========================================" -ForegroundColor Green
    Write-Host ""
    Write-Host "Tables created:" -ForegroundColor Cyan
    Write-Host "  • Users" -ForegroundColor White
    Write-Host "  • Books" -ForegroundColor White
    Write-Host "  • Borrows" -ForegroundColor White
    Write-Host ""
    Write-Host "You can now run the application!" -ForegroundColor Green
    Write-Host "Press F5 in Visual Studio or run: dotnet run" -ForegroundColor Yellow
} else {
    Write-Host ""
    Write-Host "========================================" -ForegroundColor Red
    Write-Host "✗ ERROR: Migration failed" -ForegroundColor Red
    Write-Host "========================================" -ForegroundColor Red
    Write-Host ""
    Write-Host "Common issues:" -ForegroundColor Yellow
    Write-Host "1. MySQL is not running" -ForegroundColor White
    Write-Host "   Solution: Start MySQL service" -ForegroundColor Gray
    Write-Host ""
    Write-Host "2. Wrong password in appsettings.json" -ForegroundColor White
    Write-Host "   Solution: Update the connection string" -ForegroundColor Gray
    Write-Host ""
    Write-Host "3. Database doesn't exist" -ForegroundColor White
    Write-Host "   Solution: CREATE DATABASE librarymanagement;" -ForegroundColor Gray
}

Write-Host ""
Write-Host "Press any key to exit..."
$null = $Host.UI.RawUI.ReadKey("NoEcho,IncludeKeyDown")
