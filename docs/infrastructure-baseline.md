# LinuxOps Infrastructure Baseline

## 1. Operating System
- OS: Ubuntu Server 24.04.5 LTS
- Kernel: 6.8.0-163-generic
- Architecture: x86_64
- Hypervisor: Oracle VirtualBox

## 2. Compute Resources
- CPU: Intel Core i5-3340M
- Allocated CPUs: 2
- RAM: 3 GB
- Swap: 2 GB

## 3. Storage
- Virtual Disk: /dev/sda (25 GB)
- Boot Partition: /dev/sda2 (2 GB)
- LVM Physical Volume: /dev/sda3 (23 GB)
- Volume Group: ubuntu-vg
- Logical Volume: ubuntu-lv (11.5 GB)
- Root Filesystem: ext4
- Free LVM Capacity: 11.5 GB

## 4. Networking
- Network Interface: enp0s3
- IPv4 Address: 10.0.2.15/24
- Network Mode: VirtualBox NAT
- Default Gateway: 10.0.2.2
- DNS Resolver: 10.0.2.3
- SSH Port: 22
- Host Forwarded Port: 2222

## 5. Services
- Running Services: 19
- Failed Services: 0
- SSH: Active
- Cron: Active
- Rsyslog: Active

## 6. Project Objective
Build a practical Linux infrastructure environment
covering monitoring, storage, backup and recovery,
networking, access management and automation.
