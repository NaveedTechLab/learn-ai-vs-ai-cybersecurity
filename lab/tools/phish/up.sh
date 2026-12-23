#!/usr/bin/env bash
# GoPhish (step 21) runs INSIDE Kali, so it can reach only what Kali can: the lab. Admin API on Kali's own 127.0.0.1:3333.
# Its API key is written to lab/secrets/gophish-api-key (never committed). Claude calls the API with:
#   docker exec clab-valmora-kali curl -sk -H "Authorization: $(cat lab/secrets/gophish-api-key)" https://127.0.0.1:3333/api/campaigns/
set -euo pipefail
cd "$(dirname "$0")"
K=clab-valmora-kali
docker ps --format '{{.Names}}' | grep -qx $K || { echo "Start the lab first (lab/up.sh --servers): GoPhish runs inside Kali."; exit 1; }
# Kali's gophish package: the real binary is /usr/lib/gophish/gophish (/usr/bin/gophish is only a "deprecated" notice
# that tries systemd), its config is /etc/gophish/config.json and its database /var/lib/gophish/gophish.db.
dir=/usr/lib/gophish; db=/var/lib/gophish/gophish.db
docker exec $K pgrep -x gophish >/dev/null || \
  docker exec -d -w "$dir" $K sh -c './gophish --config /etc/gophish/config.json > /work/gophish.log 2>&1'
for _ in $(seq 1 60); do docker exec $K sh -c "curl -sk -o /dev/null https://127.0.0.1:3333/login" && break; sleep 1; done
umask 077
docker exec $K python3 -c "import sqlite3,sys; print(sqlite3.connect(sys.argv[1]).execute('select api_key from users limit 1').fetchone()[0])" "$db" > ../../secrets/gophish-api-key
echo "GoPhish is running inside Kali. API key: lab/secrets/gophish-api-key (git-ignored)."
