# Validation checklist

Record actual outcomes and evidence; do not mark complete until tested.

- [ ] Both backend health probes healthy
- [ ] Repeated requests reach both servers
- [ ] WEB01 failure routes traffic to WEB02
- [ ] WEB01 restored to healthy
- [ ] HR and Finance paths reach correct backends
- [ ] Detection mode records suspicious requests
- [ ] Prevention mode blocks qualifying requests
- [ ] Custom admin rule returns 403
- [ ] HTTPS certificate and redirect verified (optional)
- [ ] Access and firewall logs visible in Log Analytics
- [ ] Lab resources removed
