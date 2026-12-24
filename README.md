# caddy-modded

Custom [Caddy 2](https://caddyserver.com/) Docker image built weekly via GitHub Actions and published to GitHub Container Registry (`ghcr.io/kexo1/caddy-modded`).

## Included Plugins

- [`github.com/caddy-dns/cloudflare`](https://github.com/caddy-dns/cloudflare) — Cloudflare DNS-01 ACME challenge support
- [`github.com/sablierapp/sablier-caddy-plugin`](https://github.com/sablierapp/sablier-caddy-plugin) — On-demand container start/stop middleware
- [`github.com/zhangjiayin/caddy-geoip2`](https://github.com/zhangjiayin/caddy-geoip2) — MaxMind GeoIP2 request matching

## Usage

```yaml
services:
  caddy:
    image: ghcr.io/kexo1/caddy-modded:latest
    # ...
```

## Automated Builds

- Rebuilds automatically every **Saturday at 23:00 UTC** (`--pull --no-cache`) from `caddy:2-builder` and `caddy:2-alpine`.
- Verifies the Caddy binary and all compiled plugins (`caddy list-modules`) before pushing.
- Publishes both `:latest` and a date-stamped rollback tag (`:YYYYMMDD`).
