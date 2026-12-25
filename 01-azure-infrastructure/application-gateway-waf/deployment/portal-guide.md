# Portal deployment

1. Create the dedicated resource group, VNet and two subnets from the network design.
2. Create two Ubuntu VMs without public IPs in SNET-BACKEND. Configure outbound connectivity and backend NSG as documented. Use Run Command to execute bootstrap-nginx.sh on each VM; the script uses the hostname to select department content.
3. Create a WAF policy in Detection mode with supported managed rules enabled.
4. Create Application Gateway WAF_v2, one fixed instance for this non-HA lab, dedicated gateway subnet, Standard static public IP, and associate the WAF policy.
5. Add BP-WEBSERVERS containing both VM NICs/private IPs. Add HTTP-80 backend settings, port 80, affinity disabled. Add LISTENER-HTTP on public port 80 and RULE-HTTP priority 100 targeting BP-WEBSERVERS.
6. Verify both backends are healthy and test repeated requests. Add PROBE-WEB (HTTP, host localhost, path /, interval 30s, timeout 10s, threshold 3) and associate it with HTTP-80.
7. Stop Nginx on WEB01, wait for probe failure, verify WEB02 continues serving, then restore Nginx.
8. Create BP-HR (WEB01) and BP-FINANCE (WEB02). Edit the rule for path routing: /hr/* to BP-HR, /finance/* to BP-FINANCE, default to BP-WEBSERVERS. Test trailing-slash URLs.
9. Follow the WAF guide and run tests in Detection and Prevention modes.
10. Optional HTTPS: create DNS A record app.wdlabs.digital pointing to the gateway IP (only if you control the domain). Upload a trusted PFX certificate matching the hostname to an HTTPS listener on 443. Create an HTTPS routing rule preserving the path mappings; change the HTTP rule to redirect to HTTPS. Never commit the PFX. Backend HTTP is lab-only; practice backend TLS separately.
11. Create Log Analytics workspace and enable access/firewall diagnostic logs in resource-specific mode. Run KQL after ingestion.
12. Save sanitized evidence and delete the dedicated lab resource group after verifying it contains no unrelated resources.
