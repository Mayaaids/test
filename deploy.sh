#!/bin/bash
# Deployment script for SafeBuddy Guardian
# This script prepares the app for deployment

echo "🚀 SafeBuddy Guardian - Deployment Preparation"
echo "=============================================="

# Check if we're in the right directory
if [ ! -f "package.json" ]; then
  echo "❌ Error: package.json not found. Please run this from the project root."
  exit 1
fi

echo "✅ Project directory found"

# Install dependencies
echo "📦 Installing dependencies..."
npm install

# Build the project
echo "🔨 Building project..."
npm run build

if [ $? -eq 0 ]; then
  echo "✅ Build successful!"
  echo ""
  echo "📋 Next steps:"
  echo "1. Push this code to GitHub"
  echo "2. Go to render.com (or railway.app / fly.io)"
  echo "3. Connect your GitHub repository"
  echo "4. Follow the deployment guide in DEPLOYMENT.md"
  echo ""
  echo "🎉 Your app is ready to deploy!"
else
  echo "❌ Build failed. Please check the errors above."
  exit 1
fi

