#!/usr/bin/env bash
# Smoke test for dgcosenza/traefik.
# Verifies rootless + read-only + cap_drop ALL execution (uid 1000),
# built-in traefik healthcheck --ping, /ping endpoint, and version.
set -euo pipefail

IMAGE="${1:-${IMAGE:-dgcosenza/traefik:latest}}"
NAME="${NAME:-traefik-smoke}"

cleanup() {
  docker rm -f "$NAME" >/dev/null 2>&1 || true
}
trap cleanup EXIT

echo "== 1. Hardened rootless + read-only run (uid 1000, cap_drop ALL)"
docker run -d --name "$NAME" \
  --read-only \
  --cap-drop ALL \
  --security-opt no-new-privileges:true \
  --tmpfs /data:uid=1000,gid=1000,mode=0750 \
  --tmpfs /tmp:noexec,nosuid,size=16m \
  "$IMAGE"

for _ in $(seq 1 25); do
  status="$(docker inspect -f '{{if .State.Health}}{{.State.Health.Status}}{{else}}none{{end}}' "$NAME")"
  [ "$status" = "healthy" ] && break
  [ "$status" = "unhealthy" ] && { docker logs "$NAME"; exit 1; }
  sleep 2
done
test "$(docker inspect -f '{{.State.Health.Status}}' "$NAME")" = "healthy"
test "$(docker exec "$NAME" id -u)" = "1000"

docker exec "$NAME" traefik healthcheck --ping
PING_BODY="$(docker exec "$NAME" curl -fsS http://127.0.0.1:8080/ping)"
test "$PING_BODY" = "OK"
docker exec "$NAME" traefik version
echo "Smoke test passed."
