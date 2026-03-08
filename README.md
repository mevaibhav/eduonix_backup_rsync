# Local Backup System using rsync

## Features
- Incremental backups using rsync
- Automatic compression with tar.gz
- Retention policy for old backups
- Automated scheduling using cron
- Restore script included

## Usage

Run backup manually:
./backup.sh

Restore backup:
./restore.sh backup.tar.gz /restore/location

## Cron Example

0 2 * * * /home/user/backup-system/backup.sh >> /home/user/backup.log 2>&1
