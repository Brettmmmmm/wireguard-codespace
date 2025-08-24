# Troubleshooting WireGuard in Codespace

## Common Issues

### 1. Permission Denied Errors
```bash
sudo chmod +x scripts/*.sh
sudo bash setup.sh
```

### 2. Kernel Module Not Found
Try userspace implementation:
```bash
wg-quick up wg0 --userspace
```

### 3. Port Not Accessible
- Check Codespace port forwarding in VS Code
- Ensure port 51820 is forwarded
- Set visibility to "Public"

### 4. Connection Timeouts
- Verify endpoint URL in client config
- Check if Codespace is sleeping
- Test with ping first

## Debug Commands
```bash
wg show
ip addr show wg0
ip route
journalctl -u wg-quick@wg0
```
