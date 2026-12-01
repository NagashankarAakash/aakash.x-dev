# ============================================================
# Node.js portable (zip) install — no admin/UAC needed
# ============================================================

$nodeVersion  = "v20.17.0"
$nodeDir      = "C:\Users\Aakash\node"
$zipUrl       = "https://nodejs.org/dist/$nodeVersion/node-$nodeVersion-win-x64.zip"
$zipPath      = "$env:TEMP\node-portable.zip"
$extractBase  = "$env:TEMP\node-extract"

Write-Host "=== Node.js Portable Setup ===" -ForegroundColor Cyan
Write-Host "Target: $nodeDir"

# 1 ── Download zip if needed
if (-not (Test-Path $zipPath)) {
    Write-Host "`nDownloading Node.js $nodeVersion zip (~17 MB)..." -ForegroundColor Yellow
    curl.exe -L -o $zipPath $zipUrl --progress-bar
} else {
    Write-Host "Zip already present: $zipPath"
}

$size = (Get-Item $zipPath -ErrorAction SilentlyContinue).Length
Write-Host "Zip size: $size bytes"

# 2 ── Extract
if (Test-Path $extractBase) { Remove-Item $extractBase -Recurse -Force }
Write-Host "`nExtracting..." -ForegroundColor Yellow
Expand-Archive -Path $zipPath -DestinationPath $extractBase -Force

# 3 ── Move to final location
$extracted = Get-ChildItem $extractBase -Directory | Select-Object -First 1
if ($null -eq $extracted) { Write-Host "ERROR: Nothing extracted"; exit 1 }

if (Test-Path $nodeDir) { Remove-Item $nodeDir -Recurse -Force }
Move-Item $extracted.FullName $nodeDir
Write-Host "Installed to: $nodeDir"

# 4 ── Verify
$nodeBin = "$nodeDir\node.exe"
$npmCmd  = "$nodeDir\npm.cmd"
if (-not (Test-Path $nodeBin)) { Write-Host "ERROR: node.exe not found after extract"; exit 1 }

Write-Host "`n=== Versions ===" -ForegroundColor Green
& $nodeBin --version
& $npmCmd  --version

# 5 ── Persist to user PATH (this session + future sessions)
$currentPath = [System.Environment]::GetEnvironmentVariable("PATH","User")
if ($currentPath -notlike "*$nodeDir*") {
    [System.Environment]::SetEnvironmentVariable("PATH", "$nodeDir;$currentPath", "User")
    Write-Host "Added $nodeDir to user PATH" -ForegroundColor Green
} else {
    Write-Host "$nodeDir already in PATH"
}

# Also set for this process
$env:PATH = "$nodeDir;$env:PATH"

Write-Host "`n=== Quick test ===" -ForegroundColor Cyan
& $nodeBin -e "console.log('Node works! v' + process.version)"
Write-Host "`nNODE_SETUP_COMPLETE" -ForegroundColor Green
