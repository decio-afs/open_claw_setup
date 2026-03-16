#!/bin/bash
# OpenClaw Database Backup Script
# Usage: ./backup.sh [destination_path]

set -e

# Configuration
BACKUP_DIR="${1:-/backups/openclaw}"
RETENTION_DAYS=30
TIMESTAMP=$(date +%Y%m%d_%H%M%S)
BACKUP_FILE="openclaw_db_${TIMESTAMP}.sql.gz"

# Colors for output
RED='\033[0;31m'
GREEN='\033[0;32m'
YELLOW='\033[1;33m'
NC='\033[0m' # No Color

log() {
    echo -e "${GREEN}[$(date +'%Y-%m-%d %H:%M:%S')]${NC} $1"
}

warn() {
    echo -e "${YELLOW}[WARNING]${NC} $1"
}

error() {
    echo -e "${RED}[ERROR]${NC} $1"
    exit 1
}

# Create backup directory
mkdir -p "$BACKUP_DIR"

# Check if database URL is set
if [ -z "$DATABASE_URL" ]; then
    error "DATABASE_URL environment variable not set"
fi

log "Starting database backup..."
log "Destination: $BACKUP_DIR/$BACKUP_FILE"

# Parse database URL (format: postgresql://user:pass@host:port/dbname)
# Simple backup using pg_dump if PostgreSQL
if [[ "$DATABASE_URL" == *"postgres"* ]]; then
    log "Detected PostgreSQL database"
    pg_dump "$DATABASE_URL" | gzip > "$BACKUP_DIR/$BACKUP_FILE"
else
    warn "Unknown database type, attempting generic backup"
    # Add other database backup logic here
fi

# Verify backup
if [ -f "$BACKUP_DIR/$BACKUP_FILE" ]; then
    SIZE=$(du -h "$BACKUP_DIR/$BACKUP_FILE" | cut -f1)
    log "Backup completed successfully: $SIZE"
else
    error "Backup file not created"
fi

# Clean up old backups
log "Cleaning up backups older than $RETENTION_DAYS days..."
find "$BACKUP_DIR" -name "openclaw_db_*.sql.gz" -mtime +$RETENTION_DAYS -delete

log "Backup process completed"

# Optional: Upload to cloud storage
if [ -n "$S3_BUCKET" ]; then
    log "Uploading to S3..."
    aws s3 cp "$BACKUP_DIR/$BACKUP_FILE" "s3://$S3_BUCKET/backups/"
    log "Upload completed"
fi