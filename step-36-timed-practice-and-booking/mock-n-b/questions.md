# PCCD-F Paper N, Mock B: questions

100 questions, 120 minutes, no AI, no notes and no internet. One right answer each. This paper mirrors the domains and weights of CCNA 200-301 v2.0; it is Panaversity's own practice, not the vendor's exam, and no question comes from a real exam. Sit it with the [practice-questions skill](../../docs/practice-questions.md) as a timed sitting, or on paper with your letters written in `work/`. Don't open `answers.md` until you've finished.

> 🤖 Claude-written for the bootcamp, December 2026. The keys haven't been checked by an expert yet: if one looks wrong after your sitting, check the source it names and raise an issue.

**1.** A point-to-point link between two routers should waste no addresses. Which IPv4 prefix is designed for exactly this?

- A. /30
- B. /29
- C. /32
- D. /31

*Choose one.*

**2.** Which address is the network address of 10.66.75.200/20?

- A. 10.66.75.0
- B. 10.66.64.0
- C. 10.66.72.0
- D. 10.66.48.0

*Choose one.*

**3.** How many usable host addresses does a /23 give?

- A. 510
- B. 512
- C. 254
- D. 1022

*Choose one.*

**4.** A designer needs subnets of 100, 50 and 20 hosts from 10.66.8.0/24. Using VLSM from the largest first, which prefix does the 50-host subnet get?

- A. /25
- B. /27
- C. /24
- D. /26

*Choose one.*

**5.** Which IPv6 prefix is the global unicast range used on the internet today?

- A. fc00::/7
- B. fe80::/10
- C. 2000::/3
- D. ff00::/8

*Choose one.*

**6.** What replaces ARP in IPv6?

- A. Neighbor Discovery (ICMPv6)
- B. DHCPv6 relay messages sent to every host
- C. Reverse ARP
- D. Broadcast ping

*Choose one.*

**7.** A host gets its IPv6 prefix from the router's advertisement and builds its own address. What is this called?

- A. Stateful DHCPv6 with the router as the server
- B. APIPA
- C. SLAAC (stateless address autoconfiguration)
- D. NAT64

*Choose one.*

**8.** Which port and transport does DNS normally use for ordinary queries?

- A. UDP 53
- B. TCP 25
- C. UDP 67
- D. TCP 443

*Choose one.*

**9.** A packet capture shows a TCP segment with the window size set to 0. What is the receiver saying?

- A. The connection is closed and must be opened again.
- B. Resend everything.
- C. Use UDP instead.
- D. Stop sending for now; my buffer is full.

*Choose one.*

**10.** Which device works at layer 1 only?

- A. A switch
- B. A router
- C. A firewall
- D. A hub

*Choose one.*

**11.** What is the difference between a collapsed core and a three-tier campus design?

- A. Collapsed core merges the core and distribution layers into one.
- B. Collapsed core has no access layer.
- C. Three-tier puts all routing in the access switches instead of the core.
- D. Collapsed core is only for wireless.

*Choose one.*

**12.** A cloud provider hosts Valmora's web servers. Which statement describes IaaS?

- A. The provider runs the hardware; Valmora runs the OS and apps.
- B. The provider runs everything, including the app and its user accounts.
- C. Valmora owns and racks the servers.
- D. Only storage is provided.

*Choose one.*

**13.** Which statement is true of containers compared with virtual machines?

- A. Containers each run a full guest operating system.
- B. Containers each need a separate physical server, since they share no kernel.
- C. They share the host's kernel, so they start fast and use less memory.
- D. Containers can't have their own network interfaces.

*Choose one.*

**14.** Which 5 GHz feature lets an access point use wider channels for more throughput, at the cost of fewer non-overlapping channels?

- A. Lower transmit power on every radio, so cells overlap less
- B. Hidden SSID
- C. Channel bonding (40, 80 or 160 MHz)
- D. WPA3

*Choose one.*

**15.** A user far from the AP sees a low RSSI value of -85 dBm. What does that mean?

- A. A very strong signal.
- B. The AP is overloaded with clients and is refusing new ones.
- C. A weak signal, likely to give slow speeds and drops.
- D. The channel is perfect.

*Choose one.*

**16.** Which interface error counter points to a bad cable or electrical noise?

- A. CRC errors
- B. Output drops
- C. Giants on a jumbo-frame link
- D. Broadcasts

*Choose one.*

**17.** A capture shows the source 00:1b:44:11:3a:b7. What kind of address is it, and what do its first three bytes tell you?

- A. A 32-bit address assigned by DHCP.
- B. A 128-bit address with a prefix.
- C. A 48-bit layer 2 address whose first half names the maker.
- D. A name looked up by DNS.

*Choose one.*

**18.** On a Linux host, which command shows the IP addresses of its interfaces?

- A. nslookup
- B. ip addr
- C. ping -a
- D. route print

*Choose one.*

**19.** Which statement best describes a firewall compared with a router's ACL?

- A. A firewall only works at layer 2.
- B. An ACL tracks every connection's state; a firewall only reads single packets.
- C. A firewall can't filter by port.
- D. A stateful firewall tracks connections and allows replies automatically.

*Choose one.*

**20.** Which type of address is 224.0.0.5?

- A. IPv4 multicast (used by OSPF)
- B. A private unicast address
- C. A broadcast address for the first subnet of the block
- D. A loopback address

*Choose one.*

**21.** Two hosts on the same VLAN have the same IP address. What symptom appears?

- A. Both hosts work perfectly.
- B. The switch disables both ports.
- C. Intermittent drops as ARP caches flip between them.
- D. DNS stops working for the whole network until one host is removed.

*Choose one.*

**22.** Which statement describes TCP's sliding window?

- A. Several segments can be in flight before an acknowledgement.
- B. It sends one segment and waits for its acknowledgement every single time.
- C. It changes the port number each round.
- D. It encrypts each segment.

*Choose one.*

**23.** Which statement describes a loopback interface on a router?

- A. A physical port looped back to itself with a short cable.
- B. An interface that drops all traffic.
- C. A virtual interface that is up while the router runs.
- D. The console port.

*Choose one.*

**24.** What does a 'single-mode fibre' cable suit best?

- A. Long distances, kilometres, with a laser source.
- B. Short patch cables inside a single rack, under five metres.
- C. Power over Ethernet.
- D. Connecting a phone to a PC.

*Choose one.*

**25.** What does TTL in an IPv4 header prevent?

- A. Endless loops: each router lowers it by one, dropping it at zero.
- B. Packets being read by others along the path, by expiring them early.
- C. Duplicate IP addresses.
- D. Large frames.

*Choose one.*

**26.** Which command creates VLAN 30 named TELLERS on a Cisco switch?

- A. interface vlan 30, then description TELLERS
- B. vlan 30, then name TELLERS
- C. switchport access vlan TELLERS
- D. vlan database add 30

*Choose one.*

**27.** Which Cisco command lists each VLAN with the access ports assigned to it?

- A. show interfaces trunk
- B. show mac address-table count
- C. show ip route
- D. show vlan brief

*Choose one.*

**28.** Which device lets hosts in different VLANs talk using one router port with sub-interfaces?

- A. A hub
- B. A layer 2 switch alone
- C. Router on a stick
- D. A wireless controller

*Choose one.*

**29.** A layer 3 switch routes between VLANs. What interface gives each VLAN its gateway?

- A. A trunk port
- B. An access port in VLAN 1 for every VLAN on the switch
- C. An SVI (interface vlan N) with an IP address
- D. The console port

*Choose one.*

**30.** Rapid PVST+ port states include discarding, learning and forwarding. Which state does a port in a loop-free path finally reach?

- A. Discarding
- B. Learning
- C. Blocking
- D. Forwarding

*Choose one.*

**31.** Why does spanning tree exist?

- A. To stop layer 2 loops that would cause broadcast storms.
- B. To route between VLANs.
- C. To encrypt trunk traffic between switches in the same building.
- D. To assign IP addresses.

*Choose one.*

**32.** Valmora wants HQ's core switch to be root for every VLAN. What is the cleanest way?

- A. Give it the lowest MAC address by replacing its chassis or line card.
- B. Set its bridge priority lower (for example 4096) for all VLANs.
- C. Turn off STP on other switches.
- D. Connect it with more cables.

*Choose one.*

**33.** An EtherChannel won't form. One side is set to trunk, the other to access. What is the fix?

- A. Use more member ports.
- B. Turn on BPDU Guard.
- C. Change the hostname on one side so LACP sees two different switches.
- D. Make the member ports match in mode, VLANs, speed and duplex.

*Choose one.*

**34.** Which Cisco proprietary protocol negotiates EtherChannels, as LACP does?

- A. DTP
- B. PAgP
- C. VTP
- D. STP

*Choose one.*

**35.** CDP is useful, but on an internet-facing port what should you do with it?

- A. Turn it off, because it tells strangers the device model and software.
- B. Turn it on, so the ISP's equipment can see your model and fix problems faster.
- C. Change it to send every second.
- D. Use it to route traffic.

*Choose one.*

**36.** Which statement describes an autonomous access point?

- A. It needs a CAPWAP tunnel to a controller to get its settings.
- B. It can serve only one SSID.
- C. It is configured on its own, with no controller.
- D. It works only in monitor mode.

*Choose one.*

**37.** Which WLC interface type connects the controller to a client VLAN?

- A. A dynamic interface
- B. The service port
- C. The redundancy port
- D. The virtual interface

*Choose one.*

**38.** A WLAN for guests should never reach internal servers. Besides its own VLAN, what is needed?

- A. A stronger guest passphrase that is changed every day at reception.
- B. A rule letting the guest VLAN reach only the internet.
- C. A hidden SSID.
- D. A higher channel number.

*Choose one.*

**39.** Which statement describes port security's 'sticky' option?

- A. It keeps the port up even after a violation, logging the new device.
- B. It sticks the port to VLAN 1.
- C. It stops CDP on the port.
- D. It learns the device's MAC and saves it as a secure address.

*Choose one.*

**40.** A user plugs a small home switch under their desk and creates a loop. Which two features together limit the damage?

- A. DHCP snooping and NAT
- B. LLDP and CDP
- C. VTP and DTP
- D. BPDU Guard with PortFast

*Choose one.*

**41.** Which 802.1X EAP method needs a certificate only on the server, and a username and password from the user?

- A. EAP-TLS
- B. LEAP
- C. WEP
- D. PEAP

*Choose one.*

**42.** Valmora's branch Wi-Fi uses WPA2-Personal. How do staff devices join it?

- A. Each user signs in with their own account through a RADIUS server.
- B. It uses RC4 like WEP.
- C. It needs no passphrase.
- D. Everyone uses one shared passphrase, with AES encryption.

*Choose one.*

**43.** A trunk port shows VLANs 10 and 20 allowed, but VLAN 20 traffic doesn't pass. 'show interfaces trunk' lists VLAN 20 as not in spanning tree forwarding state. What is likely?

- A. VLAN 20 doesn't exist on the other switch, so the frames are dropped there.
- B. Spanning tree is blocking VLAN 20 on that trunk.
- C. The trunk is in access mode.
- D. The cable is broken.

*Choose one.*

**44.** Which switch feature copies traffic from one port to another for a capture tool?

- A. PortFast
- B. Port security
- C. Storm control
- D. SPAN

*Choose one.*

**45.** A wireless client roams between two APs on the same WLC. What keeps its session working?

- A. The client gets a new IP address from each AP it joins.
- B. Each AP has its own SSID.
- C. The client must reconnect by hand.
- D. The controller keeps its state and IP as it moves.

*Choose one.*

**46.** Guests at Valmora's lobby join the open Wi-Fi and see a terms page before anything loads. What is that page?

- A. A WPA3 feature that encrypts each guest's traffic with its own key before access is given.
- B. A controller that hides the SSID.
- C. A web page the guest must pass, such as accepting terms, before getting internet access.
- D. A switch that drops all guest traffic.

*Choose one.*

**47.** What does VTP transparent mode do?

- A. Copies the VLAN list from the VTP server and applies it.
- B. Deletes VLANs it doesn't know.
- C. Stops all trunks.
- D. Passes VTP messages on but keeps its own VLAN list.

*Choose one.*

**48.** Which statement describes 'switchport nonegotiate'?

- A. It turns off spanning tree.
- B. It blocks every VLAN.
- C. It stops the port sending DTP frames.
- D. It makes the port a routed port with an IP address.

*Choose one.*

**49.** An AP in 'monitor' mode at Valmora's HQ is used for what?

- A. Serving guests on a captive portal.
- B. Scanning for rogue APs and interference, serving no clients.
- C. Bridging two buildings.
- D. Switching branch traffic locally when the WAN is down

*Choose one.*

**50.** Two access switches connect to two distribution switches. Which design keeps all uplinks forwarding without STP blocking any?

- A. Routed (layer 3) uplinks or multi-chassis EtherChannel
- B. Making every uplink an access port in VLAN 1 so nothing loops
- C. Turning off STP
- D. Adding a hub between them

*Choose one.*

**51.** Which route does a router choose for 10.66.33.9 if it has 10.66.32.0/21 via OSPF and 10.66.33.0/24 via RIP?

- A. The OSPF /21, because OSPF has lower distance
- B. The RIP /24, because it is the longer match
- C. Both, sharing load
- D. Neither; it uses the default

*Choose one.*

**52.** What does the 'via' address in a routing table entry show?

- A. The next hop's IP address
- B. The destination host
- C. The router's own interface
- D. The DNS server

*Choose one.*

**53.** A router learns 10.66.40.0/24 from OSPF (110) and eBGP (20). Which is installed?

- A. The OSPF route
- B. Both
- C. The one learned first
- D. The eBGP route

*Choose one.*

**54.** Which OSPF state means two routers have fully synchronised their databases?

- A. 2-Way
- B. Init
- C. Full
- D. ExStart

*Choose one.*

**55.** On a broadcast segment with four OSPF routers, two show 2-WAY with each other. Is that a fault?

- A. Yes; every router on a segment must be Full with every other router.
- B. Yes; it means an MTU mismatch.
- C. No; it means OSPF is turned off.
- D. No; DROthers stay at 2-Way with each other, by design.

*Choose one.*

**56.** Which OSPF cost does a 1 Gbps link get with the default reference bandwidth of 100 Mbps?

- A. 10
- B. 100
- C. 0
- D. 1

*Choose one.*

**57.** Why should you raise the OSPF reference bandwidth on a network with 10 Gbps links?

- A. To make OSPF converge slower.
- B. To stop OSPF using 1 Gbps links when 10 Gbps paths exist.
- C. To turn off equal-cost paths.
- D. So faster links cost less than slower ones.

*Choose one.*

**58.** What is the IPv6 equivalent of a default route?

- A. ::/0
- B. fe80::/10
- C. ::1/128
- D. ff02::1

*Choose one.*

**59.** A static route points to a next hop that isn't reachable. What happens to the route?

- A. It is installed anyway, and traffic to it is dropped.
- B. It isn't installed in the routing table.
- C. It becomes the default route.
- D. It turns into an OSPF route.

*Choose one.*

**60.** A packet arrives at a router for a network learned by OSPF. Which plane does the forwarding?

- A. Control plane
- B. Management plane
- C. Policy plane
- D. Data plane

*Choose one.*

**61.** In HSRP, which router becomes active by default?

- A. The one with the lowest priority
- B. The one with the lowest IP
- C. Highest priority, then highest IP
- D. The one with the most interfaces

*Choose one.*

**62.** What does pre-emption do in an FHRP?

- A. It lets a higher-priority router take back the role.
- B. Shares the load across both routers in turn.
- C. Encrypts hellos.
- D. Stops failover.

*Choose one.*

**63.** Valmora's branch-2 has two uplinks: fibre and 4G. Which design uses 4G only when fibre fails?

- A. Equal-cost static routes on both
- B. OSPF over both links with equal cost, so 4G shares traffic
- C. A floating static over 4G with a higher distance
- D. A default route only over 4G

*Choose one.*

**64.** Which command on an FRR router shows OSPF neighbours and their states?

- A. show ip route ospf
- B. show ip ospf nei
- C. show running-config
- D. show interfaces

*Choose one.*

**65.** A routing table shows 'C 10.66.1.0/24 is directly connected, eth1' and 'L 10.66.1.1/32'. What is the L entry?

- A. A route learned from a neighbour on that link
- B. The router's own address on that interface
- C. A loop
- D. A loopback interface

*Choose one.*

**66.** Which statement describes a summary route?

- A. A route that lists every host.
- B. A route that only works for IPv6.
- C. A route used only when the more specific routes have failed.
- D. One route covering several smaller networks.

*Choose one.*

**67.** OSPF hello and dead timers default to what on broadcast links?

- A. 30 and 120 seconds
- B. 10 and 40 seconds
- C. 1 and 3 seconds
- D. 5 and 15 seconds

*Choose one.*

**68.** What problem does a 'null 0' summary route on the summarising router prevent?

- A. DHCP failures.
- B. Loops for parts of the summary that don't exist.
- C. Duplex mismatches.
- D. Spanning tree loops between the summarising router's switches.

*Choose one.*

**69.** Which IPv6 address does an IPv6 router use as next hop in its routing table for neighbours it learned dynamically?

- A. Their global unicast addresses only
- B. Their MAC addresses
- C. Their link-local addresses
- D. Their IPv4 addresses

*Choose one.*

**70.** Valmora's HQ router has 10.66.0.0/16 to a null interface and specific /24s to branches. A packet for 10.66.200.5 has no /24. Where does it go?

- A. It goes to the default route.
- B. It is dropped by the null route.
- C. It is flooded out to all branches.
- D. It goes to the first branch.

*Choose one.*

**71.** Which NAT entry type lets many inside users share a small pool of public addresses, one address per active user?

- A. PAT
- B. Static NAT
- C. Port forwarding
- D. Dynamic NAT

*Choose one.*

**72.** A packet capture outside the edge shows source address 203.0.113.2 port 40123 for a user at 10.66.20.15. What is translating it?

- A. DHCP on the branch router
- B. PAT on the edge router
- C. DNS on the server
- D. VRRP on HQ

*Choose one.*

**73.** A DHCP server hands out addresses, but clients don't get a gateway. Which DHCP option is missing?

- A. Option 3 (router)
- B. Option 6 (DNS)
- C. Option 51 (lease time)
- D. Option 43 (vendor)

*Choose one.*

**74.** A laptop's DHCP address came with an eight-hour lease. What does the lease set?

- A. The client's MAC address, as the server records it.
- B. How long a client may use an address before renewing.
- C. The server's port number.
- D. The DNS name of the client.

*Choose one.*

**75.** A user types www.valmora.lab and gets the wrong server. Which tool checks what DNS answers?

- A. ping only
- B. arp -a
- C. dig
- D. netstat

*Choose one.*

**76.** Which SNMP message does a device send by itself when something happens, without being polled?

- A. Get
- B. Trap
- C. Set
- D. Walk

*Choose one.*

**77.** TFTP and FTP both move files. Which is true of TFTP?

- A. It uses UDP, with no login: simple but unsafe.
- B. It uses TCP with a username and password, like FTP.
- C. It encrypts files.
- D. It is the same as SFTP.

*Choose one.*

**78.** Which ACL line permits HTTPS from any source to the server 10.66.40.10?

- A. permit tcp any host 10.66.40.10 eq 443
- B. permit udp any host 10.66.40.10 eq 443
- C. permit tcp host 10.66.40.10 any eq 443
- D. permit ip any any eq 443

*Choose one.*

**79.** An extended ACL is best placed where?

- A. Close to the destination
- B. Near the source of the traffic
- C. Only on the internet edge
- D. On a switch's management VLAN

*Choose one.*

**80.** An ACL has a permit line for 10.66.0.0/16 and, below it, a deny line for 10.66.5.0/24. How is a packet from 10.66.5.9 handled, and by what rule?

- A. The most specific line always wins.
- B. Deny lines are checked first, then permit lines.
- C. Top to bottom; the first match decides.
- D. The last match decides.

*Choose one.*

**81.** Which statement describes a remote-access VPN?

- A. Two sites' routers build a permanent tunnel.
- B. One user's device tunnels to the company network.
- C. A VLAN stretched over the internet.
- D. A wireless guest network.

*Choose one.*

**82.** Which part of IPsec provides encryption of the packet payload?

- A. ESP
- B. AH
- C. IKE phase 1 alone
- D. GRE

*Choose one.*

**83.** Which control is a physical security control?

- A. An ACL
- B. MFA on VPN
- C. A badge reader on the server room door
- D. Security awareness training for the staff

*Choose one.*

**84.** A phishing email sent only to Valmora's CFO, using her name and a real project, is called what?

- A. Smishing
- B. Pharming
- C. Tailgating
- D. Whaling

*Choose one.*

**85.** Which statement best describes multifactor authentication?

- A. Two passwords.
- B. One password typed twice.
- C. Proof of two different kinds: know, have or are.
- D. A password and a security question asked one after the other.

*Choose one.*

**86.** Which syslog severity level is 'warning'?

- A. 4
- B. 1
- C. 6
- D. 7

*Choose one.*

**87.** Which feature limits how often a single source can try to log in to a router over SSH?

- A. PortFast on the management port
- B. Login block-for after failed attempts
- C. VTP pruning
- D. Proxy ARP

*Choose one.*

**88.** Which QoS tool drops or remarks traffic above a set rate?

- A. Shaping
- B. Classification
- C. Queuing
- D. Policing

*Choose one.*

**89.** Valmora's wireless guests must not reach the core switches' management addresses. What is the best control?

- A. A long switch hostname
- B. An admin-only management VLAN, enforced by ACLs
- C. A hidden SSID
- D. Telnet moved to a high port number so scanners miss it

*Choose one.*

**90.** Which statement about a 'zero trust' approach is true?

- A. Every request is checked, even from inside the network.
- B. Inside traffic is trusted by default.
- C. Only the firewall checks access.
- D. No passwords are used at all; devices are trusted by certificate alone.

*Choose one.*

**91.** An agent reads 'show ip ospf neighbor' from all routers and reports one neighbour missing. What should it do next, if it follows good practice?

- A. Show evidence, propose a fix, and wait for approval.
- B. Restart OSPF on every router at once.
- C. Change the area of the missing router.
- D. Delete the neighbour's configuration.

*Choose one.*

**92.** Which statement describes the southbound interface of an SDN controller?

- A. How apps and scripts talk to the controller to ask for changes.
- B. How users log in.
- C. How the controller talks to devices, such as NETCONF.
- D. How logs reach a SIEM.

*Choose one.*

**93.** A script receives JSON: {"hostname": "br1-rtr", "interfaces": ["eth1", "eth2"]}. What is "interfaces"?

- A. An object with two keys
- B. An array
- C. A number
- D. A boolean

*Choose one.*

**94.** Why should an AI agent's network changes be checked by a tool like Batfish before they are applied?

- A. It makes the configs shorter.
- B. It applies them faster.
- C. It checks the configs' behaviour without touching the live network.
- D. It writes the configs for you from a plain-English description of the network you want.

*Choose one.*

**95.** Which HTTP status means a REST call created a new object?

- A. 201
- B. 200
- C. 204
- D. 400

*Choose one.*

**96.** Which statement about Cisco Catalyst Center (formerly DNA Center) is true?

- A. It is a routing protocol.
- B. It is a type of cable.
- C. A controller that manages campus devices, with APIs.
- D. It is a new kind of switch that replaces older ones.

*Choose one.*

**97.** An operator asks an AI model 'which subnet is this host in?' and gets a confident wrong answer. What is the lesson?

- A. Models never make maths mistakes.
- B. Always ask a second model and take the average of the two answers.
- C. Stop using subnets.
- D. Check exact facts against calculation or the device.

*Choose one.*

**98.** Which describes configuration drift?

- A. A router moved to another rack.
- B. The live config has moved away from the intended one.
- C. A wireless client roaming from one AP to another.
- D. A slow WAN link.

*Choose one.*

**99.** A NETCONF reply describes interfaces using structures from a YANG module. What is YANG?

- A. A routing protocol.
- B. A data model language for device config and state.
- C. A wireless standard for faster 6 GHz links between buildings.
- D. A cable connector.

*Choose one.*

**100.** Valmora gives its network AI agent read-only API keys by default. Why?

- A. Read-only keys are faster.
- B. APIs don't support write keys for AI agents, only for people with accounts.
- C. Least privilege: changes go through a separate, approved path.
- D. It saves money on licences.

*Choose one.*
