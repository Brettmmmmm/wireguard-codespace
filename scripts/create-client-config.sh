#!/bin/bash
set -e

echo "📱 Creating client configuration..."

CLIENT_PRIVATE=$(cat /etc/wireguard/keys/client_private.key)
SERVER_PUBLIC=$(cat /etc/wireguard/keys/server_public.key)

CODESPACE_NAME=${CODESPACE_NAME:-"your-codespace"}
ENDPOINT="${CODESPACE_NAME}-51820.preview.app.github.dev:443"

cat > /etc/wireguard/client.conf << EOF
[Interface]
PrivateKey = ${CLIENT_PRIVATE}
Address = 10.0.0.2/24
DNS = 1.1.1.1, 8.8.8.8

[Peer]
PublicKey = ${SERVER_PUBLIC}
Endpoint = ${ENDPOINT}
AllowedIPs = 0.0.0.0/0
PersistentKeepalive = 25
