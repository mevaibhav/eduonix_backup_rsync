#!/bin/bash

# Load configuration
source ./backup.conf

DATE=$(date +%Y-%m-%d_%H-%M-%S)

TEMP_BACKUP="$BACKUP_DIR/backup_$DATE"
ARCHIVE="$BACKUP_DIR/backup_$DATE.tar.gz"

echo "Starting backup at $(date)"

mkdir -p "$TEMP_BACKUP"

rsync -av --delete "$SOURCE_DIR/" "$TEMP_BACKUP"

tar -czf "$ARCHIVE" -C "$BACKUP_DIR" "backup_$DATE"

rm -rf "$TEMP_BACKUP"

echo "Backup stored as $ARCHIVE"

find "$BACKUP_DIR" -name "*.tar.gz" -type f -mtime +$RETENTION_DAYS -delete

echo "Old backups cleaned"
echo "Backup completed at $(date)"
