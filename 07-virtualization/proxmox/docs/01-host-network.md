# Host deployment and networking
A paid Marketplace image was unavailable under the lab subscription, so Debian was used and Proxmox installed manually. Use the official Debian-to-Proxmox installation procedure for the installed release: https://pve.proxmox.com/wiki/Install_Proxmox_VE_on_Debian_13_Trixie . Choose an Azure VM size supporting nested virtualization and compatible security settings. Confirm `/dev/kvm`, `pveversion -v`, and `pvesm status`.

The Azure NIC remains DHCP-managed by systemd-networkd. Do not bridge it directly into guest networking or restart remote networking blindly. The internal bridge has no physical ports. See `../configs/interfaces.example` for the final reference configuration. Back up and reconcile existing interfaces before applying; do not append a duplicate bridge.

Enable forwarding with `net.ipv4.ip_forward=1` in `/etc/sysctl.d/99-proxmox-nat.conf` and `sysctl --system`. Reference NAT commands are in `../configs/nat-reference.sh`. Install `iptables-persistent`, save rules using `netfilter-persistent save`, and enable the service. Review existing firewall rules first.

Verify bridge configuration using `ifquery --check vmbr0`, then check the Azure NIC with `networkctl status eth0`. Enable networking initialization and validate after a controlled reboot with Azure recovery access available.
