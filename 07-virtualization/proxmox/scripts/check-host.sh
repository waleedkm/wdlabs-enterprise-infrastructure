#!/bin/sh
# Read-only checks; run as root on the Proxmox host.
export PATH=/usr/sbin:/usr/bin:/sbin:/bin:$PATH
pveversion -v
ip -br addr
ip route
ls -l /dev/kvm
sysctl net.ipv4.ip_forward
iptables -t nat -L POSTROUTING -n -v
systemctl status networking --no-pager
systemctl is-enabled netfilter-persistent
ifquery --check vmbr0
pvesm status
qm list
pct list
