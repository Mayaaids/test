# Deployment script for SafeBuddy Guardian (PowerShell)
# This script prepares the app for deployment

Write-Host "🚀 SafeBuddy Guardian - Deployment Preparation" -ForegroundColor Cyan
Write-Host "==============================================" -ForegroundColor Cyan
Write-Host ""

# Check if we're in the right directory
if (-not (Test-Path "package.json")) {
    Write-Host "❌ Error: package.json not found. Please run this from the project root." -ForegroundColor Red
    exit 1
}

Write-Host "✅ Project directory found" -ForegroundColor Green

# Install dependencies
Write-Host "📦 Installing dependencies..." -ForegroundColor Yellow
npm install

if ($LASTEXITCODE -ne 0) {
    Write-Host "❌ Failed to install dependencies" -ForegroundColor Red
    exit 1
}

# Build the project
Write-Host "🔨 Building project..." -ForegroundColor Yellow
npm run build

if ($LASTEXITCODE -eq 0) {
    Write-Host ""
    Write-Host "✅ Build successful!" -ForegroundColor Green
    Write-Host ""
    Write-Host "📋 Next steps:" -ForegroundColor Cyan
    Write-Host "1. Push this code to GitHub" -ForegroundColor White
    Write-Host "2. Go to render.com (or railway.app / fly.io)" -ForegroundColor White
    Write-Host "3. Connect your GitHub repository" -ForegroundColor White
    Write-Host "4. Follow the deployment guide in DEPLOYMENT.md" -ForegroundColor White
    Write-Host ""
    Write-Host "🎉 Your app is ready to deploy!" -ForegroundColor Green
} else {
    Write-Host "❌ Build failed. Please check the errors above." -ForegroundColor Red
    Write-Host ""
    Write-Host "ℹ️  Note: If you see package.json errors, this might be a local environment issue." -ForegroundColor Yellow
    Write-Host "   Deployment platforms use clean environments and should work fine." -ForegroundColor Yellow
    exit 1
}

