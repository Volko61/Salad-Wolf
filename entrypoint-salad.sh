#!/bin/bash

echo "[Salad-Wolf] Initializing custom startup sequence..."

# 1. Start the Tailscale daemon in the background in userspace mode
echo "[Salad-Wolf] Starting tailscaled..."
tailscaled --tun=userspace-networking --socks5-server=localhost:1055 --outbound-http-proxy-listen=localhost:1055 &

# Give the daemon 5 seconds to initialize
sleep 5

# 2. Authenticate with Tailscale
if [ -z "$TAILSCALE_AUTHKEY" ]; then
  echo "[Salad-Wolf] ERROR: TAILSCALE_AUTHKEY environment variable is missing."
  exit 1
fi

echo "[Salad-Wolf] Authenticating Tailscale..."
tailscale up --authkey="${TAILSCALE_AUTHKEY}" --hostname="salad-wolf-node"

echo "[Salad-Wolf] Your Salad Node's Tailscale IP is:"
tailscale ip -4

# 3. Hand over control to Wolf's original entrypoint
echo "[Salad-Wolf] Launching Games on Whales Wolf..."
exec /entrypoint.sh "$@"