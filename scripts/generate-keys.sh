#!/bin/bash
set -e

echo "🔑 Generating WireGuard keys..."

mkdir -p /etc/wireguard/keys
cd /etc/wireguard/keys

echo "Generating server keys..."
wg genkey | tee server_private.key | wg pubkey > server_public.key

echo "Generating client keys..."
wg genkey | tee client_private.key | wg pubkey > client_public.key

chmod 600 *.key

echo "✅ Keys generated:"
echo "Server Public Key: $(cat server_public.key)"
echo "Client Public Key: $(cat client_public.key)"
