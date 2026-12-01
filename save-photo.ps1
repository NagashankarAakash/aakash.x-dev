# This script copies the profile photo to the correct location.
# INSTRUCTIONS:
# 1. Save the photo Aakash shared in the chat as "profile.jpg" anywhere on your PC
# 2. Update $sourcePath below to point to that file
# 3. Run: powershell -ExecutionPolicy Bypass -File save-photo.ps1

$sourcePath = "$env:USERPROFILE\Downloads\profile.jpg"  # <-- update if needed
$destPath   = "$PSScriptRoot\public\profile.jpg"

if (Test-Path $sourcePath) {
    Copy-Item $sourcePath $destPath -Force
    Write-Host "Photo copied to: $destPath" -ForegroundColor Green
} else {
    Write-Host "Source not found: $sourcePath" -ForegroundColor Red
    Write-Host "Please save the photo and update the path in this script."
}
