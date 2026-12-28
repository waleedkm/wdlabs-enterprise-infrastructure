# KVM and LXC workloads
Ubuntu01 (VM 100): 2 vCPU, 2 GiB RAM, 20 GiB disk, VirtIO networking on vmbr0. Lab IP 192.168.200.10/24, gateway 192.168.200.1. Enable startup with `qm set 100 --onboot 1`.

Debian LXC: unprivileged container, 1 core, 512 MiB RAM, 8 GiB disk, IP 192.168.200.12/24. Download a Debian template using `pveam update` and the CT Templates interface. Create the container and install Nginx inside it:
```sh
apt update
apt install -y nginx
systemctl enable --now nginx
```
From Ubuntu run `curl http://192.168.200.12`. The observed result was the default Welcome to nginx HTML page, demonstrating guest-to-guest HTTP connectivity.

Container ID was initially 102 and later inventory showed 101; use `pct list` to identify the current ID before operations.
