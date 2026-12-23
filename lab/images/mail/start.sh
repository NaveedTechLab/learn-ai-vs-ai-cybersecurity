#!/bin/sh
while ! ip link show eth1 >/dev/null 2>&1; do sleep 1; done
dhclient -nw eth1 || true
postconf -e 'mydomain = valmora.lab' 'myhostname = mail.valmora.lab' 'relayhost =' 'default_transport = error:lab mail stays in the lab'
for u in sana farah itadmin $(seq -f 'staff%02g' 1 40); do useradd -m "$u" 2>/dev/null; echo "$u:Synthetic-$u-2027" | chpasswd; done
rsyslogd; service dovecot start; postfix start-fg
