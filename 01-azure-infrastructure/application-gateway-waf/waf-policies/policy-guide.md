# WAF policy

Enable request body inspection and a supported managed rule set. Begin in Detection mode, run the validation script, inspect firewall logs, then switch to Prevention and repeat. Normal requests should succeed; suspicious requests may be blocked with HTTP 403 depending on rule matches and anomaly scoring.

Custom rule: BlockAdmin, priority 10, Match rule, RequestUri Contains /admin, action Block. Test /admin/ in Prevention mode. The bootstrap creates an admin page so the baseline is HTTP 200 before blocking. This is a demonstration, not a substitute for application authentication.

Optional: create an IP match rule using your own test client IP; remove it after validation. Avoid broad Allow rules that bypass managed inspection. Tune exclusions narrowly based on evidence.
