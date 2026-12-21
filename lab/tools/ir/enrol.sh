#!/usr/bin/env bash
# Copy the Velociraptor client onto lab machines and start it. Usage: lab/tools/ir/enrol.sh dc1 files web hq-staff1
set -euo pipefail
cd "$(dirname "$0")"
S=../../secrets/velociraptor
[ -s "$S/client.config.yaml" ] || { echo "Run lab/up.sh --with ir first."; exit 1; }
for m in "$@"; do
  c=clab-valmora-$m
  docker exec "$c" mkdir -p /opt/velociraptor
  docker cp "$S/velociraptor" "$c:/opt/velociraptor/velociraptor"
  docker cp "$S/client.config.yaml" "$c:/opt/velociraptor/client.config.yaml"
  docker exec -d "$c" /opt/velociraptor/velociraptor --config /opt/velociraptor/client.config.yaml client
  echo "  enrolled $m"
done
