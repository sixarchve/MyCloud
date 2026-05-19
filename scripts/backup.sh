#!/usr/bin/env bash
set -euo pipefail

PROJECT_DIR="$(cd "$(dirname "${BASH_SOURCE[0]}")/.." && pwd)"
BACKUP_DIR="$PROJECT_DIR/backups"
TIMESTAMP="$(date +%Y%m%d-%H%M%S)"
WORK_DIR="$BACKUP_DIR/tmp-$TIMESTAMP"
ARCHIVE="$BACKUP_DIR/mycloud-backup-$TIMESTAMP.tar.gz"
RETENTION="${BACKUP_RETENTION:-5}"

cd "$PROJECT_DIR"

if [[ -f .env ]]; then
  set -a
  # shellcheck disable=SC1091
  source .env
  set +a
fi

POSTGRES_DB="${POSTGRES_DB:-mycloud}"
POSTGRES_USER="${POSTGRES_USER:-adminserver}"
RETENTION="${BACKUP_RETENTION:-$RETENTION}"

info() { printf '[INFO] %s\n' "$1"; }
fail() { printf '[ERROR] %s\n' "$1" >&2; exit 1; }

command -v docker >/dev/null 2>&1 || fail "Docker tidak ditemukan."
docker info >/dev/null 2>&1 || fail "Docker belum berjalan atau user tidak punya izin."
docker compose ps postgres >/dev/null 2>&1 || fail "Service postgres tidak ditemukan. Jalankan docker compose up -d."
docker compose ps nextcloud >/dev/null 2>&1 || fail "Service nextcloud tidak ditemukan. Jalankan docker compose up -d."

mkdir -p "$WORK_DIR" "$BACKUP_DIR"
trap 'rm -rf "$WORK_DIR"' EXIT

info "Backup database PostgreSQL..."
docker compose exec -T postgres pg_dump -U "$POSTGRES_USER" "$POSTGRES_DB" > "$WORK_DIR/postgres.sql"

info "Backup data Nextcloud dari volume nextcloud_data..."
docker run --rm \
  -v mycloud_nextcloud_data:/volume:ro \
  -v "$WORK_DIR":/backup \
  alpine:latest \
  tar -czf /backup/nextcloud-data.tar.gz -C /volume .

info "Membuat arsip backup final..."
tar -czf "$ARCHIVE" -C "$WORK_DIR" postgres.sql nextcloud-data.tar.gz

info "Membersihkan backup lama, menyimpan $RETENTION arsip terbaru..."
find "$BACKUP_DIR" -maxdepth 1 -name 'mycloud-backup-*.tar.gz' -type f -printf '%T@ %p\n' \
  | sort -nr \
  | awk -v keep="$RETENTION" 'NR>keep {print $2}' \
  | xargs -r rm -f

info "Backup selesai: $ARCHIVE"
