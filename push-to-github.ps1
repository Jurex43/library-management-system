# Quick script to push Library Management System to GitHub
# Run this script to automatically set up and push to GitHub

Write-Host "========================================" -ForegroundColor Cyan
Write-Host "  Library Management System" -ForegroundColor Cyan
Write-Host "  GitHub Setup Script" -ForegroundColor Cyan
Write-Host "========================================" -ForegroundColor Cyan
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
    $reinit = Read-Host "Do you want to reinitialize? (y/n)"
    if ($reinit -eq "y") {
        Remove-Item -Recurse -Force .git
        Write-Host "✓ Removed existing .git folder" -ForegroundColor Green
    }
}

# Initialize git if needed
if (!(Test-Path ".git")) {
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

# Get GitHub username
Write-Host "Enter your GitHub username:" -ForegroundColor Cyan
$username = Read-Host
if ([string]::IsNullOrWhiteSpace($username)) {
    Write-Host "ERROR: Username cannot be empty!" -ForegroundColor Red
    Read-Host "Press Enter to exit"
    exit 1
}

# Get repository name
Write-Host ""
Write-Host "Enter repository name (default: library-management-system):" -ForegroundColor Cyan
$repoName = Read-Host
if ([string]::IsNullOrWhiteSpace($repoName)) {
    $repoName = "library-management-system"
}

# Confirm
Write-Host ""
Write-Host "========================================" -ForegroundColor Cyan
Write-Host "Repository URL will be:" -ForegroundColor Yellow
Write-Host "https://github.com/$username/$repoName" -ForegroundColor White
Write-Host "========================================" -ForegroundColor Cyan
Write-Host ""
$confirm = Read-Host "Continue? (y/n)"
if ($confirm -ne "y") {
    Write-Host "Cancelled by user" -ForegroundColor Yellow
    Read-Host "Press Enter to exit"
    exit 0
}

# Add all files
Write-Host ""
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
Write-Host "Creating initial commit..." -ForegroundColor Yellow
git commit -m "Initial commit: Library Management System"
if ($LASTEXITCODE -eq 0) {
    Write-Host "✓ Commit created" -ForegroundColor Green
} else {
    Write-Host "ERROR: Failed to create commit" -ForegroundColor Red
    Read-Host "Press Enter to exit"
    exit 1
}

# Check if remote exists
$remoteExists = git remote get-url origin 2>$null
if ($remoteExists) {
    Write-Host ""
    Write-Host "Remote 'origin' already exists" -ForegroundColor Yellow
    $updateRemote = Read-Host "Update remote URL? (y/n)"
    if ($updateRemote -eq "y") {
        git remote remove origin
        Write-Host "✓ Removed old remote" -ForegroundColor Green
    }
}

# Add remote
if (!(git remote get-url origin 2>$null)) {
    Write-Host ""
    Write-Host "Adding remote repository..." -ForegroundColor Yellow
    git remote add origin "https://github.com/$username/$repoName.git"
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
Write-Host "IMPORTANT: Make sure you have created the repository on GitHub first!" -ForegroundColor Yellow
Write-Host "Go to: https://github.com/new" -ForegroundColor Cyan
Write-Host "Repository name: $repoName" -ForegroundColor White
Write-Host "Do NOT initialize with README" -ForegroundColor Red
Write-Host ""
$pushNow = Read-Host "Push to GitHub now? (y/n)"

if ($pushNow -eq "y") {
    Write-Host ""
    Write-Host "Pushing to GitHub..." -ForegroundColor Yellow
    Write-Host "You may be prompted for GitHub credentials..." -ForegroundColor Cyan
    Write-Host ""
    
    git push -u origin main
    
    if ($LASTEXITCODE -eq 0) {
        Write-Host ""
        Write-Host "========================================" -ForegroundColor Green
        Write-Host "  SUCCESS! ✓" -ForegroundColor Green
        Write-Host "========================================" -ForegroundColor Green
        Write-Host ""
        Write-Host "Your repository is now on GitHub!" -ForegroundColor Green
        Write-Host "View it at: https://github.com/$username/$repoName" -ForegroundColor Cyan
        Write-Host ""
    } else {
        Write-Host ""
        Write-Host "========================================" -ForegroundColor Red
        Write-Host "  PUSH FAILED" -ForegroundColor Red
        Write-Host "========================================" -ForegroundColor Red
        Write-Host ""
        Write-Host "Common issues:" -ForegroundColor Yellow
        Write-Host "1. Repository doesn't exist on GitHub - Create it first" -ForegroundColor White
        Write-Host "2. Authentication failed - Check your credentials" -ForegroundColor White
        Write-Host "3. Repository already has content - Use 'git pull' first" -ForegroundColor White
        Write-Host ""
        Write-Host "Manual push command:" -ForegroundColor Cyan
        Write-Host "git push -u origin main" -ForegroundColor White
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

Write-Host "Next steps:" -ForegroundColor Cyan
Write-Host "1. Add repository description on GitHub" -ForegroundColor White
Write-Host "2. Add topics: blazor, csharp, library-management, mysql" -ForegroundColor White
Write-Host "3. Update README.md with your information" -ForegroundColor White
Write-Host ""

Read-Host "Press Enter to exit"
