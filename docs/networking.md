# LinuxOps Network Administration

## Network Environment
- Interface: enp0s3
- IPv4: 10.0.2.15/24
- Network Mode: VirtualBox NAT
- Gateway: 10.0.2.2
- DNS Server: 10.0.2.3
- SSH: Port 22

## Diagnostic Automation
Script: scripts/networking/network_check.sh

Collects:
- Hostname and IP addresses
- Routing table
- DNS configuration
- Internet connectivity
- DNS resolution
- Listening TCP and UDP ports

## Validation
- DNS query successful using resolvectl.
- DNS lookup successful using nslookup.
- Google connectivity verified using ping.
- SSH listening on port 22.
