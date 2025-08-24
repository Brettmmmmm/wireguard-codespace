#!/bin/bash
echo "🔧 Setting up Git repository..."

git init
git add .
git commit -m "🚀 Initial WireGuard Codespace setup

- Complete automated WireGuard server setup
- One-click Codespace deployment
- Client config with QR code generation
- Health checks and management scripts
- Multi-client support"

echo "✅ Repository initialized!"
echo ""
echo "📋 Run these commands to push to GitHub:"
echo "git remote add origin https://github.com/Brettmmmmm/wireguard-codespace.git"
echo "git branch -M main" 
echo "git push -u origin main"
