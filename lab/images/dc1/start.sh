#!/bin/sh
# First start: provisions the valmora.lab domain with a made-up admin password (step 17 hardens it).
while ! ip link show eth1 >/dev/null 2>&1; do sleep 1; done
dhclient -nw eth1 || true
if [ ! -f /var/lib/samba/private/sam.ldb ]; then
  rm -f /etc/samba/smb.conf
  samba-tool domain provision --realm=VALMORA.LAB --domain=VALMORA --server-role=dc --dns-backend=SAMBA_INTERNAL \
    --adminpass='Synthetic-Lab-Only-2027!' --use-rfc2307
  cp /var/lib/samba/private/krb5.conf /etc/krb5.conf
fi
rsyslogd; samba --foreground --no-process-group
# If Samba stops, keep the container (and so its lab cable) alive for you to investigate: a restarted container loses its links.
echo "samba stopped; dc1 stays up so you can investigate"; exec sleep infinity
