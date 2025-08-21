#!/bin/bash
# Automated Backup Script

SRC_DIR="/opt/app/data"
BACKUP_DIR="/backup/appdata"
LOG_FILE="/var/log/backup_errors.log"
EMAIL="guptasatvic@gmail.com"

DATE=$(date +%F)
DAY=$(date +%u)  # 1=Monday, 7=Sunday
BACKUP_FILE="appdata_backup_${DATE}.tar.gz"
BACKUP_PATH="${BACKUP_DIR}/${BACKUP_FILE}"

# Skip weekends
if [[ "$DAY" -ge 6 ]]; then
    echo "$(date): Weekend detected. Backup skipped." >> $LOG_FILE
    exit 0
fi

mkdir -p $BACKUP_DIR
chmod 700 $BACKUP_DIR

# Perform backup
tar -czf $BACKUP_PATH $SRC_DIR 2>> $LOG_FILE

if [[ $? -eq 0 ]]; then
    SUBJECT="Backup Status for ${DATE}"
    BODY="Backup completed successfully.\nBackup File: ${BACKUP_FILE}"
    echo -e "$BODY" | mail -s "$SUBJECT" $EMAIL
    echo "$(date): Backup successful - $BACKUP_FILE" >> $LOG_FILE
else
    SUBJECT="Backup Status for ${DATE}"
    BODY="Backup FAILED!\nCheck logs at $LOG_FILE"
    echo -e "$BODY" | mail -s "$SUBJECT" $EMAIL
    echo "$(date): Backup FAILED" >> $LOG_FILE
    exit 1
fi

