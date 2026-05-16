# Library Management System - PowerShell Runner
Write-Host "========================================" -ForegroundColor Cyan
Write-Host "  Library Management System" -ForegroundColor Cyan
Write-Host "  Starting Application..." -ForegroundColor Cyan
Write-Host "========================================" -ForegroundColor Cyan
Write-Host ""

# Check if MySQL is running
Write-Host "Checking MySQL service..." -ForegroundColor Yellow
$mysqlService = Get-Service -Name "MySQL80" -ErrorAction SilentlyContinue
if ($null -eq $mysqlService -or $mysqlService.Status -ne "Running") {
    Write-Host "WARNING: MySQL service may not be running!" -ForegroundColor Red
    Write-Host "Please start MySQL before continuing." -ForegroundColor Red
    Write-Host ""
    $continue = Read-Host "Continue anyway? (y/n)"
    if ($continue -ne "y") {
        exit
    }
}

# Stop any existing instances
Write-Host "Stopping any existing instances..." -ForegroundColor Yellow
Get-Process -Name "LibraryManagementSystem" -ErrorAction SilentlyContinue | Stop-Process -Force
Start-Sleep -Seconds 1

# Build the application
Write-Host "Building application..." -ForegroundColor Yellow
$buildResult = dotnet build --nologo --verbosity quiet
if ($LASTEXITCODE -ne 0) {
    Write-Host "ERROR: Build failed!" -ForegroundColor Red
    Read-Host "Press Enter to exit"
    exit 1
}

# Run the application
Write-Host ""
Write-Host "========================================" -ForegroundColor Green
Write-Host "  Application Starting..." -ForegroundColor Green
Write-Host "  URL: http://localhost:5158" -ForegroundColor Green
Write-Host "========================================" -ForegroundColor Green
Write-Host ""
Write-Host "Login Credentials:" -ForegroundColor Cyan
Write-Host "  Admin - Username: admin, Password: admin123" -ForegroundColor White
Write-Host "  Member - Username: member, Password: member123" -ForegroundColor White
Write-Host ""
Write-Host "Press Ctrl+C to stop the application" -ForegroundColor Yellow
Write-Host ""

# Run the application
dotnet run --no-build

Read-Host "Press Enter to exit"
