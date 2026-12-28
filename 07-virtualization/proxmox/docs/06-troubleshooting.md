# Troubleshooting and observed evidence
| Issue | Resolution |
|---|---|
| Marketplace purchase eligibility failure | Used standard Debian instead of paid image |
| pvesm command not found | Added /usr/sbin to root PATH |
| ifupdown2 lock | Temporarily created bridge manually; later no active matching process or lock was visible |
| Duplicate vmbr0 stanza | Backed up interfaces and removed duplicate |
| Bridge forwarding delay mismatch (15 vs 0) | Set runtime forwarding delay to zero and retained persistent configuration |
| Networking service inactive | Controlled reboot verified successful initialization |
| UEFI package issue | Later package inventory confirmed firmware and swtpm installed |

## Observed post-reboot evidence (abridged)
```text
eth0   UP  172.16.0.4/24
vmbr0  UP  192.168.200.1/24
net.ipv4.ip_forward = 1
12 864 MASQUERADE ... eth0 192.168.200.0/24 0.0.0.0/0
networking.service: active (exited)
ExecStart: status=0/SUCCESS
100 Ubuntu01 running
```
Nginx returned its default welcome HTML when queried from Ubuntu. Later Windows readiness inventory showed `/dev/kvm`, OVMF and TPM 2.0, 12 GiB available host memory and approximately 91 GiB available storage. These are historical observations, not current live metrics.
