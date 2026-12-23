#!/usr/bin/env bash
# Start Wazuh 5 on the SOC network. First run: writes its certificates and passwords into lab/secrets/wazuh/
# (never committed), generated inside a throwaway container with no network, so nothing is installed on your computer.
# The dashboard admin password: grep '^WAZUH_INDEXER_ADMIN_PASSWORD=' lab/secrets/wazuh/credentials/indexer.env
set -euo pipefail
cd "$(dirname "$0")"
S="$(cd .. && pwd)/secrets/wazuh"
if [ ! -s "$S/credentials/manager.env" ]; then
  umask 077; mkdir -p "$S/certs" "$S/credentials"
  # Certificates: a lab-only root CA and one certificate per component, with the names Wazuh's own tool gives them.
  docker run --rm --network none --user 0 --entrypoint bash -v "$S/certs":/out -w /out wazuh/wazuh-indexer:5.0.0 -c '
    set -e
    openssl req -x509 -new -nodes -newkey rsa:2048 -sha256 -days 3650 -keyout root-ca.key -out root-ca.pem \
      -subj "/OU=Wazuh/O=Wazuh/L=California" -addext basicConstraints=critical,CA:TRUE -addext keyUsage=critical,keyCertSign,cRLSign 2>/dev/null
    mk() {  # name subject extendedKeyUsage [subjectAltName]
      openssl req -new -nodes -newkey rsa:2048 -keyout "$1-key.pem" -out "$1.csr" -subj "$2" 2>/dev/null
      { echo "basicConstraints=critical,CA:FALSE"; echo "keyUsage=critical,digitalSignature,keyEncipherment"
        echo "extendedKeyUsage=$3"; [ -n "${4:-}" ] && echo "subjectAltName=$4"; } > "$1.ext"
      openssl x509 -req -sha256 -days 3650 -in "$1.csr" -CA root-ca.pem -CAkey root-ca.key -CAcreateserial \
        -out "$1.pem" -extfile "$1.ext" 2>/dev/null
      rm -f "$1.csr" "$1.ext"
    }
    mk admin            "/CN=admin/OU=Wazuh/O=Wazuh/L=California/C=US"         clientAuth
    mk indexer          "/CN=wazuh.indexer/OU=Wazuh/O=Wazuh/L=California/C=US" serverAuth,clientAuth DNS:wazuh.indexer
    mk manager-remoted  "/C=US/L=California/O=Wazuh/OU=Wazuh/CN=wazuh.manager" serverAuth "DNS:wazuh.manager,DNS:localhost,IP:127.0.0.1,IP:10.67.0.10"
    mk manager-apid     "/C=US/L=California/O=Wazuh/OU=Wazuh/CN=wazuh.manager" serverAuth "DNS:wazuh.manager,DNS:localhost,IP:127.0.0.1,IP:10.67.0.10"
    mk dashboard        "/C=US/L=California/O=Wazuh/OU=Wazuh/CN=wazuh.dashboard" serverAuth DNS:wazuh.dashboard
    rm -f root-ca.srl
    # The ownership Wazuh 5 insists on (as its certificates-conf.sh sets it): group 101, the wazuh group in all three images.
    chown 0:101 *.pem root-ca.key; chmod 640 *.pem; chmod 600 root-ca.key admin.pem admin-key.pem; chown 0:0 admin.pem admin-key.pem'
  # Passwords: 32 characters from the set Wazuh 5 accepts, with every class it requires.
  gen() { local p=""; until [[ "$p" =~ [a-z] && "$p" =~ [A-Z] && "$p" =~ [0-9] && "$p" =~ [.,_+:@%^=~-] ]]; do
            p=$(LC_ALL=C tr -dc 'A-Za-z0-9.,_+:@%^=~-' </dev/urandom | head -c 32 || true); done; printf '%s' "$p"; }
  A=$(gen); K=$(gen); M=$(gen); API=$(gen); W=$(gen)
  printf 'WAZUH_INDEXER_ADMIN_PASSWORD=%s\nWAZUH_INDEXER_KIBANASERVER_PASSWORD=%s\nWAZUH_INDEXER_MANAGER_PASSWORD=%s\n' "$A" "$K" "$M" > "$S/credentials/indexer.env"
  printf 'WAZUH_INDEXER_MANAGER_PASSWORD=%s\nWAZUH_MANAGER_API_PASSWORD=%s\nWAZUH_MANAGER_WUI_PASSWORD=%s\n' "$M" "$API" "$W" > "$S/credentials/manager.env"
  printf 'WAZUH_INDEXER_KIBANASERVER_PASSWORD=%s\nWAZUH_MANAGER_WUI_PASSWORD=%s\n' "$K" "$W" > "$S/credentials/dashboard.env"
  chmod 600 "$S"/credentials/*.env
  echo "Wazuh's certificates and passwords were written to lab/secrets/wazuh/ (git-ignored)."
fi
mkdir -p ../ids-logs
docker compose up -d --wait --wait-timeout 600
# Lab machines reach the manager through hq-rtr; give the manager its route back to the lab (10.66.0.0/16 and the edge).
if docker ps --format '{{.Names}}' | grep -qx clab-valmora-hq-rtr; then
  rtr=$(docker inspect -f '{{(index .NetworkSettings.Networks "valmora-soc").IPAddress}}' clab-valmora-hq-rtr)
  pid=$(docker inspect -f '{{.State.Pid}}' valmora-wazuh-manager)
  docker run --rm --privileged --pid host --network none valmora/desktop:2027.03 sh -c \
    "nsenter -t $pid -n ip route replace 10.66.0.0/16 via $rtr; nsenter -t $pid -n ip route replace 203.0.113.0/24 via $rtr"
fi
echo "Wazuh is up on the SOC network (manager 10.67.0.10); detection is live after about 5 minutes."
