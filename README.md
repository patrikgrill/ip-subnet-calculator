# IP Subnet Calculator

A self-hosted subnet calculator for IPv4 and IPv6. It is a purely static web app with
no external dependencies. All calculations run in the browser; no data is sent to a server.

## Features

- **Input**: `192.168.1.10/24`, `10.0.0.1 255.255.0.0`, wildcard masks (`10.0.0.1 0.0.0.255`),
  `2001:db8::1/48`, IPv4-mapped (`::ffff:192.0.2.1`). Without a prefix, IPv4 uses the
  classful default and IPv6 uses /64.
- **Subnet mask drop-down**: pick any mask by hand instead of typing it. IPv4 lists every mask
  from `0.0.0.0 /0` to `255.255.255.255 /32` with its host count; IPv6 lists /0–/128.
  The drop-down follows what you type, and picking a mask updates the input field.
- **Result**: network, mask, wildcard, broadcast, host range, number of hosts
  (including /31 per RFC 3021), network class, address type (private, CGNAT, ULA,
  link-local, documentation, …), hex value, PTR name
- **Binary view** with network and host bits in different colors
- **Split into subnets** of any longer prefix, with a table and CSV export (`;`-separated)
- **VLSM planner** (IPv4): enter one requirement per line as `name hosts`. The largest
  subnets are allocated first, and the remaining free space is listed as CIDR blocks.
- Click any value to copy it. The input is stored in the URL (`#q=10.0.0.0%2F8`),
  so results can be shared as a link.
- Light and dark theme, following the system setting

## Running with Docker

```bash
docker compose up -d --build
```

The app is then available at `http://<host>:8080`. Change the port in
`docker-compose.yml` (e.g. `"80:8080"`).

Without Compose:

```bash
docker build -t ip-subnet-calculator .
docker run -d --name ip-subnet-calculator -p 8080:8080 --read-only --tmpfs /tmp \
  --cap-drop ALL --security-opt no-new-privileges:true --restart unless-stopped ip-subnet-calculator
```

Container properties:

- Base image `nginxinc/nginx-unprivileged:stable-alpine`: nginx does not run as root
  and listens on port 8080
- Read-only file system, no Linux capabilities, `no-new-privileges`
- Strict Content Security Policy (own sources only) and other security headers
- Health check via `GET /healthz`

Behind a reverse proxy (Traefik, Caddy, nginx), just forward to port 8080 of the
container. The proxy handles TLS.

## Development

Requires Node.js 20 or newer. There are no other dependencies.

```bash
node dev-server.js        # http://localhost:8080
npm test                  # unit tests for the calculation core
```

## Layout

```
public/
  index.html     UI
  style.css      styles (light/dark)
  app.js         UI logic
  subnet.js      calculation core (IPv4/IPv6 with BigInt, VLSM, CIDR ranges)
  favicon.svg
tests/           Node tests for subnet.js
Dockerfile, nginx.conf, docker-compose.yml
```
