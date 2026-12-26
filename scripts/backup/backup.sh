#!/bin/bash

# LinuxOps - Automated Backup System

set -euo pipefail

BACKUP_DIR="/mnt/linuxops-data/backups"
TIMESTAMP=$(date +"%Y-%m-%d_%H-%M-%S")

mkdir -p "$BACKUP_DIR"

ARCHIVE="$BACKUP_DIR/linuxops_backup_$TIMESTAMP.tar.gz"

tar -czf "$ARCHIVE" \
    --exclude="LinuxOps/logs/*" \
    --exclude="LinuxOps/backups/*" \
    -C "$HOME" LinuxOps

sha256sum "$ARCHIVE" > "$ARCHIVE.sha256"

echo "Backup completed successfully."
echo "Archive: $ARCHIVE"
echo "Checksum: $ARCHIVE.sha256"
