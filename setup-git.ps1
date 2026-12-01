# Install Git for Windows (portable) — no admin needed
$gitVersion = "2.47.1"
$zipUrl     = "https://github.com/git-for-windows/git/releases/download/v${gitVersion}.windows.1/PortableGit-${gitVersion}-64-bit.7z.exe"
$exePath    = "$env:TEMP\PortableGit.exe"
$gitDir     = "C:\Users\Aakash\git"

Write-Host "=== Git Portable Installer ===" -ForegroundColor Cyan

# Download
if (-not (Test-Path $exePath)) {
    Write-Host "Downloading Git $gitVersion..." -ForegroundColor Yellow
    curl.exe -L -o $exePath $zipUrl --progress-bar
} else {
    Write-Host "Already downloaded."
}
Write-Host "Size: $((Get-Item $exePath).Length) bytes"

# Extract (self-extracting 7z — pass target dir as argument)
Write-Host "Extracting to $gitDir ..." -ForegroundColor Yellow
if (Test-Path $gitDir) { Remove-Item $gitDir -Recurse -Force }
Start-Process $exePath -ArgumentList "-o`"$gitDir`"","-y" -Wait

# Verify
$gitBin = "$gitDir\bin\git.exe"
$gitCmd = "$gitDir\cmd\git.exe"
$found  = $null
if (Test-Path $gitCmd) { $found = $gitCmd }
elseif (Test-Path $gitBin) { $found = $gitBin }

if ($found) {
    Write-Host "Git found: $found" -ForegroundColor Green
    & $found --version

    # Add to user PATH
    $curPath = [System.Environment]::GetEnvironmentVariable("PATH","User")
    $addPath = Split-Path $found
    if ($curPath -notlike "*$addPath*") {
        [System.Environment]::SetEnvironmentVariable("PATH","$addPath;$curPath","User")
        Write-Host "Added $addPath to user PATH" -ForegroundColor Green
    }
    $env:PATH = "$addPath;" + $env:PATH
    Write-Host "GIT_SETUP_COMPLETE" -ForegroundColor Green
} else {
    Write-Host "Git not found after extract. Listing $gitDir :" -ForegroundColor Red
    Get-ChildItem $gitDir -ErrorAction SilentlyContinue | Select-Object Name
}
