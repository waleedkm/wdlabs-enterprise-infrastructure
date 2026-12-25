# Azure Application Gateway & WAF v2

A WDLabs infrastructure lab demonstrating Layer 7 load balancing, application routing, web application protection and monitoring.

**Status:** Lab design and deployment instructions; execution results pending.

## Architecture

```mermaid
flowchart TD
 U[Internet clients] --> P[Public IP]
 P --> G[Application Gateway WAF v2]
 W[WAF policy] -.-> G
 G --> A[WEB01 - Nginx]
 G --> B[WEB02 - Nginx]
 G --> L[Log Analytics]
```

The gateway uses a dedicated subnet; backend VMs have private IPs only. See [architecture](architecture/network.md).

## Skills demonstrated

- Azure VNet, subnets and NSGs
- Application Gateway WAF v2, listeners, backend pools and probes
- Path-based routing and backend failover
- Managed WAF rules, detection/prevention and custom rules
- TLS termination and HTTP-to-HTTPS redirection
- Diagnostic logs and KQL troubleshooting

## Deployment

1. Follow the [portal deployment guide](deployment/portal-guide.md).
2. Install Nginx using [backend bootstrap](scripts/bootstrap-nginx.sh) on each VM.
3. Configure [WAF policy](waf-policies/policy-guide.md).
4. Run [validation tests](scripts/test-gateway.ps1) against your own gateway.
5. Explore [KQL queries](kql-queries/gateway.kql).
6. Record results in [validation checklist](deployment/validation.md) and add sanitized screenshots.
7. Review [troubleshooting](troubleshooting.md) and remove resources when finished.

## Cost and security

WAF v2 incurs fixed and capacity charges while running. VMs, outbound connectivity, disks, public IP and logs may incur separate charges. Verify regional pricing and delete the dedicated lab resource group after use. Never commit credentials, certificates, private keys or unsanitized logs.

## References

- [Application Gateway documentation](https://learn.microsoft.com/azure/application-gateway/)
- [WAF documentation](https://learn.microsoft.com/azure/web-application-firewall/ag/ag-overview)
- [Azure pricing calculator](https://azure.microsoft.com/pricing/calculator/)
