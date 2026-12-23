#!/bin/sh
# Your own rules (detections/suricata/*.rules) are added to the ET Open set, then Suricata watches
# HQ's LAN trunk (eth1) and its internet edge (eth5), writing eve.json to lab/ids-logs/suricata/.
set -e
cat /var/lib/suricata/rules/suricata.rules /rules/local/*.rules 2>/dev/null > /tmp/all.rules || true
exec suricata -S /tmp/all.rules -i eth1 -i eth5 -l /logs --set outputs.1.eve-log.enabled=yes
