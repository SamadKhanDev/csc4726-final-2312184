#!/bin/bash
# setup.sh - create the office groups, users and folders
# Run as: sudo ./setup.sh N

# 1. Stop if no N was given
if [ -z "$1" ]; then
    echo "Usage: sudo ./setup.sh N"
    exit 1
fi

N=$1

# 2. One group per team
groupadd "sales$N"
groupadd "hr$N"

# 3. Users: -m makes the home folder, -aG adds them to the team's group
for name in ali sara; do
    useradd -m -s /bin/bash "$name$N"
    usermod -aG "sales$N" "$name$N"
done

for name in omar zara; do
    useradd -m -s /bin/bash "$name$N"
    usermod -aG "hr$N" "$name$N"
done

# 4. Team folders: 2 = new files take the folder's group,
#    770 = owner and group have full access, others have none
for team in "sales$N" "hr$N"; do
    mkdir -p "/srv/$team"
    chown "root:$team" "/srv/$team"
    chmod 2770 "/srv/$team"
done

# 5. Backup folder: root only
mkdir -p /srv/backups
chown root:root /srv/backups
chmod 700 /srv/backups

echo "Setup finished for N=$N"
