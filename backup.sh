#!/bin/bash

SOURCE_DIR="/home/ubuntu/linux_project"
BACKUP_DIR="backups"
LOGFILE="logs/backup_$(date +%F).log"
TIMESTAMP=$(date +"%Y-%m-%d_%H-%M-%S")

mkdir -p logs
mkdir -p backups

{
echo "============================"
echo "Backup Script Run"
date
echo "============================"

# Create backup using relative path
tar -czf $BACKUP_DIR/backup_$TIMESTAMP.tar.gz -C $(dirname $SOURCE_DIR) $(basename $SOURCE_DIR)
echo "Backup created at $BACKUP_DIR/backup_$TIMESTAMP.tar.gz"

# Delete backups older than 7 days
find $BACKUP_DIR -type f -name "*.tar.gz" -mtime +7 -exec rm {} \;
echo "Old backups deleted (older than 7 days)"

} >> $LOGFILE

