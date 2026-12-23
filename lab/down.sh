#!/usr/bin/env bash
# The emergency stop: tears the whole lab down in seconds. Safe to run at any time, as often as you like.
set -uo pipefail
cd "$(dirname "$0")"
start=$(date +%s)
# Tell Sentinel's lab bridge to stop taking actions first (from step 14), if it is running.
docker rm -f valmora-bridge >/dev/null 2>&1 || true
ids=$(docker ps -aq --filter "label=containerlab=valmora")
[ -n "$ids" ] && docker rm -f $ids >/dev/null 2>&1
(cd soc && docker compose down --timeout 5 >/dev/null 2>&1) || true
for g in ids phish bloodhound ir airt batfish netbox; do tools/run.sh down "$g" >/dev/null 2>&1 || true; done
echo "Lab stopped in $(( $(date +%s) - start )) seconds."
./status.sh
