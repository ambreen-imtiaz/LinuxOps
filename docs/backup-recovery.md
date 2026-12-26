# LinuxOps Backup and Recovery

## Backup Architecture

- Source: ~/LinuxOps
- Destination: /mnt/linuxops-data/backups
- Storage: 9 GB LVM Logical Volume
- Filesystem: ext4
- Format: Compressed TAR archive
- Integrity: SHA256 checksum

## Backup Process

1. Create backup directory.
2. Archive project files.
3. Generate SHA256 checksum.
4. Store archive on dedicated LVM storage.

## Recovery Process

1. Verify archive checksum.
2. Extract archive into a separate directory.
3. Verify recovered project files.

## Validation

- Backup script executed successfully.
- SHA256 verification passed.
- Project archive extracted successfully.
- Monitoring and backup scripts recovered.

## Recovery Test Location

~/LinuxOps-restore-test/
