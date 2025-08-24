#!/bin/bash
set -e

echo "🔄 Starting WireGuard..."

sysctl -w net.ipv4.ip_forward=1
wg-quick up wg0

echo "✅ WireGuard started successfully!"
echo ""
wg show
echo ""
echo "📊 Interface status:"
ip addr show wg0
