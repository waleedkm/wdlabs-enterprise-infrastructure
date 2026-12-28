#!/bin/sh
# Reference commands only. Review existing firewall policy before applying.
iptables -t nat -C POSTROUTING -s 192.168.200.0/24 -o eth0 -j MASQUERADE || iptables -t nat -A POSTROUTING -s 192.168.200.0/24 -o eth0 -j MASQUERADE
iptables -C FORWARD -i vmbr0 -o eth0 -j ACCEPT || iptables -A FORWARD -i vmbr0 -o eth0 -j ACCEPT
iptables -C FORWARD -i eth0 -o vmbr0 -m conntrack --ctstate RELATED,ESTABLISHED -j ACCEPT || iptables -A FORWARD -i eth0 -o vmbr0 -m conntrack --ctstate RELATED,ESTABLISHED -j ACCEPT
# These rules do not enforce default-deny forwarding.
