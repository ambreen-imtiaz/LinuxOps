# LinuxOps Systemd Automation

## Overview

LinuxOps uses systemd services and timers to automate
routine server administration tasks.

## 1. Automated Backup

Service: linuxops-backup.service

Timer: linuxops-backup.timer

Schedule: Daily

Purpose:
- Execute the backup script.
- Create compressed backup archives.
- Generate SHA-256 checksums.
- Store backups on dedicated LVM storage.

## 2. Automated Monitoring

Service: linuxops-monitor.service

Timer: linuxops-monitor.timer

Schedule: Every 15 minutes

Purpose:
- Collect CPU and memory information.
- Monitor filesystem utilization.
- Detect failed systemd services.
- Generate timestamped health reports.

## 3. Service Management

Check backup timer:

sudo systemctl status linuxops-backup.timer

Check monitoring timer:

sudo systemctl status linuxops-monitor.timer

Run backup manually:

sudo systemctl start linuxops-backup.service

Run monitoring manually:

sudo systemctl start linuxops-monitor.service

View scheduled jobs:

systemctl list-timers --all

## 4. Verification

Both services were manually executed and returned:

status=0/SUCCESS

Both timers were verified as active and waiting.

Backup archive integrity was verified using:

sha256sum -c *.sha256

All three available checksum files returned OK.
