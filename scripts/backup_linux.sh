#!/bin/bash

SOURCE="$1"
DESTINATION="$2"

if [ -z "$SOURCE" ] || [ -z "$DESTINATION" ]; then
    echo "Usage: ./backup_linux.sh source_folder backup_folder"
    exit 1
fi

if [ ! -d "$SOURCE" ]; then
    echo "Error: Source folder does not exist!"
    exit 1
fi

mkdir -p "$DESTINATION"

BACKUP_NAME="backup_$(date +%Y%m%d_%H%M%S)"

cp -r "$SOURCE" "$DESTINATION/$BACKUP_NAME"

echo "Backup completed successfully!"
echo "Backup saved at: $DESTINATION/$BACKUP_NAME"
