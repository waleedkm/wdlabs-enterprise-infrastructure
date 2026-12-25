# Network design

| Resource | Proposed configuration |
|---|---|
| Resource group | RG-WDLABS-WAF |
| Region | Central India |
| VNet | VNET-WAF-LAB, 10.50.0.0/16 |
| Gateway subnet | SNET-APPGW, 10.50.1.0/24 |
| Backend subnet | SNET-BACKEND, 10.50.2.0/24 |
| Gateway | AGW-WDLABS-01, WAF_v2 |
| Public IP | PIP-APPGW-01, Standard static |
| Backend VMs | WEB01, WEB02; Ubuntu 24.04; B1s if available |
| WAF policy | WAF-WDLABS-01 |
| Workspace | LAW-WDLABS-WAF |

Use actual NIC private IPs assigned by Azure. Do not assume specific addresses. Allow TCP 80 from the gateway subnet to backend VMs; deny unnecessary inbound access. Provide explicit outbound connectivity for package installation and VM agent operation (for example NAT Gateway, which costs extra). Do not deploy other resource types in the gateway subnet. Verify no overlap before peering with existing networks.
