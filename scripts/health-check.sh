#!/bin/bash

echo "🏥 WireGuard Health Check"
echo "========================="

if command -v wg &> /dev/null; then
    echo "✅ WireGuard is installed: $(wg --version)"
else
    echo "❌ WireGuard not found"
    exit 1
fi

if ip link show wg0 &> /dev/null; then
    echo "✅ Interface wg0 exists"
    wg show wg0
else
    echo "⚠️  Interface wg0 not found"
fi

if [[ $(cat /proc/sys/net/ipv4/ip_forward) == "1" ]]; then
    echo "✅ IP forwarding enabled"
else
    echo "❌ IP forwarding disabled"
fi

if netstat -ulnp | grep :51820 &> /dev/null; then
    echo "✅ Port 51820 is listening"
else
    echo "⚠️  Port 51820 not listening"
fi

[[ -f "/etc/wireguard/wg0.conf" ]] && echo "✅ Server config exists" || echo "❌ Server config missing"
[[ -f "/etc/wireguard/client.conf" ]] && echo "✅ Client config exists" || echo "❌ Client config missing"

echo "========================="
echo "Health check complete!"
