# Simple script to push to YOUR GitHub repository
# Run this script: .\setup-and-push.ps1

Write-Host "========================================" -ForegroundColor Cyan
Write-Host "  Pushing to GitHub" -ForegroundColor Cyan
Write-Host "  Repository: Jurex43/library-management-system" -ForegroundColor Cyan
Write-Host "========================================" -ForegroundColor Cyan
Write-Host ""

# Step 1: Initialize Git
Write-Host "Step 1: Initializing Git..." -ForegroundColor Yellow
git init
Write-Host "✓ Git initialized" -ForegroundColor Green
Write-Host ""

# Step 2: Add all files
Write-Host "Step 2: Adding all files..." -ForegroundColor Yellow
git add .
Write-Host "✓ Files added" -ForegroundColor Green
Write-Host ""

# Step 3: Create first commit
Write-Host "Step 3: Creating commit..." -ForegroundColor Yellow
git commit -m "Initial commit: Library Management System"
Write-Host "✓ Commit created" -ForegroundColor Green
Write-Host ""

# Step 4: Add remote
Write-Host "Step 4: Adding remote repository..." -ForegroundColor Yellow
git remote add origin https://github.com/Jurex43/library-management-system.git
Write-Host "✓ Remote added" -ForegroundColor Green
Write-Host ""

# Step 5: Set branch to main
Write-Host "Step 5: Setting branch to main..." -ForegroundColor Yellow
git branch -M main
Write-Host "✓ Branch set to main" -ForegroundColor Green
Write-Host ""

# Step 6: Push to GitHub
Write-Host "Step 6: Pushing to GitHub..." -ForegroundColor Yellow
Write-Host ""
Write-Host "You may be prompted for credentials..." -ForegroundColor Cyan
Write-Host "Username: Jurex43" -ForegroundColor White
Write-Host "Password: Use your Personal Access Token" -ForegroundColor White
Write-Host ""

git push -u origin main

if ($LASTEXITCODE -eq 0) {
    Write-Host ""
    Write-Host "========================================" -ForegroundColor Green
    Write-Host "  SUCCESS! ✓" -ForegroundColor Green
    Write-Host "========================================" -ForegroundColor Green
    Write-Host ""
    Write-Host "Your code is now on GitHub!" -ForegroundColor Green
    Write-Host "View at: https://github.com/Jurex43/library-management-system" -ForegroundColor Cyan
} else {
    Write-Host ""
    Write-Host "========================================" -ForegroundColor Red
    Write-Host "  PUSH FAILED" -ForegroundColor Red
    Write-Host "========================================" -ForegroundColor Red
    Write-Host ""
    Write-Host "If authentication failed:" -ForegroundColor Yellow
    Write-Host "1. Go to: https://github.com/settings/tokens" -ForegroundColor White
    Write-Host "2. Generate new token (classic)" -ForegroundColor White
    Write-Host "3. Select 'repo' scope" -ForegroundColor White
    Write-Host "4. Use token as password when pushing" -ForegroundColor White
    Write-Host ""
    Write-Host "Then retry: git push -u origin main" -ForegroundColor Cyan
}

Write-Host ""
Read-Host "Press Enter to exit"
