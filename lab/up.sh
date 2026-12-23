#!/usr/bin/env bash
# Start Valmora HQ. Usage: lab/up.sh [--servers] [--soc] [--with <group>]...
#   (no flag)   the network: routers, switch, desktops, the edge and Kali
#   --servers   also dc1, files, web, mail and juice (from step 13)
#   --soc       also Wazuh on the SOC network (from step 14; needs about 4 GB more memory)
#   --with G    also a tool group, used only in the steps that need it (see lab/tools/run.sh):
#               netbox, batfish, ids, phish, bloodhound, ir, airt. netbox, batfish, bloodhound and airt don't need the lab running.
set -euo pipefail
cd "$(dirname "$0")"
CLAB_IMAGE="ghcr.io/srl-labs/clab:0.83.0"
ROOT="$(cd .. && pwd)"   # the fork's root: Kali's bind (../evidence-kali) lives outside lab/, so containerlab must see it too
clab() {  # containerlab runs from its own container image, so nothing is installed on your computer
  docker run --rm --privileged --network host --pid host \
    -v /var/run/docker.sock:/var/run/docker.sock -v /var/run/netns:/var/run/netns \
    -v "$ROOT":"$ROOT" -w "$PWD" "$CLAB_IMAGE" containerlab "$@"
}
SERVERS=0; SOC=0; LAB=1; WITH=()
while [ $# -gt 0 ]; do
  case "$1" in
    --servers) SERVERS=1 ;;
    --soc) SOC=1 ;;
    --with) shift; WITH+=("${1:-}") ;;
    *) echo "Unknown option: $1 (use --servers, --soc and --with <group>)"; exit 1 ;;
  esac
  shift
done
# Tools on their own (lab/up.sh --with netbox), or added to a running lab, don't restart the lab.
if [ "$SERVERS$SOC" = "00" ] && [ ${#WITH[@]} -gt 0 ]; then
  LAB=0
  for g in ${WITH[@]+"${WITH[@]}"}; do case "$g" in netbox|batfish|airt|bloodhound) ;; *) LAB=1 ;; esac; done
  # The lab is already up: just add the tools, without restarting it.
  docker ps --format '{{.Names}}' | grep -qx clab-valmora-hq-rtr && LAB=0
fi
if [ "$LAB" = 0 ]; then
  for g in ${WITH[@]+"${WITH[@]}"}; do tools/run.sh up "$g"; done
  exit 0
fi
# The SOC network is internal: Docker gives it no route out.
docker network inspect valmora-soc >/dev/null 2>&1 || \
  docker network create --internal --subnet 10.67.0.0/24 valmora-soc >/dev/null
mkdir -p ../evidence-kali secrets
FILTER="hq-rtr,hq-sw1,hq-admin,hq-staff1,radius,br1-rtr,br1-staff1,br2-rtr,br2-staff1,br3-rtr,br3-staff1,edge,kali"
[ "$SERVERS" = 1 ] && FILTER="$FILTER,dc1,files,web,mail,juice"
clab deploy -t valmora.clab.yml --reconfigure --node-filter "$FILTER"
# Each router reads its saved configuration (lab/configs/<router>/frr.conf, mounted as /etc/frr) when it starts,
# and vtysh "write file" saves back to the same file. The switch's saved configuration is applied here:
docker exec clab-valmora-hq-sw1 sh /etc/switch/apply.sh 2>/dev/null || true
if [ "$SERVERS" = 1 ]; then
  echo "Server hardware (MAC) addresses, for your DHCP reservations (step 13):"
  for s in dc1 files web mail juice; do
    printf '  %-6s %s\n' "$s" "$(docker exec "clab-valmora-$s" cat /sys/class/net/eth1/address 2>/dev/null || echo '?')"
  done
fi
if [ "$SOC" = 1 ]; then
  (cd soc && ./soc-up.sh)
fi
for g in ${WITH[@]+"${WITH[@]}"}; do tools/run.sh up "$g"; done
./status.sh
