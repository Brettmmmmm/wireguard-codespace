#!/bin/bash
set -e

echo "📦 Installing WireGuard..."

apt-get update
apt-get install -y \
    wireguard \
    wireguard-tools \
    qrencode \
    iptables \
    resolvconf

echo "✅ WireGuard installed successfully"
