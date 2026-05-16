# Push Library Management System to YOUR GitHub Repository
# Repository: https://github.com/Jurex43/library-management-system.git

Write-Host "========================================" -ForegroundColor Cyan
Write-Host "  Library Management System" -ForegroundColor Cyan
Write-Host "  Pushing to GitHub" -ForegroundColor Cyan
Write-Host "========================================" -ForegroundColor Cyan
Write-Host ""
Write-Host "Repository: https://github.com/Jurex43/library-management-system.git" -ForegroundColor Green
Write-Host ""

# Check if git is installed
Write-Host "Checking Git installation..." -ForegroundColor Yellow
$gitVersion = git --version 2>$null
if ($LASTEXITCODE -ne 0) {
    Write-Host "ERROR: Git is not installed!" -ForegroundColor Red
    Write-Host "Please install Git from: https://git-scm.com/downloads" -ForegroundColor Yellow
    Read-Host "Press Enter to exit"
    exit 1
}
Write-Host "✓ Git is installed: $gitVersion" -ForegroundColor Green
Write-Host ""

# Check if already initialized
if (Test-Path ".git") {
    Write-Host "Git repository already initialized" -ForegroundColor Yellow
    $status = git status --short
    if ($status) {
        Write-Host "You have uncommitted changes" -ForegroundColor Yellow
    }
} else {
    # Initialize git
    Write-Host "Initializing Git repository..." -ForegroundColor Yellow
    git init
    if ($LASTEXITCODE -eq 0) {
        Write-Host "✓ Git repository initialized" -ForegroundColor Green
    } else {
        Write-Host "ERROR: Failed to initialize Git" -ForegroundColor Red
        Read-Host "Press Enter to exit"
        exit 1
    }
}
Write-Host ""

# Add all files
Write-Host "Adding files to Git..." -ForegroundColor Yellow
git add .
if ($LASTEXITCODE -eq 0) {
    Write-Host "✓ Files added" -ForegroundColor Green
} else {
    Write-Host "ERROR: Failed to add files" -ForegroundColor Red
    Read-Host "Press Enter to exit"
    exit 1
}

# Create commit
Write-Host ""
Write-Host "Creating commit..." -ForegroundColor Yellow
$commitMessage = Read-Host "Enter commit message (or press Enter for default)"
if ([string]::IsNullOrWhiteSpace($commitMessage)) {
    $commitMessage = "Update: Library Management System"
}

git commit -m "$commitMessage"
if ($LASTEXITCODE -eq 0) {
    Write-Host "✓ Commit created: $commitMessage" -ForegroundColor Green
} else {
    Write-Host "WARNING: No changes to commit or commit failed" -ForegroundColor Yellow
}

# Check if remote exists
$remoteExists = git remote get-url origin 2>$null
if ($remoteExists) {
    Write-Host ""
    Write-Host "Remote 'origin' already exists: $remoteExists" -ForegroundColor Yellow
    if ($remoteExists -ne "https://github.com/Jurex43/library-management-system.git") {
        Write-Host "Updating remote URL..." -ForegroundColor Yellow
        git remote set-url origin https://github.com/Jurex43/library-management-system.git
        Write-Host "✓ Remote URL updated" -ForegroundColor Green
    }
} else {
    # Add remote
    Write-Host ""
    Write-Host "Adding remote repository..." -ForegroundColor Yellow
    git remote add origin https://github.com/Jurex43/library-management-system.git
    if ($LASTEXITCODE -eq 0) {
        Write-Host "✓ Remote added" -ForegroundColor Green
    } else {
        Write-Host "ERROR: Failed to add remote" -ForegroundColor Red
        Read-Host "Press Enter to exit"
        exit 1
    }
}

# Rename branch to main
Write-Host ""
Write-Host "Setting branch to 'main'..." -ForegroundColor Yellow
git branch -M main
if ($LASTEXITCODE -eq 0) {
    Write-Host "✓ Branch set to 'main'" -ForegroundColor Green
} else {
    Write-Host "WARNING: Could not rename branch" -ForegroundColor Yellow
}

# Push to GitHub
Write-Host ""
Write-Host "========================================" -ForegroundColor Cyan
Write-Host "Ready to push to GitHub!" -ForegroundColor Green
Write-Host "========================================" -ForegroundColor Cyan
Write-Host ""
Write-Host "Repository: https://github.com/Jurex43/library-management-system" -ForegroundColor Cyan
Write-Host ""
Write-Host "You may be prompted for GitHub credentials..." -ForegroundColor Yellow
Write-Host "If using Personal Access Token, use it as password" -ForegroundColor Yellow
Write-Host ""

$pushNow = Read-Host "Push to GitHub now? (y/n)"

if ($pushNow -eq "y") {
    Write-Host ""
    Write-Host "Pushing to GitHub..." -ForegroundColor Yellow
    
    git push -u origin main
    
    if ($LASTEXITCODE -eq 0) {
        Write-Host ""
        Write-Host "========================================" -ForegroundColor Green
        Write-Host "  SUCCESS! ✓" -ForegroundColor Green
        Write-Host "========================================" -ForegroundColor Green
        Write-Host ""
        Write-Host "Your code is now on GitHub!" -ForegroundColor Green
        Write-Host "View it at: https://github.com/Jurex43/library-management-system" -ForegroundColor Cyan
        Write-Host ""
        Write-Host "Next steps:" -ForegroundColor Yellow
        Write-Host "1. Visit your repository on GitHub" -ForegroundColor White
        Write-Host "2. Add a description in the About section" -ForegroundColor White
        Write-Host "3. Add topics: blazor, csharp, library-management, mysql" -ForegroundColor White
        Write-Host ""
    } else {
        Write-Host ""
        Write-Host "========================================" -ForegroundColor Red
        Write-Host "  PUSH FAILED" -ForegroundColor Red
        Write-Host "========================================" -ForegroundColor Red
        Write-Host ""
        Write-Host "Common issues:" -ForegroundColor Yellow
        Write-Host "1. Authentication failed - Check your credentials" -ForegroundColor White
        Write-Host "   Use Personal Access Token as password" -ForegroundColor Gray
        Write-Host "2. Repository has newer commits - Try: git pull origin main --rebase" -ForegroundColor White
        Write-Host "3. Permission denied - Check repository access" -ForegroundColor White
        Write-Host ""
        Write-Host "To retry manually:" -ForegroundColor Cyan
        Write-Host "git push -u origin main" -ForegroundColor White
        Write-Host ""
        Write-Host "To force push (use with caution):" -ForegroundColor Cyan
        Write-Host "git push -u origin main --force" -ForegroundColor White
        Write-Host ""
    }
} else {
    Write-Host ""
    Write-Host "========================================" -ForegroundColor Yellow
    Write-Host "  Setup Complete (Not Pushed)" -ForegroundColor Yellow
    Write-Host "========================================" -ForegroundColor Yellow
    Write-Host ""
    Write-Host "To push manually later, run:" -ForegroundColor Cyan
    Write-Host "git push -u origin main" -ForegroundColor White
    Write-Host ""
}

Read-Host "Press Enter to exit"
