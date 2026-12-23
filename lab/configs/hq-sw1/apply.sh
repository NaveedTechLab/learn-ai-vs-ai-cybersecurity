#!/bin/sh
# hq-sw1: your switch configuration (step 3). Starts as one plain bridge with every port in it.
# In step 3 Claude rewrites this file from your plan: VLAN filtering, access ports, the trunk to hq-rtr,
# and, with hq-sw2, spanning tree and a bond. The IOS form goes in ios/switching.txt.
ip link add br0 type bridge 2>/dev/null || true
for p in $(ls /sys/class/net | grep '^eth[0-9]'); do [ "$p" = eth0 ] && continue; ip link set "$p" master br0; ip link set "$p" up; done
ip link set br0 up
