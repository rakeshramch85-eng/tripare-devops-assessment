#!/bin/bash

set -e

BACKUP_DIR="backups"

LATEST_BACKUP=$(ls -t "$BACKUP_DIR"/*.sql | head -n 1)

if [ -z "$LATEST_BACKUP" ]; then
    echo "No backup file found."
    exit 1
fi

echo "Restoring from $LATEST_BACKUP"

cat "$LATEST_BACKUP" | docker exec -i tripare-postgres psql \
    -U postgres \
    -d hoteldb

echo "Restore completed successfully."