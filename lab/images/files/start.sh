#!/bin/sh
# Waits for the lab cable, asks your DHCP server (step 6) for an address, then starts Samba.
while ! ip link show eth1 >/dev/null 2>&1; do sleep 1; done
dhclient -nw eth1 || true
mkdir -p /srv/shared && echo "Synthetic file: branch targets (made up)." > /srv/shared/README.txt
# A default admin password, the first finding of step 13. Never do this outside a practice lab.
useradd -M admin 2>/dev/null; (echo admin; echo admin) | smbpasswd -s -a admin
rsyslogd; smbd --foreground --no-process-group
