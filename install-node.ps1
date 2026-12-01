# Node.js silent install script
$msi = "$env:TEMP\node-install.msi"
$logFile = "$env:TEMP\node-install-verbose.log"
$nodeDir = "C:\Program Files\nodejs"

Write-Host "=== Node.js Installer ===" -ForegroundColor Cyan
Write-Host "MSI: $msi"
Write-Host "Target: $nodeDir"

# Check if MSI exists
if (-not (Test-Path $msi)) {
    Write-Host "MSI not found at $msi, downloading..." -ForegroundColor Yellow
    curl.exe -L -o $msi "https://nodejs.org/dist/v20.17.0/node-v20.17.0-x64.msi" --progress-bar
}

Write-Host "MSI size: $((Get-Item $msi).Length) bytes"

# Kill any existing msiexec
Get-Process msiexec -ErrorAction SilentlyContinue | Stop-Process -Force -ErrorAction SilentlyContinue
Start-Sleep -Seconds 3

# Run MSI with explicit install directory
Write-Host "Running installer..." -ForegroundColor Yellow
$args = @(
    "/i", "`"$msi`"",
    "INSTALLDIR=`"$nodeDir`"",
    "/qn",
    "/norestart",
    "/l*v", "`"$logFile`""
)
Start-Process "msiexec.exe" -ArgumentList $args -Wait -Verb RunAs

Start-Sleep -Seconds 5

# Check result
Write-Host "=== Checking result ===" -ForegroundColor Cyan
$locations = @(
    "C:\Program Files\nodejs\node.exe",
    "C:\Program Files (x86)\nodejs\node.exe",
    "$env:ProgramFiles\nodejs\node.exe"
)

$found = $false
foreach ($loc in $locations) {
    if (Test-Path $loc) {
        Write-Host "FOUND: $loc" -ForegroundColor Green
        & $loc --version
        $found = $true
        break
    }
}

if (-not $found) {
    Write-Host "Not found in common paths. Searching drive..." -ForegroundColor Yellow
    Get-ChildItem C:\ -Recurse -Filter "node.exe" -ErrorAction SilentlyContinue |
        Where-Object { $_.DirectoryName -notlike "*AppData*" } |
        Select-Object -ExpandProperty FullName |
        Select-Object -First 5

    Write-Host "--- Last 30 lines of install log ---" -ForegroundColor Yellow
    if (Test-Path $logFile) {
        Get-Content $logFile -Tail 30
    } else {
        Write-Host "No log file found"
    }
}
