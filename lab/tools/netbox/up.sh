#!/usr/bin/env bash
# NetBox for steps 2-8. First run writes its passwords and API token to lab/secrets/netbox.env (never committed).
# Its web page and API are on http://127.0.0.1:8000 only (your computer, not your network).
set -euo pipefail
cd "$(dirname "$0")"
if [ ! -s ../../secrets/netbox.env ]; then
  umask 077
  gen() { LC_ALL=C tr -dc 'A-Za-z0-9' </dev/urandom | head -c "$1" || true; }   # || true: tr ends on SIGPIPE, which set -e and pipefail would treat as a failure
  db=$(gen 24)
  {
    echo "DB_HOST=netbox-db"; echo "DB_NAME=netbox"; echo "DB_USER=netbox"; echo "DB_PASSWORD=$db"
    echo "POSTGRES_DB=netbox"; echo "POSTGRES_USER=netbox"; echo "POSTGRES_PASSWORD=$db"
    echo "REDIS_HOST=netbox-cache"; echo "REDIS_CACHE_HOST=netbox-cache"; echo "REDIS_PASSWORD="; echo "REDIS_CACHE_PASSWORD="
    echo "SECRET_KEY=$(gen 60)"
    echo "SKIP_SUPERUSER=false"; echo "SUPERUSER_NAME=admin"; echo "SUPERUSER_EMAIL=admin@valmora.lab"
    # NetBox 4.7 makes v2 API tokens only: a 12-character key, a 40-character secret and a server-side pepper.
    key=$(gen 12); tok=$(gen 40)
    echo "API_TOKEN_PEPPER_1=$(gen 64)"
    echo "SUPERUSER_PASSWORD=$(gen 20)"; echo "SUPERUSER_API_KEY=$key"; echo "SUPERUSER_API_TOKEN=$tok"
    echo "# For your NetBox MCP server and curl: Authorization: Bearer <NETBOX_TOKEN>"
    echo "NETBOX_TOKEN=nbt_$key.$tok"
  } > ../../secrets/netbox.env
  echo "NetBox's admin password and API token were written to lab/secrets/netbox.env (git-ignored)."
fi
docker compose up -d
echo "NetBox is starting on http://127.0.0.1:8000 (the first start takes a few minutes while it builds its database)."
echo "API: curl -H \"Authorization: Bearer \$NETBOX_TOKEN\" http://127.0.0.1:8000/api/status/   (NETBOX_TOKEN is in lab/secrets/netbox.env)"
