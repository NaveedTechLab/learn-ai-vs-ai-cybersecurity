# lab/configs: your device configurations

Every configuration you build in the bootcamp is saved here as a file, reviewed by you and committed, so the whole bank can be rebuilt from scratch with `lab/up.sh`. A change made by a one-off command and not saved here doesn't count.

- `<router>/frr.conf`: each FRRouting router's saved configuration (`up.sh` loads it). Its Cisco IOS form goes in `ios/<router>.txt` at the fork's root.
- `hq-sw1/apply.sh` (and `hq-sw2/` from step 3): the switch's VLANs, trunks, spanning tree and bonds.
- `firewall/` (step 19): nftables rules with a business reason per rule.
- From step 4: RADIUS and 802.1X; from step 6: DHCP, DNS, NAT, time, SNMP, syslog, access lists and VPNs.

Never put a password, key or token in a config here: reference a file in `lab/secrets/` instead.
