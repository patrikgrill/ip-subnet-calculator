# Static web app served by nginx as a non-root user (port 8080)
FROM nginxinc/nginx-unprivileged:stable-alpine

LABEL org.opencontainers.image.title="IP Subnet Calculator" \
      org.opencontainers.image.description="IPv4/IPv6 subnet calculator with VLSM planner"

COPY nginx.conf /etc/nginx/conf.d/default.conf
COPY public/ /usr/share/nginx/html/

EXPOSE 8080

HEALTHCHECK --interval=30s --timeout=3s --start-period=5s --retries=3 \
  CMD wget -q -O /dev/null http://127.0.0.1:8080/healthz || exit 1
