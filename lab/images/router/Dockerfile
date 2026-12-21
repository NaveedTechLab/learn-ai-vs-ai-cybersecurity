# Valmora's routers: FRRouting plus what a branch router does besides routing (all installed now, because the running lab is sealed):
# SSH management, nftables (access lists, NAT), WireGuard and strongSwan (VPNs), dnsmasq (DHCP relay and DNS), chrony (NTP),
# rsyslog (logs to Wazuh) and tshark/tcpdump (captures).
FROM quay.io/frrouting/frr:10.7.1
RUN apk add --no-cache openssh-server nftables wireguard-tools strongswan dnsmasq chrony rsyslog tshark tcpdump \
 && ssh-keygen -A
