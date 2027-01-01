# CSC 4726 Final Project: Mini Office Server
- Name: Abdus Samad Khan
- Section: C
- Registration number: 2312184, N = 184

## setup.sh
makes 2 groups, 4 users and 3 folders. Each team can open only its own folder, and only root can open the backup folder.

Run: `sudo ./setup.sh 184`

## backup.sh
It saves a compressed copy of a team's folder in /srv/backups, with the date in the name. If the team name is wrong, it shows an error and makes no backup.

Run: `sudo ./backup.sh sales184`

## Cron lines

`30 2 * * * /home/samad/csc4726-final-2312184/backup.sh sales184`

`30 2 * * * /home/samad/csc4726-final-2312184/backup.sh hr184`

both teams, 2:30 am, every night.


## On a real office server
Backup copy in another place
Alert if a backup fails
Delete old backups
