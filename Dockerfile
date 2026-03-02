FROM alpine:latest

RUN set -eux; \
    apk add --no-cache ca-certificates curl; \
    update-ca-certificates; \
    curl -fsSL "https://github.com/GenshinMinecraft/komari-monitor-rs/releases/download/latest/komari-monitor-rs-linux-x86_64-musl" \
      -o /usr/local/bin/komari-monitor-rs; \
    chmod +x /usr/local/bin/komari-monitor-rs
ENTRYPOINT ["/usr/local/bin/komari-monitor-rs"]
CMD ["--http-server", "114514", "--token", "1919810", "--ip-provider", "ipinfo", "--log-level", "info"]
