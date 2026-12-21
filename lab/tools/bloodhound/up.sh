#!/usr/bin/env bash
# BloodHound CE for step 17, on http://127.0.0.1:8080 (your computer only). Its graph is kept in PostgreSQL (no Neo4j, to save memory).
# First run writes its passwords to lab/secrets/bloodhound.env (never committed). Sign in as admin with BHE_ADMIN_PASSWORD from that file.
set -euo pipefail
cd "$(dirname "$0")"
if [ ! -s ../../secrets/bloodhound.env ]; then
  umask 077
  gen() { LC_ALL=C tr -dc 'A-Za-z0-9' </dev/urandom | head -c 24 || true; }   # || true: tr ends on SIGPIPE, which set -e and pipefail would treat as a failure
  db=$(gen)
  { echo "POSTGRES_USER=bloodhound"; echo "POSTGRES_DB=bloodhound"; echo "POSTGRES_PASSWORD=$db"
    echo "bhe_database_connection=user=bloodhound password=$db dbname=bloodhound host=app-db"
    echo "bhe_graph_driver=pg"; echo "bhe_default_admin_principal_name=admin"; echo "bhe_default_admin_password=$(gen)Aa1!"
    echo "BHE_ADMIN_PASSWORD (same as above, for you): see bhe_default_admin_password" ; } > ../../secrets/bloodhound.env
  sed -i.bak '/^BHE_ADMIN_PASSWORD/d' ../../secrets/bloodhound.env && rm -f ../../secrets/bloodhound.env.bak
fi
docker compose up -d
echo "BloodHound CE is starting on http://127.0.0.1:8080. Load the collector's JSON from evidence-kali/ through its upload page or API."
