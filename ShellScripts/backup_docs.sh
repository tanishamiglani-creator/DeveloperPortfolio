#!/bin/bash
# Automated Backup Script for System Documentation
# Author: Tanisha Miglani

SOURCE_DIR="Linux"
BACKUP_DIR="ShellScripts/backups"
TIMESTAMP=$(date +"%Y%m%d_%H%M%S")
ARCHIVE_NAME="linux_docs_backup_${TIMESTAMP}.tar.gz"

mkdir -p "$BACKUP_DIR"

if [ -d "$SOURCE_DIR" ]; then
    tar -czf "${BACKUP_DIR}/${ARCHIVE_NAME}" "$SOURCE_DIR"
    echo "Backup created successfully: ${BACKUP_DIR}/${ARCHIVE_NAME}"
    ls -lh "${BACKUP_DIR}/${ARCHIVE_NAME}"
else
    echo "Error: Source directory '$SOURCE_DIR' not found!"
    exit 1
fi
