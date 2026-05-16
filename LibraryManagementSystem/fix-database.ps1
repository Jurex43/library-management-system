# Fix Database Script
# This will drop and recreate the database with correct table names

Write-Host "========================================" -ForegroundColor Cyan
Write-Host "  Library Management System" -ForegroundColor Cyan
Write-Host "  Database Fix Script" -ForegroundColor Cyan
Write-Host "========================================" -ForegroundColor Cyan
Write-Host ""

# Check if dotnet ef is installed
Write-Host "Checking for Entity Framework tools..." -ForegroundColor Yellow
$efCheck = dotnet ef --version 2>&1
if ($LASTEXITCODE -ne 0) {
    Write-Host "Installing Entity Framework tools..." -ForegroundColor Yellow
    dotnet tool install --global dotnet-ef
}

Write-Host ""
Write-Host "Step 1: Dropping old database..." -ForegroundColor Yellow
dotnet ef database drop --force

if ($LASTEXITCODE -eq 0) {
    Write-Host "✓ Database dropped successfully" -ForegroundColor Green
} else {
    Write-Host "✗ Failed to drop database" -ForegroundColor Red
    Write-Host "This is OK if database doesn't exist yet" -ForegroundColor Gray
}

Write-Host ""
Write-Host "Step 2: Creating new database with correct table names..." -ForegroundColor Yellow
dotnet ef database update

if ($LASTEXITCODE -eq 0) {
    Write-Host "✓ Database created successfully" -ForegroundColor Green
    Write-Host ""
    Write-Host "========================================" -ForegroundColor Green
    Write-Host "  SUCCESS!" -ForegroundColor Green
    Write-Host "========================================" -ForegroundColor Green
    Write-Host ""
    Write-Host "Database is ready with:" -ForegroundColor White
    Write-Host "  ✓ Books table (plural)" -ForegroundColor Green
    Write-Host "  ✓ Borrows table (plural)" -ForegroundColor Green
    Write-Host "  ✓ Users table (plural)" -ForegroundColor Green
    Write-Host ""
    Write-Host "Default users created:" -ForegroundColor White
    Write-Host "  Admin:  admin / admin" -ForegroundColor Cyan
    Write-Host "  Member: member / member" -ForegroundColor Cyan
    Write-Host ""
    Write-Host "Now run: dotnet run" -ForegroundColor Yellow
    Write-Host ""
} else {
    Write-Host "✗ Failed to create database" -ForegroundColor Red
    Write-Host ""
    Write-Host "Please check:" -ForegroundColor Yellow
    Write-Host "  1. MySQL is running" -ForegroundColor White
    Write-Host "  2. Connection string in appsettings.json is correct" -ForegroundColor White
    Write-Host "  3. MySQL user has proper permissions" -ForegroundColor White
    Write-Host ""
}

Write-Host "Press any key to continue..."
$null = $Host.UI.RawUI.ReadKey("NoEcho,IncludeKeyDown")
