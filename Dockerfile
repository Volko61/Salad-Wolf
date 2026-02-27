# Start from the official Games on Whales Wolf image
FROM ghcr.io/games-on-whales/wolf:stable

# Switch to root to install dependencies 
USER root

# Install Tailscale and networking utilities
RUN apt-get update && apt-get install -y \
    curl \
    iptables \
    iproute2 \
    && curl -fsSL https://tailscale.com/install.sh | sh \
    && apt-get clean && rm -rf /var/lib/apt/lists/*

# Copy our custom boot script into the container
COPY entrypoint-salad.sh /entrypoint-salad.sh
RUN chmod +x /entrypoint-salad.sh

# Override the default Wolf entrypoint with our own
ENTRYPOINT ["/entrypoint-salad.sh"]