# Role-based access control
Use the Proxmox VE authentication realm (pve). AD integration was skipped because the domain controller was deleted.

| Group | User | ACL path | Role |
|---|---|---|---|
| IT-Admins | itadmin@pve | / | Administrator |
| IT-Support | itsupport@pve | /vms/100 | PVEVMUser |
| Auditors | auditor@pve | / | PVEAuditor |

Create users and groups under Datacenter > Permissions. Assign group ACLs with propagation. Set unique passwords privately. Verify using `pveum user list`, `pveum group list`, `pveum acl list` and `pveum role list`. Test each login separately: support should operate its assigned VM, auditor should be read-only. Retain root@pam for recovery. Exercise reported complete; individual ACL test outputs were not captured.
