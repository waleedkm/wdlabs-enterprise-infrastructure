# Proxmox VE on Microsoft Azure

Hands-on enterprise virtualization lab using Proxmox VE 9 on an Azure-hosted Debian server with nested KVM virtualization.

## Objectives
- Deploy and administer Proxmox on Azure.
- Build persistent isolated guest networking with NAT.
- Provision KVM VMs and LXC containers.
- Practice backup, restoration, snapshots, templates, cloning and least-privilege access.
- Deploy a Windows 11 guest with UEFI, TPM 2.0 and VirtIO.

## Architecture
```mermaid
flowchart TD
 A[Azure VNet 172.16.0.0/24] --> B[PVE01 eth0 172.16.0.4]
 B --> C[Linux NAT and IPv4 forwarding]
 C --> D[vmbr0 192.168.200.1/24]
 D --> E[Ubuntu KVM VM]
 D --> F[Debian LXC / Nginx]
 D --> G[Windows 11 KVM VM]
```

## Environment
| Component | Configuration |
|---|---|
| Host | pve01, Debian 13 / Proxmox VE 9 |
| Azure host resources | 4 vCPU / 16 GB RAM lab target |
| Storage | local directory, QCOW2 VM disks |
| Azure NIC | eth0, DHCP via Netplan/systemd-networkd |
| Guest network | vmbr0, 192.168.200.0/24 |
| Gateway | 192.168.200.1 |

## Lab results
| Exercise | Result |
|---|---|
| Installation and nested KVM | Verified |
| NAT and reboot persistence | Verified |
| Ubuntu KVM deployment | Verified |
| Debian LXC and Nginx | HTTP response verified from Ubuntu |
| Backup and restore | Reported complete |
| Snapshot and rollback | Reported complete |
| Templates and cloning | Reported complete |
| Local RBAC | Reported complete |
| Windows 11 deployment | Lab reported complete; final guest validation not captured |
| Active Directory | Skipped (domain controller deleted) |
| DHCP, VLAN, PBS, HA | Not verified / outside completed scope |

## Documentation
- [Host deployment and networking](docs/01-host-network.md)
- [Virtual machines and containers](docs/02-workloads.md)
- [Recovery and cloning](docs/03-recovery.md)
- [RBAC](docs/04-rbac.md)
- [Windows 11](docs/05-windows11.md)
- [Troubleshooting and evidence](docs/06-troubleshooting.md)

## Repository contents
`configs/` contains reference network settings; `scripts/` contains a read-only host validation script. `screenshots/` is reserved for sanitized evidence.

## Security and cost considerations
This is a single-node learning environment, not a production-supported architecture claim. Restrict Azure NSG management access to trusted source IPs; do not expose Proxmox management publicly. Guest NAT is not a substitute for firewall policy. Local backups do not protect against host disk loss. Deallocate unused Azure compute and review remaining disk/public IP charges. No credentials or public IPs are included.
