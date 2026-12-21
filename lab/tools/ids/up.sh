#!/usr/bin/env bash
# Suricata and Zeek in hq-rtr's network (steps 14, 22). If the SOC is running (lab/up.sh --soc), also enrols a
# Wazuh agent, hq-ids, that ships Suricata's alerts to Wazuh, and switches on Wazuh 5's Suricata integration.
set -euo pipefail
cd "$(dirname "$0")"
docker ps --format '{{.Names}}' | grep -qx clab-valmora-hq-rtr || { echo "Start the lab first (lab/up.sh): the sensors live on hq-rtr."; exit 1; }
mkdir -p ../../ids-logs/suricata ../../ids-logs/zeek-edge ../../ids-logs/zeek-lan ../../../detections/suricata
# The sensors share hq-rtr's network: after the lab is redeployed they must be recreated, or they watch a dead namespace.
docker compose up -d --force-recreate suricata zeek-edge zeek-lan
echo "Suricata and Zeek are watching hq-rtr. Alerts: lab/ids-logs/suricata/eve.json; Zeek logs: lab/ids-logs/zeek-*/"
docker ps --format '{{.Names}}' | grep -qx valmora-wazuh-manager || exit 0
S=../../secrets/wazuh
# A one-off enrolment token from the manager's API (inside the SOC network; nothing is published).
API=$(grep '^WAZUH_MANAGER_API_PASSWORD=' $S/credentials/manager.env | cut -d= -f2-)
R=$(docker exec -e P="$API" valmora-wazuh-manager sh -c '
  T=$(curl -sk -u "wazuh:$P" -X POST "https://localhost:55000/security/user/authenticate?raw=true")
  curl -sk -X POST https://localhost:55000/agents/enrollment-tokens -H "Authorization: Bearer $T" \
    -H "Content-Type: application/json" -d "{\"address\": \"10.67.0.10\", \"embed_ca\": true}"')
TOK=$(printf '%s' "$R" | sed -n 's/.*"token": *"\([^"]*\)".*/\1/p')
[ -n "$TOK" ] || { echo "Wazuh refused an enrolment token: $(printf '%s' "$R" | head -c 200)"; exit 1; }
( umask 077; printf 'WAZUH_ENROLLMENT_TOKEN=%s\n' "$TOK" > $S/agent.env )
docker compose --profile soc up -d --force-recreate wazuh-agent
until docker exec valmora-ids-agent test -f /var/ossec/etc/ossec.conf 2>/dev/null; do sleep 2; done; sleep 10
docker exec valmora-ids-agent sh -c 'grep -q /var/log/suricata/eve.json /var/ossec/etc/ossec.conf || sed -i "0,/<\/ossec_config>/s##  <localfile>\n    <log_format>json</log_format>\n    <location>/var/log/suricata/eve.json</location>\n  </localfile>\n</ossec_config>#" /var/ossec/etc/ossec.conf; /var/ossec/bin/wazuh-control restart >/dev/null 2>&1'
# Wazuh 5 ships its Suricata integration switched off (Dashboard > Ruleset management > suricata > Enable).
P=$(grep '^WAZUH_INDEXER_ADMIN_PASSWORD=' $S/credentials/indexer.env | cut -d= -f2-)
ID=8427fc5e-0c6f-502d-816e-65d3995eb760
IX() { docker exec -i -e P="$P" valmora-wazuh-indexer "$@"; }
doc=""; for _ in $(seq 1 60); do
  doc=$(IX sh -c "curl -sk -u \"admin:\$P\" https://localhost:9200/wazuh-threatintel-integrations-a/_doc/$ID")
  case "$doc" in *'"found":true'*) break ;; esac; sleep 5; done
# JSON is edited with the manager's own Python, so your computer needs nothing installed.
printf '%s' "$doc" | docker exec -i valmora-wazuh-manager /var/wazuh-manager/framework/python/bin/python3 -c \
  'import json,sys; d=json.load(sys.stdin)["_source"]["document"]; d["enabled"]=True; print(json.dumps({"resource": d}))' \
  | IX sh -c "curl -sk -u \"admin:\$P\" -X PUT -H 'Content-Type: application/json' https://localhost:9200/_plugins/_content_manager/integrations/$ID --data-binary @-" >/dev/null
echo "Wazuh agent hq-ids ships Suricata's alerts; Wazuh's Suricata integration is on (allow about 5 minutes)."
