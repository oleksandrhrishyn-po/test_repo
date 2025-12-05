# run.ps1 - Stop, rebuild, and serve MkDocs documentation

param(
    [int]$Port = 8000
)

$ErrorActionPreference = "Stop"

# Change to script directory
$ScriptDir = Split-Path -Parent $MyInvocation.MyCommand.Path
Set-Location $ScriptDir

Write-Host "📁 Working directory: $ScriptDir" -ForegroundColor Cyan
Write-Host ""

Write-Host "🛑 Stopping any running MkDocs servers..." -ForegroundColor Yellow

# Find and kill any process using the specified port
$port = $Port
$connection = Get-NetTCPConnection -LocalPort $port -State Listen -ErrorAction SilentlyContinue

if ($connection) {
    $processId = $connection.OwningProcess
    Write-Host "   Found process $processId on port $port, stopping it..." -ForegroundColor Yellow
    Stop-Process -Id $processId -Force -ErrorAction SilentlyContinue
    Start-Sleep -Seconds 1
    Write-Host "   Server stopped" -ForegroundColor Green
} else {
    Write-Host "   No server running on port $port" -ForegroundColor Green
}

Write-Host ""
Write-Host "🧹 Cleaning old build..." -ForegroundColor Yellow
if (Test-Path "site") {
    Remove-Item -Path "site" -Recurse -Force
    Write-Host "   Removed site directory" -ForegroundColor Green
}

Write-Host ""
Write-Host "🔨 Building documentation..." -ForegroundColor Yellow
python -m mkdocs build --clean

Write-Host ""
Write-Host "🚀 Starting MkDocs server with hot reload..." -ForegroundColor Green
Write-Host ""
Write-Host "📚 Documentation will be available at: http://127.0.0.1:$port/" -ForegroundColor Cyan
Write-Host "🔄 Hot reload: Edit any .md file and save to see changes instantly" -ForegroundColor Cyan
Write-Host ""
Write-Host "Press Ctrl+C to stop the server" -ForegroundColor Gray
Write-Host ""

python -m mkdocs serve --dev-addr "127.0.0.1:$port" --dirtyreload

