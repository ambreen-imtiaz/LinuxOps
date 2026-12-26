#!/bin/bash

# LinuxOps - Storage Inventory and Monitoring

set -u

THRESHOLD=85

echo "======================================"
echo "       LINUXOPS STORAGE REPORT"
echo "======================================"

echo
echo "---------- BLOCK DEVICES ----------"
lsblk -o NAME,SIZE,TYPE,FSTYPE,MOUNTPOINTS

echo
echo "---------- LVM PHYSICAL VOLUMES ----------"
sudo pvs

echo
echo "---------- LVM VOLUME GROUPS ----------"
sudo vgs

echo
echo "---------- LVM LOGICAL VOLUMES ----------"
sudo lvs

echo
echo "---------- FILESYSTEM USAGE ----------"
df -hT

echo
echo "---------- STORAGE ALERTS ----------"

df -P | awk -v threshold="$THRESHOLD" '
NR > 1 {
    usage = $5
    gsub("%", "", usage)

    if (usage >= threshold)
        print "WARNING: " $6 " is at " usage "% capacity"
    else
        print "OK: " $6 " is at " usage "% capacity"
}'
