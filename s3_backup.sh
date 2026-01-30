#!/bin/bash



DATE=$(date +%F)

BACKUP_DIR="/home/user1/terraform/backups"



tar -czf $BACKUP_DIR/logs-$DATE.tar.gz /var/log/messages /var/log/secure



aws s3 cp $BACKUP_DIR/logs-$DATE.tar.gz s3://anands-log-backup-bucket/


