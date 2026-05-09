#!/bin/bash

# Config
BACKUP_DIR="./backups"
LOG_FILE="./container_health.log"
TIMESTAMP=$(date +"%Y-%m-%d_%H-%M-%S")

# Create backup directory if it doesn't exist
mkdir -p "$BACKUP_DIR"

echo "--- Docker Health Check - $TIMESTAMP ---" >> "$LOG_FILE"

# Check if Docker service is running
if ! systemctl is-active --quiet docker; then
    echo "Docker service is NOT running!" >> "$LOG_FILE"
    exit 1
fi

# List all running containers and save to log
echo "Currently running containers:" >> "$LOG_FILE"
docker ps --format "Table {{.Names}}\t{{.Status}}" >> "$LOG_FILE"

# Simple Backup Logic
# Example: Backup the configuration or data folder
echo "Starting backup" >> "$LOG_FILE"
tar -czf "$BACKUP_DIR/backup_$TIMESTAMP.tar.gz" ./data_to_backup 2>> "$LOG_FILE"

if [ $? -eq 0 ]; then
    echo "Backup completed: backup_$TIMESTAMP.tar.gz" >> "$LOG_FILE"
else
    echo "Backup failed or directory not found!" >> "$LOG_FILE"
fi

echo "--------------------------------------" >> "$LOG_FILE"