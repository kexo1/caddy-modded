# Step 1: Build Caddy with plugins
FROM caddy:2-builder AS builder

ENV GOPROXY=direct

RUN xcaddy build \
    --with github.com/caddy-dns/cloudflare \
    --with github.com/sablierapp/sablier-caddy-plugin \
    --with github.com/zhangjiayin/caddy-geoip2


# Step 2: Runtime image
FROM caddy:2-alpine

COPY --from=builder /usr/bin/caddy /usr/bin/caddy