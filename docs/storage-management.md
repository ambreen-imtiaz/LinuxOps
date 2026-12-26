# LinuxOps Storage Management

## Dedicated Storage
- Virtual Disk: 10 GB
- Device: /dev/sdb
- Partition: /dev/sdb1

## LVM Architecture
- Physical Volume: /dev/sdb1
- Volume Group: linuxops-vg
- Logical Volume: data-lv
- Initial LV Size: 8 GB
- Expanded LV Size: 9 GB
- Filesystem: ext4
- Mount Point: /mnt/linuxops-data

## Operations Performed
1. Partitioned dedicated virtual disk.
2. Initialized LVM Physical Volume.
3. Created Volume Group and Logical Volume.
4. Created ext4 filesystem.
5. Configured persistent mounting through fstab.
6. Extended LV online by 1 GB using lvextend -r.
7. Verified filesystem expansion.

## Validation
- LVM configuration verified using pvs, vgs and lvs.
- Mount verified using findmnt.
- Filesystem capacity verified using df -hT.
