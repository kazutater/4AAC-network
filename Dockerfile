FROM alpine:latest
RUN apk add --no-cache tailscale caddy coredns ca-certificates
WORKDIR /app
COPY Corefile Caddyfile start.sh ./
COPY sites /srv/sites
RUN chmod +x start.sh
CMD ["./start.sh"]
