#!/bin/bash
set -e

echo "🚀 Starting WireGuard Codespace Setup..."

chmod +x scripts/*.sh
./scripts/install-wireguard.sh
./scripts/generate-keys.sh
./scripts/setup-server.sh
./scripts/create-client-config.sh

echo "✅ WireGuard setup complete!"
echo "📝 Check README.md for next steps"
