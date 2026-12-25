#!/usr/bin/env bash
set -euo pipefail
name=$(hostname -s | tr '[:lower:]' '[:upper:]')
case "$name" in
  WEB01) dept=hr ;;
  WEB02) dept=finance ;;
  *) echo 'Expected hostname WEB01 or WEB02' >&2; exit 1 ;;
esac
sudo apt-get update
sudo apt-get install -y nginx
printf '<h1>WDLabs - %s</h1>\n' "$name" | sudo tee /var/www/html/index.html
sudo mkdir -p "/var/www/html/$dept" /var/www/html/admin
printf '<h1>%s Department</h1>\n' "$dept" | sudo tee "/var/www/html/$dept/index.html"
printf '<h1>Lab admin page</h1>\n' | sudo tee /var/www/html/admin/index.html
sudo systemctl enable --now nginx
curl --fail http://localhost/
