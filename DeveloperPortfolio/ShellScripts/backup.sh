#!/bin/bash
# Author: Kaushik Shankar Hansdah

if [ $# -eq 0 ]; then
    echo "Usage: ./backup.sh <folder>"
    exit 1
fi

SRC="$1"
if [ ! -d "$SRC" ]; then
    echo "Error: folder '$SRC' does not exist."
    exit 1
fi

DEST="$HOME/DeveloperPortfolio_Backups"
mkdir -p "$DEST"
STAMP=$(date +%Y-%m-%d_%H-%M-%S)
FILE="backup_$STAMP.tar.gz"

if tar -czf "$DEST/$FILE" -C "$(dirname "$SRC")" "$(basename "$SRC")"; then
    SIZE=$(du -h "$DEST/$FILE" | cut -f1)
    echo "Backup successful: $FILE (size: $SIZE)"
    echo "$STAMP - SUCCESS - $FILE ($SIZE)" >> "$DEST/backup.log"
else
    echo "Backup failed."
    echo "$STAMP - FAILED - $SRC" >> "$DEST/backup.log"
    exit 1
fi
