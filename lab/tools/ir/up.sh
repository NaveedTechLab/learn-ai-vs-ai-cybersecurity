#!/usr/bin/env bash
# Velociraptor for step 32. The server shares hq-admin's network (the IT team's desk) and is reached
# only from inside the lab. Clients are copied onto lab machines with: lab/tools/ir/enrol.sh dc1 files web
# Claude queries it with:
#   docker exec valmora-velociraptor velociraptor --api_config /data/api.config.yaml query "SELECT * FROM clients()"
set -euo pipefail
cd "$(dirname "$0")"
A=clab-valmora-hq-admin
docker ps --format '{{.Names}}' | grep -qx $A || { echo "Start the lab first (lab/up.sh --servers)."; exit 1; }
ip=${IR_SERVER_IP:-$(docker exec $A sh -c "ip -4 -o addr show scope global | awk '{print \$4}' | cut -d/ -f1 | head -1")}
[ -n "$ip" ] || { echo "hq-admin has no address yet. Give it one (milestone 1), or set IR_SERVER_IP."; exit 1; }
S="$(cd ../../secrets && pwd)/velociraptor"; mkdir -p "$S"; chmod 700 "$S"
IMG=valmora/velociraptor:2027.03
if [ ! -s "$S/server.config.yaml" ]; then
  docker run --rm --network none -v "$S":/data $IMG sh -c "
    velociraptor config generate --merge '{\"Client\":{\"server_urls\":[\"https://$ip:8000/\"]},\"Datastore\":{\"location\":\"/data/datastore\",\"filestore_directory\":\"/data/datastore\"}}' > /data/server.config.yaml &&
    velociraptor --config /data/server.config.yaml config client > /data/client.config.yaml &&
    velociraptor --config /data/server.config.yaml config api_client --name claude --role administrator,api /data/api.config.yaml"
  echo "Velociraptor's keys and configs were written to lab/secrets/velociraptor/ (git-ignored)."
fi
docker rm -f valmora-velociraptor >/dev/null 2>&1 || true
docker run -d --name valmora-velociraptor --network "container:$A" -v "$S":/data $IMG >/dev/null
docker cp valmora-velociraptor:/usr/local/bin/velociraptor "$S/velociraptor"
echo "Velociraptor is running on hq-admin ($ip:8000). Next: lab/tools/ir/enrol.sh <machines>"
