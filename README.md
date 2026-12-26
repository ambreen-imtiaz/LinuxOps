# LinuxOps — Linux Infrastructure & Automation

## Overview

LinuxOps is a hands-on Linux infrastructure project built to practice real-world server administration, storage management, monitoring, backup and recovery, networking, access control, and automation.

The project runs on Ubuntu Server 24.04 LTS inside Oracle VirtualBox and uses Bash scripts and systemd timers to automate recurring administrative tasks.

## Infrastructure Architecture

| Component | Configuration |
|---|---|
| Host OS | Ubuntu Desktop |
| Hypervisor | Oracle VirtualBox 7.2 |
| Server OS | Ubuntu Server 24.04.5 LTS |
| CPU | 2 virtual CPUs |
| RAM | 3 GB |
| System Disk | 25 GB |
| Dedicated Storage Disk | 10 GB |
| Filesystem | ext4 |
| Storage Management | LVM |
| Remote Administration | OpenSSH |
| Automation | Bash & systemd |

### Architecture Overview

```text
Ubuntu Desktop Host
        |
   VirtualBox
        |
   LinuxOps VM
   Ubuntu Server 24.04
        |
   +----+-------------------+
   |                        |
System Disk             Storage Disk
   |                        |
Ubuntu LVM              LVM
                            |
                       linuxops-vg
                            |
                         data-lv
                            |
                     /mnt/linuxops-data
                            |
                     Backup Archives
```

## Project Modules

### 1. System Monitoring

- Collects CPU, memory and disk utilization.
- Reports filesystem capacity and disk usage alerts.
- Checks failed systemd services.
- Generates timestamped health reports.
- Runs automatically through a systemd timer every 15 minutes.

Script: `scripts/monitoring/system_health.sh`

### 2. Storage and LVM Management

- Configured a dedicated virtual storage disk.
- Created an LVM Physical Volume and Volume Group.
- Created and extended a Logical Volume.
- Formatted storage with ext4.
- Configured persistent mounting through `/etc/fstab`.
- Validated mount configuration and storage availability.

Mount point: `/mnt/linuxops-data`

### 3. Backup and Recovery

- Automates compressed backups using `tar`.
- Stores backup archives on dedicated LVM storage.
- Generates SHA-256 checksums for integrity verification.
- Tested archive extraction and file recovery.
- Configured scheduled backups using systemd timers.

Script: `scripts/backup/backup.sh`

### 4. User and Access Management

- Created a dedicated Linux group and administrative user.
- Configured group ownership and directory permissions.
- Applied setgid permissions for shared storage.
- Tested access using a separate Linux user account.

### 5. Network Diagnostics

- Inspects network interfaces and IP addresses.
- Displays routing and DNS configuration.
- Tests internet connectivity and DNS resolution.
- Checks listening ports and network services.

Script: `scripts/networking/network_check.sh`

### 6. Linux Automation

- Bash scripting for administrative tasks.
- systemd oneshot services.
- systemd timers for recurring jobs.
- Automated monitoring and backup execution.

## Repository Structure

```text
LinuxOps/
├── docs/
│   ├── backup-recovery.md
│   ├── infrastructure-baseline.md
│   ├── networking.md
│   └── storage-management.md
├── scripts/
│   ├── backup/
│   │   └── backup.sh
│   ├── monitoring/
│   │   └── system_health.sh
│   ├── networking/
│   │   └── network_check.sh
│   └── storage/
├── tests/
├── logs/
├── backups/
├── .gitignore
└── README.md
```

## Verification and Testing

The project includes practical validation of:

- Bash script syntax.
- LVM physical volumes, volume groups and logical volumes.
- Filesystem mounting and `/etc/fstab` configuration.
- Backup archive creation.
- SHA-256 checksum verification.
- Backup extraction and recovery.
- Linux user and group permissions.
- Network connectivity and DNS resolution.
- systemd service and timer configuration.

## Technologies Used

`Ubuntu Server` `Linux` `Bash` `LVM` `ext4` `systemd` `OpenSSH` `tar` `SHA-256` `VirtualBox` `Git` `GitHub`

## Project Goals

The objective is to develop practical Linux system administration and infrastructure automation skills through hands-on implementation, troubleshooting, validation and documentation.

## Author

**Ambreen Imtiaz**

GitHub: [ambreen-imtiaz](https://github.com/ambreen-imtiaz)

Project Repository: [LinuxOps](https://github.com/ambreen-imtiaz/LinuxOps)
