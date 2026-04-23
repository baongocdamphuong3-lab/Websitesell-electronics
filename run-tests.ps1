# Script tự động chạy tests
Write-Host "========================================" -ForegroundColor Cyan
Write-Host "  Assignment ASP.NET - Test Runner" -ForegroundColor Cyan
Write-Host "========================================" -ForegroundColor Cyan
Write-Host ""

# Bước 1: Shutdown build server
Write-Host "[1/4] Shutting down build server..." -ForegroundColor Yellow
dotnet build-server shutdown
if ($LASTEXITCODE -eq 0) {
    Write-Host "✓ Build server shut down successfully" -ForegroundColor Green
} else {
    Write-Host "✗ Failed to shutdown build server" -ForegroundColor Red
}
Write-Host ""

# Bước 2: Clean project
Write-Host "[2/4] Cleaning project..." -ForegroundColor Yellow
dotnet clean --verbosity quiet
if ($LASTEXITCODE -eq 0) {
    Write-Host "✓ Project cleaned successfully" -ForegroundColor Green
} else {
    Write-Host "✗ Failed to clean project" -ForegroundColor Red
}
Write-Host ""

# Bước 3: Restore packages
Write-Host "[3/4] Restoring packages..." -ForegroundColor Yellow
dotnet restore --verbosity quiet
if ($LASTEXITCODE -eq 0) {
    Write-Host "✓ Packages restored successfully" -ForegroundColor Green
} else {
    Write-Host "✗ Failed to restore packages" -ForegroundColor Red
    exit 1
}
Write-Host ""

# Bước 4: Run tests
Write-Host "[4/4] Running tests..." -ForegroundColor Yellow
Write-Host ""
dotnet test Assignment_ASP.NET.Tests/Assignment_ASP.NET.Tests.csproj --verbosity normal --no-restore

Write-Host ""
if ($LASTEXITCODE -eq 0) {
    Write-Host "========================================" -ForegroundColor Green
    Write-Host "  ✓ ALL TESTS PASSED!" -ForegroundColor Green
    Write-Host "========================================" -ForegroundColor Green
} else {
    Write-Host "========================================" -ForegroundColor Red
    Write-Host "  ✗ SOME TESTS FAILED" -ForegroundColor Red
    Write-Host "========================================" -ForegroundColor Red
    Write-Host ""
    Write-Host "Check the error messages above for details." -ForegroundColor Yellow
}

Write-Host ""
Write-Host "Press any key to exit..." -ForegroundColor Cyan
$null = $Host.UI.RawUI.ReadKey("NoEcho,IncludeKeyDown")
