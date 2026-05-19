#!/usr/bin/env bash
set -euo pipefail

PROJECT_DIR="$(cd "$(dirname "${BASH_SOURCE[0]}")/.." && pwd)"
cd "$PROJECT_DIR"

OK=0
WARN=0
FAIL=0

pass() { printf '[OK] %s\n' "$1"; OK=$((OK+1)); }
warn() { printf '[WARN] %s\n' "$1"; WARN=$((WARN+1)); }
fail_check() { printf '[FAIL] %s\n' "$1"; FAIL=$((FAIL+1)); }
check_url() {
  local name="$1"
  local url="$2"
  if curl -fsS --max-time 10 "$url" >/dev/null 2>&1; then
    pass "$name dapat diakses: $url"
  else
    fail_check "$name tidak dapat diakses: $url"
  fi
}

printf '=== Healthcheck MyCloud ===\n'

if command -v docker >/dev/null 2>&1; then pass "Docker CLI tersedia"; else fail_check "Docker CLI tidak tersedia"; fi
if docker info >/dev/null 2>&1; then pass "Docker daemon berjalan"; else fail_check "Docker daemon tidak berjalan / izin kurang"; fi

printf '\n--- Status Docker Compose ---\n'
if docker compose ps; then pass "docker compose ps berhasil"; else fail_check "docker compose ps gagal"; fi

printf '\n--- Endpoint Aplikasi ---\n'
check_url "Nextcloud melalui Nginx" "http://localhost"
check_url "Grafana" "http://localhost:3000/api/health"
check_url "Prometheus" "http://localhost:9090/-/healthy"

printf '\n--- Prometheus Target ---\n'
if curl -fsS --max-time 10 "http://localhost:9090/api/v1/targets" | grep -q '"health":"up"'; then
  pass "Prometheus memiliki target aktif"
else
  warn "Target Prometheus belum aktif atau endpoint belum siap"
fi

printf '\n--- PostgreSQL ---\n'
if docker compose ps postgres | grep -q 'running\|healthy'; then
  pass "Container PostgreSQL berjalan"
else
  fail_check "Container PostgreSQL tidak berjalan"
fi

printf '\n--- Resource Host ---\n'
df -h . || warn "Gagal membaca disk usage"
free -h || warn "Gagal membaca memory usage"

printf '\nRingkasan: OK=%s WARN=%s FAIL=%s\n' "$OK" "$WARN" "$FAIL"
[[ "$FAIL" -eq 0 ]]
