# Push portfolio to GitHub
$env:PATH = "C:\Users\Aakash\git\cmd;C:\Users\Aakash\node;" + $env:PATH
$repo = "C:\Users\Aakash\Desktop\protfolio"
Set-Location $repo

Write-Host "=== Pushing Portfolio to GitHub ===" -ForegroundColor Cyan

# Configure git identity (required for commits)
git config user.email "nagashankar14aakash@gmail.com"
git config user.name  "Nagashankar Aakash Santosh"

# Check if already a git repo
if (-not (Test-Path ".git")) {
    Write-Host "Initialising git repo..." -ForegroundColor Yellow
    git init
    git remote add origin "https://github.com/NagashankarAakash/Aakash-dev.git"
} else {
    Write-Host "Git repo already initialised."
    # Ensure remote is correct
    git remote set-url origin "https://github.com/NagashankarAakash/Aakash-dev.git"
}

Write-Host "`n--- Remote ---"
git remote -v

Write-Host "`n--- Staging all files ---" -ForegroundColor Yellow
git add .

Write-Host "`n--- Status ---"
git status --short

Write-Host "`n--- Committing ---" -ForegroundColor Yellow
git commit -m "feat: complete premium portfolio with VFX, education, profile photo, resume link"

Write-Host "`n--- Pushing to main ---" -ForegroundColor Yellow
# Force push to overwrite whatever skeleton was there
git branch -M main
git push -u origin main --force

Write-Host "`nPUSH_COMPLETE" -ForegroundColor Green
