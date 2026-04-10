#!/bin/bash
# LighthouseDesk — Backup script
# Usage: ./scripts/backup.sh
# Recommended: add to cron → 0 2 * * * /path/to/backup.sh

set -euo pipefail

COMPOSE_FILE="$(dirname "$0")/../docker-compose.yml"
ENV_FILE="$(dirname "$0")/../.env"
BACKUP_DIR="/var/backups/lighthousedesk"
DATE=$(date +%Y-%m-%d_%H-%M-%S)

# Load env vars
set -a && source "$ENV_FILE" && set +a

mkdir -p "$BACKUP_DIR"

echo "==> LighthouseDesk Backup — $DATE"

# 1. PostgreSQL dump
echo "==> Backing up PostgreSQL..."
docker compose -f "$COMPOSE_FILE" exec -T postgres \
    pg_dump -U "$POSTGRES_USER" "$POSTGRES_DB" | gzip \
    > "$BACKUP_DIR/postgres_${DATE}.sql.gz"

echo "    Saved: postgres_${DATE}.sql.gz"

# 2. Uploaded files / storage
echo "==> Backing up storage volume..."
docker run --rm \
    --volumes-from "$(docker compose -f "$COMPOSE_FILE" ps -q rails)" \
    -v "$BACKUP_DIR":/backup \
    alpine \
    tar czf "/backup/storage_${DATE}.tar.gz" /app/storage

echo "    Saved: storage_${DATE}.tar.gz"

# 3. Clean up backups older than 14 days
echo "==> Pruning backups older than 14 days..."
find "$BACKUP_DIR" -name "*.gz" -mtime +14 -delete

echo "==> Backup complete. Files in: $BACKUP_DIR"
ls -lh "$BACKUP_DIR"
