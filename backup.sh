#!/bin/bash
# backup.sh - make a dated, compressed backup of one team folder
# Run as: sudo ./backup.sh team

# 1. Stop if no team was given
if [ -z "$1" ]; then
    echo "Usage: sudo ./backup.sh team"
    exit 1
fi

TEAM=$1

# 2. Stop if the team folder is missing
if [ ! -d "/srv/$TEAM" ]; then
    echo "/srv/$TEAM does not exist"
    exit 1
fi

# 3. Make the backup, and only report success if tar worked
FILE="/srv/backups/${TEAM}_$(date +%Y-%m-%d).tar.gz"

if tar -czf "$FILE" "/srv/$TEAM"; then
    echo "Backup saved to $FILE"
else
    echo "Backup of /srv/$TEAM failed"
    exit 1
fi
