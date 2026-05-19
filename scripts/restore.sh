#!/usr/bin/env bash
set -euo pipefail

PROJECT_DIR="$(cd "$(dirname "${BASH_SOURCE[0]}")/.." && pwd)"
ARCHIVE="${1:-}"
RESTORE_TEXT="RESTORE"

cd "$PROJECT_DIR"

info() { printf '[INFO] %s\n' "$1"; }
fail() { printf '[ERROR] %s\n' "$1" >&2; exit 1; }

[[ -n "$ARCHIVE" ]] || fail "Gunakan: ./scripts/restore.sh backups/mycloud-backup-YYYYmmdd-HHMMSS.tar.gz"
[[ -f "$ARCHIVE" ]] || fail "File backup tidak ditemukan: $ARCHIVE"

if [[ -f .env ]]; then
  set -a
  # shellcheck disable=SC1091
  source .env
  set +a
fi

POSTGRES_DB="${POSTGRES_DB:-mycloud}"
POSTGRES_USER="${POSTGRES_USER:-adminserver}"
TMP_DIR="$(mktemp -d)"
trap 'rm -rf "$TMP_DIR"' EXIT

cat <<WARN
PERINGATAN:
Restore akan menimpa database PostgreSQL dan data Nextcloud saat ini.
Pastikan file backup benar sebelum lanjut.
Ketik RESTORE untuk melanjutkan.
WARN
read -r CONFIRM
[[ "$CONFIRM" == "$RESTORE_TEXT" ]] || fail "Restore dibatalkan."

info "Mengekstrak arsip backup..."
tar -xzf "$ARCHIVE" -C "$TMP_DIR"
[[ -f "$TMP_DIR/postgres.sql" ]] || fail "postgres.sql tidak ditemukan dalam backup."
[[ -f "$TMP_DIR/nextcloud-data.tar.gz" ]] || fail "nextcloud-data.tar.gz tidak ditemukan dalam backup."

command -v docker >/dev/null 2>&1 || fail "Docker tidak ditemukan."
docker info >/dev/null 2>&1 || fail "Docker belum berjalan atau user tidak punya izin."

info "Menghentikan Nextcloud sementara..."
docker compose stop nextcloud nginx >/dev/null

info "Restore data Nextcloud ke volume..."
docker run --rm -v mycloud_nextcloud_data:/volume -v "$TMP_DIR":/backup alpine:latest sh -c 'rm -rf /volume/* /volume/.[!.]* /volume/..?* 2>/dev/null || true; tar -xzf /backup/nextcloud-data.tar.gz -C /volume'

info "Menyalakan PostgreSQL..."
docker compose up -d postgres >/dev/null

info "Restore database PostgreSQL..."
docker compose exec -T postgres psql -U "$POSTGRES_USER" -d postgres -c "SELECT pg_terminate_backend(pid) FROM pg_stat_activity WHERE datname='$POSTGRES_DB';" >/dev/null || true
docker compose exec -T postgres dropdb -U "$POSTGRES_USER" --if-exists "$POSTGRES_DB"
docker compose exec -T postgres createdb -U "$POSTGRES_USER" "$POSTGRES_DB"
docker compose exec -T postgres psql -U "$POSTGRES_USER" "$POSTGRES_DB" < "$TMP_DIR/postgres.sql"

info "Menyalakan semua service..."
docker compose up -d
info "Restore selesai. Jalankan ./scripts/healthcheck.sh untuk verifikasi."
