#!/usr/bin/env bash
# Pull and build the lab's images, once, on a good connection (a few gigabytes).
# Usage: lab/build-images.sh            the lab, Kali and Wazuh (needed from Step 00)
#        lab/build-images.sh --tools    also every tool group (do this before your first class if you can)
# This is the only time the lab's images download anything; the running lab is sealed.
set -euo pipefail
cd "$(dirname "$0")"
docker pull ghcr.io/srl-labs/clab:0.83.0
docker pull bkimminich/juice-shop:v19.0.0
for img in router switch radius desktop kali web files dc1 mail; do
  echo "Building valmora/$img ..."
  docker build -q -t "valmora/$img:2027.03" "images/$img"
done
docker pull -q wazuh/wazuh-indexer:5.0.0; docker pull -q wazuh/wazuh-manager:5.0.0; docker pull -q wazuh/wazuh-dashboard:5.0.0
if [ "${1:-}" = "--tools" ]; then
  docker build -q -t valmora/suricata:2027.03 images/suricata
  # Velociraptor's version is pinned in its Dockerfile (tested: v0.77.5); set VELOCIRAPTOR_VERSION=vX.Y.Z to try another.
  docker build -q ${VELOCIRAPTOR_VERSION:+--build-arg VELOCIRAPTOR_VERSION="$VELOCIRAPTOR_VERSION"} -t valmora/velociraptor:2027.03 images/velociraptor
  docker build -q -t valmora/airt:2027.03 images/airt
  docker pull zricethezav/gitleaks:v8.30.1; docker pull aquasec/trivy:0.77.0; docker pull ghcr.io/google/osv-scanner:latest
  # The tool groups' own images, pulled by name: their compose files need secrets that exist only after a first start.
  for img in netboxcommunity/netbox:v4.7.7 postgres:17-alpine valkey/valkey:8.1-alpine batfish/allinone:latest \
             zeek/zeek:8.0.12 wazuh/wazuh-agent:5.0.0 postgres:18 specterops/bloodhound:latest; do docker pull -q "$img"; done
fi
echo "Done. Next: lab/up.sh"
