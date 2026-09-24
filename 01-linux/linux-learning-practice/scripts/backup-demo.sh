#!/bin/bash

echo "===== Backup Demo Script ====="

# Create a backup folder with date
BACKUP_DIR="$HOME/linux-learning-practice/logs/backup-$(date +%F)"
mkdir -p "$BACKUP_DIR"

# Copy important files into backup
cp ~/linux-learning-practice/README.md "$BACKUP_DIR/"
cp ~/linux-learning-practice/scripts/system-info.sh "$BACKUP_DIR/"

echo "Backup created at: $BACKUP_DIR"
echo "Files in backup:"
ls -l "$BACKUP_DIR"

echo "=============================="
