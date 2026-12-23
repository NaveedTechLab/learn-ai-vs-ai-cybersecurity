#!/usr/bin/env bash
# What is running in the lab, and how much memory it uses. Read-only.
set -uo pipefail
running=$(docker ps --filter "label=containerlab=valmora" --format '{{.Names}}' | sort)
soc=$(docker ps --filter "network=valmora-soc" --format '{{.Names}}' | grep -v '^clab-' | sort)
tools=$(docker ps --format '{{.Names}}' | grep -E '^valmora-(netbox|batfish|bloodhound|suricata|zeek|velociraptor|airt)' | sort)
if [ -z "$running$soc$tools" ]; then echo "Valmora HQ: nothing running."; exit 0; fi
echo "Valmora HQ devices:"; for n in $running; do echo "  $n"; done
[ -n "$soc" ] && { echo "SOC:"; for n in $soc; do echo "  $n"; done; }
[ -n "$tools" ] && { echo "Tools:"; for n in $tools; do echo "  $n"; done; }
echo
echo "Memory:"
docker stats --no-stream --format '  {{.Name}}\t{{.MemUsage}}' $running $soc $tools 2>/dev/null
# The seal: nothing in the lab should publish a port to your computer.
pub=$(docker ps --filter "label=containerlab=valmora" --format '{{.Names}} {{.Ports}}' | awk 'NF>1')
if [ -n "$pub" ]; then echo; echo "WARNING: a lab device publishes a port to your computer:"; echo "$pub"; echo "Run lab/down.sh and open an issue."; fi
