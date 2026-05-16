# Update Database Script
# Run this after making changes to your models

param(
    [string]$MigrationName = "UpdateBookModel"
)

Write-Host "========================================" -ForegroundColor Cyan
Write-Host "Database Update Script" -ForegroundColor Cyan
Write-Host "========================================" -ForegroundColor Cyan
Write-Host ""

# Check if we're in the right directory
if (-not (Test-Path "LibraryManagementSystem.csproj")) {
    Write-Host "ERROR: Please run this script from the LibraryManagementSystem directory" -ForegroundColor Red
    Write-Host "Current directory: $(Get-Location)" -ForegroundColor Yellow
    exit 1
}

Write-Host "Step 1: Building project..." -ForegroundColor Yellow
dotnet build --no-restore

if ($LASTEXITCODE -ne 0) {
    Write-Host "✗ Build failed! Fix compilation errors first." -ForegroundColor Red
    exit 1
}

Write-Host "✓ Build successful" -ForegroundColor Green
Write-Host ""

Write-Host "Step 2: Creating migration '$MigrationName'..." -ForegroundColor Yellow
dotnet ef migrations add $MigrationName

if ($LASTEXITCODE -ne 0) {
    Write-Host "✗ Migration creation failed!" -ForegroundColor Red
    exit 1
}

Write-Host "✓ Migration created" -ForegroundColor Green
Write-Host ""

Write-Host "Step 3: Updating database..." -ForegroundColor Yellow
dotnet ef database update

if ($LASTEXITCODE -eq 0) {
    Write-Host ""
    Write-Host "========================================" -ForegroundColor Green
    Write-Host "✓ SUCCESS! Database updated" -ForegroundColor Green
    Write-Host "========================================" -ForegroundColor Green
    Write-Host ""
    Write-Host "New columns added to Books table:" -ForegroundColor Cyan
    Write-Host "  • Publisher (varchar 200)" -ForegroundColor White
    Write-Host "  • Language (varchar 50, default: English)" -ForegroundColor White
    Write-Host "  • Rating (decimal)" -ForegroundColor White
    Write-Host ""
    Write-Host "You can now restart your application!" -ForegroundColor Green
} else {
    Write-Host ""
    Write-Host "✗ Database update failed!" -ForegroundColor Red
    Write-Host ""
    Write-Host "Common issues:" -ForegroundColor Yellow
    Write-Host "1. MySQL is not running" -ForegroundColor White
    Write-Host "2. Wrong connection string" -ForegroundColor White
    Write-Host "3. Database doesn't exist" -ForegroundColor White
}

Write-Host ""
Write-Host "Press any key to exit..."
$null = $Host.UI.RawUI.ReadKey("NoEcho,IncludeKeyDown")
