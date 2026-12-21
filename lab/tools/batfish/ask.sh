#!/usr/bin/env bash
# Ask Batfish one question about a folder of Cisco IOS configs. Prints JSON. Read-only.
# Usage: lab/tools/batfish/ask.sh <folder under network/> <question> [json-parameters]
#   questions: init_issues, undefined_refs, unused_structures, unreachable_acl_lines, ospf_sessions,
#              reachability '{"src":"@enter(br1-rtr[eth2])","dst":"10.66.20.0/24","app":"ssh"}',
#              traceroute   '{"src":"br1-rtr","dst":"10.66.20.10","app":"https"}'
# Example: lab/tools/batfish/ask.sh generated/ios reachability '{"src":"...","dst":"..."}'
set -euo pipefail
[ $# -ge 2 ] || { sed -n 2,8p "$0"; exit 1; }
params=${3:-}; [ -n "$params" ] || params='{}'   # not "${3:-{}}": bash reads that as ${3:-{} plus a stray }
exec docker exec valmora-batfish python3 /ask/ask.py "/network/$1" "$2" "$params"
