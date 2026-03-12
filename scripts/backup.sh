#!/bin/bash

# Config
SOURCE="/var/www/html"
DEST="/home/ethnmz/backups"
DATE=$(date +%Y-%m-%d_%H-%M-%S)
LOGFILE="/home/ethnmz/backups/backup.log"

# Create backup dir if it doesn't exist
mkdir -p $DEST

# Run backup
cp -r $SOURCE $DEST/html_backup_$DATE

# Log it
echo "[$DATE] Backup completed: html_backup_$DATE" >> $LOGFILE

echo "Backup done!"
