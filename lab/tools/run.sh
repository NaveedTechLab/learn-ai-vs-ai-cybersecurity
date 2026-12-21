#!/usr/bin/env bash
# Start or stop one tool group. Usage: lab/tools/run.sh up|down <group>
# Called by lab/up.sh --with <group> and lab/down.sh. Groups:
#   netbox   NetBox, the network's source of truth (steps 2-8)          about 1 GB
#   batfish  Batfish, checks a config change before it is applied (7)   about 2 GB
#   ids      Suricata and Zeek watching HQ's router (14, 22)            about 0.5 GB
#   phish    GoPhish inside Kali, lab mail only (21)                    about 0.1 GB
#   bloodhound  BloodHound CE, reads the directory collector's JSON (17)   about 1 GB
#   ir       Velociraptor, evidence from lab machines (32)              about 0.3 GB
#   airt     garak, PyRIT and AgentDojo, aimed at your own Workers (24-27)  about 1 GB
set -euo pipefail
cd "$(dirname "$0")"
action="${1:-}"; group="${2:-}"
[ -d "$group" ] || { echo "Unknown tool group: '$group' (netbox, batfish, ids, phish, bloodhound, ir, airt)"; exit 1; }
mkdir -p ../secrets
if [ -x "$group/$action.sh" ]; then "$group/$action.sh"; exit; fi
case "$action" in
  up)   docker compose -f "$group/compose.yml" up -d ;;
  down) docker compose -f "$group/compose.yml" down --timeout 5 ;;
  *)    echo "Usage: lab/tools/run.sh up|down <group>"; exit 1 ;;
esac
