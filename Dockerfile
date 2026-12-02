FROM ubuntu:22.04

RUN apt-get update && apt-get install -y curl tar ca-certificates && \
    curl -fsSL https://tailscale.com | sh && \
    curl -fsSL "https://github.com" | tar -xz -C /usr/local/bin caddy && \
    curl -fsSL "https://github.com" | tar -xz -C /usr/local/bin coredns && \
    rm -rf /var/lib/apt/lists/*

WORKDIR /app
COPY Corefile Caddyfile start.sh ./
COPY sites /srv/sites
RUN chmod +x start.sh

CMD ["./start.sh"]

