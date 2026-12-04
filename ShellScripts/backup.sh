
#!/bin/bash

# Author: Yash Sharma | Roll Number: 2601730052

if [ -z "$1" ]; then
    echo "Usage: ./backup.sh <folder>"
    exit 1
fi

SOURCE_FOLDER="$1"

if [ ! -d "$SOURCE_FOLDER" ]; then
    echo "Error: Folder does not exist: $SOURCE_FOLDER"
    exit 1
fi

SOURCE_PATH=$(realpath "$SOURCE_FOLDER")
BACKUP_DIR="$HOME/DeveloperPortfolio_Backups"

mkdir -p "$BACKUP_DIR"

TIMESTAMP=$(date +"%Y-%m-%d_%H-%M-%S")
BACKUP_FILE="$BACKUP_DIR/backup_${TIMESTAMP}.tar.gz"
LOG_FILE="$BACKUP_DIR/backup.log"

if tar -czf "$BACKUP_FILE" -C "$(dirname "$SOURCE_PATH")" "$(basename "$SOURCE_PATH")"; then
    SIZE=$(du -h "$BACKUP_FILE" | awk '{print $1}')

    echo "Backup created successfully!"
    echo "Backup filename: $(basename "$BACKUP_FILE")"
    echo "Backup size: $SIZE"

    echo "$(date '+%Y-%m-%d %H:%M:%S') - SUCCESS: $(basename "$BACKUP_FILE"), Size: $SIZE" >> "$LOG_FILE"
else
    echo "Error: Backup creation failed."

    echo "$(date '+%Y-%m-%d %H:%M:%S') - FAILED: $SOURCE_PATH" >> "$LOG_FILE"
    exit 1
fi
