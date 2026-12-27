# Linux System Administration Cheatsheet

## Users & Permissions
- `sudo useradd -m -s /bin/bash developer`
- `sudo usermod -aG backend,frontend developer`
- `sudo chage -M 30 -W 7 developer`
- `chmod 750 team_report.txt` / `sudo chown developer:backend team_report.txt`

## Services & Packages (RHEL / DNF)
- `rpm -qa | grep <pkg>` / `rpm -qi <pkg>` / `rpm -ql <pkg>`
- `sudo systemctl start|stop|restart|enable|mask|unmask nginx`

## Networking & Firewall
- `ip addr show` / `nmcli device status` / `nmcli connection show`
- `sudo ss -tulnp` / `dig google.com` / `nslookup google.com`
- `sudo firewall-cmd --add-port=8080/tcp --permanent && sudo firewall-cmd --reload`

## Logs & Archiving
- `sudo journalctl -n 10` / `sudo journalctl -p err`
- `tar -czvf archive.tar.gz folder/` / `tar -xzvf archive.tar.gz -C dest/`
