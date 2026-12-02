#!/bin/sh
tailscaled --tun=userspace-networking --socks5-server=localhost:1055 &
sleep 3
tailscale up --authkey=$TS_AUTHKEY --hostname=4aac-core
coredns -conf /app/Corefile &
caddy run --config /app/Caddyfile
