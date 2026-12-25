# Troubleshooting

| Symptom | Investigation |
|---|---|
| 502 | Backend health, probe path/host, NSG, Nginx status, backend port |
| 403 | Firewall logs, rule ID, anomaly score, custom rule or backend authorization |
| 404 | Path mapping and actual backend content |
| Timeout | Frontend listener, public IP, network rules and routes |
| Unhealthy probe | Run curl localhost on VM; inspect service and gateway reachability |
| TLS error | Certificate hostname, expiry, trust chain and listener binding |
| Missing logs | Diagnostic settings, workspace, resource-specific mode, ingestion delay |

Linux commands: `systemctl status nginx`, `sudo nginx -t`, `curl -i http://localhost/`, `sudo journalctl -u nginx --no-pager -n 50`.
