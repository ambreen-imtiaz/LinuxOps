#!/bin/bash

# LinuxOps - Network Diagnostics

set -u

echo "========== LINUXOPS NETWORK REPORT =========="
echo "Date: $(date)"

echo
echo "---------- HOSTNAME ----------"
hostname

echo
echo "---------- IP ADDRESSES ----------"
ip -br addr

echo
echo "---------- ROUTING TABLE ----------"
ip route

echo
echo "---------- DNS CONFIGURATION ----------"
resolvectl status

echo
echo "---------- NETWORK CONNECTIVITY ----------"
ping -c 3 -W 2 1.1.1.1 || echo "Internet connectivity test failed"

echo
echo "---------- DNS TEST ----------"
getent hosts google.com || echo "DNS resolution failed"

echo
echo "---------- LISTENING PORTS ----------"
sudo ss -tulnp

echo
echo "========== REPORT COMPLETE =========="
