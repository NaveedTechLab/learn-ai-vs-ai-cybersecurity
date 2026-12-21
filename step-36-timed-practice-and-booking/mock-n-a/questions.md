# PCCD-F Paper N, Mock A: questions

100 questions, 120 minutes, no AI, no notes and no internet. One right answer each. This paper mirrors the domains and weights of CCNA 200-301 v2.0; it is Panaversity's own practice, not the vendor's exam, and no question comes from a real exam. Sit it with the [practice-questions skill](../../docs/practice-questions.md) as a timed sitting, or on paper with your letters written in `work/`. Don't open `answers.md` until you've finished.

> 🤖 Claude-written for the bootcamp, December 2026. The keys haven't been checked by an expert yet: if one looks wrong after your sitting, check the source it names and raise an issue.

**1.** A branch needs 50 usable host addresses on one subnet, with as little waste as possible. Which prefix fits?

- A. /25
- B. /27
- C. /28
- D. /26

*Choose one.*

**2.** What is the broadcast address of the subnet that contains 172.20.13.77/27?

- A. 172.20.13.63
- B. 172.20.13.127
- C. 172.20.13.79
- D. 172.20.13.95

*Choose one.*

**3.** A laptop shows the address 169.254.40.12. What most likely happened?

- A. Its DHCP server handed out a public address.
- B. Its static address was typed by hand with the wrong subnet mask, so it shows an odd range.
- C. It got no answer from a DHCP server and gave itself a link-local address.
- D. It joined an IPv6-only network and translated its address.

*Choose one.*

**4.** Which IPv6 address type begins with fe80::/10 and is never routed off its link?

- A. Link-local
- B. Unique local
- C. Global unicast
- D. Multicast

*Choose one.*

**5.** Shorten 2001:0db8:0000:0000:0450:0000:0000:0012 correctly.

- A. 2001:db8::450::12
- B. 2001:db8:0:0:45:0:0:12
- C. 2001:db8::450:0:0:12
- D. 2001:db8::45::12

*Choose one.*

**6.** Which part of an EUI-64 interface ID tells you it was built from a MAC address?

- A. The first 64 bits copied from the router's prefix.
- B. A random 64-bit value changed every day.
- C. FFFE inserted in the middle of the 48-bit MAC.
- D. The MAC address repeated twice.

*Choose one.*

**7.** A user's web page loads, but a voice call on the same link stutters. Which transport fact explains why voice uses UDP?

- A. UDP checks every packet twice, making voice clearer.
- B. UDP doesn't resend lost packets, so a late voice packet is simply dropped instead of delaying the rest.
- C. UDP opens a session with a three-way handshake first.
- D. UDP lets the network reserve a guaranteed slice of bandwidth for each voice call before the call is allowed to start.

*Choose one.*

**8.** Which TCP flags make up the three-way handshake, in order?

- A. SYN, ACK, FIN
- B. ACK, SYN, SYN-ACK
- C. SYN, SYN-ACK, ACK
- D. SYN, RST, ACK

*Choose one.*

**9.** A switch port shows a rising count of late collisions. What is the most likely cause?

- A. A VLAN mismatch on a trunk.
- B. A wrong default gateway on the device, so its frames are sent to the wrong next hop.
- C. A DHCP pool that has run out.
- D. A duplex mismatch between the switch port and the device.

*Choose one.*

**10.** Which cable type would you choose for a 300-metre link between two buildings with heavy electrical noise?

- A. Multimode or single-mode fibre
- B. Cat 6 copper
- C. Cat 5e copper with extra shielding against the noise
- D. Coaxial cable

*Choose one.*

**11.** In a spine-leaf data centre, how is each leaf switch connected?

- A. To one spine switch and to its neighbouring leaf switch on each side.
- B. To a single core router in a ring.
- C. To every spine switch, and never directly to another leaf.
- D. In a full mesh with every other leaf.

*Choose one.*

**12.** A small office has one router that also gives out addresses, a built-in switch and a wireless radio. Which architecture is this?

- A. Two-tier collapsed core, with the router as core
- B. SOHO, with several functions in one device
- C. Three-tier campus
- D. Spine-leaf

*Choose one.*

**13.** Which component inspects traffic and can block a known attack pattern in line, as it passes?

- A. A layer 2 switch
- B. An intrusion prevention system (IPS)
- C. A wireless access point
- D. A DHCP server with address conflict detection

*Choose one.*

**14.** On a Windows host, which command shows the IP address, mask, gateway and DNS servers in one output?

- A. netstat -r
- B. ipconfig /all
- C. arp -a
- D. tracert -d host

*Choose one.*

**15.** A server's virtual machines need to talk to each other inside one host without touching the physical network. What provides that?

- A. A virtual switch in the hypervisor
- B. A spanning tree root bridge
- C. A wireless controller
- D. A NAT pool on the edge router of the data centre

*Choose one.*

**16.** Valmora's HQ floor uses three 2.4 GHz access points side by side. Which channel plan keeps them from overlapping?

- A. 1, 2 and 3
- B. 1, 6 and 11
- C. 1, 5 and 9
- D. 3, 8 and 13

*Choose one.*

**17.** A guest phone sees two networks with the same name, one from each access point. What is the identifier that differs between them?

- A. The BSSID, each radio's MAC address
- B. The SSID
- C. The WPA3 passphrase each access point is given
- D. The channel width

*Choose one.*

**18.** What does a switch do with a frame whose destination MAC is not in its MAC address table?

- A. Floods it out every port in that VLAN except the one it came in on.
- B. Drops it and sends an ICMP error.
- C. Sends it only to the default gateway's port.
- D. Buffers it in memory until the destination MAC is learned from a reply.

*Choose one.*

**19.** How does a switch fill its MAC address table?

- A. From the destination MAC of each frame it sends.
- B. From ARP replies it sends itself.
- C. From a table the administrator types in by hand for every host on the switch.
- D. From the source MAC of each frame it receives, with the port it arrived on.

*Choose one.*

**20.** Which address range is private under RFC 1918?

- A. 172.32.0.0/12
- B. 192.0.2.0/24
- C. 100.64.0.0/10
- D. 172.16.0.0/12

*Choose one.*

**21.** Which subnet mask matches /21?

- A. 255.255.248.0
- B. 255.255.240.0
- C. 255.255.252.0
- D. 255.255.255.248

*Choose one.*

**22.** How many /24 subnets fit in a /20?

- A. 8
- B. 16
- C. 4
- D. 32

*Choose one.*

**23.** Which device boundary separates broadcast domains?

- A. A hub
- B. An unmanaged switch with VLAN support
- C. A router (or a layer 3 interface)
- D. A repeater

*Choose one.*

**24.** A PC can ping its own gateway but not a server in another subnet; other PCs reach that server. Which PC setting is most likely wrong?

- A. Its MAC address
- B. Its DNS server, which can't resolve the server's name.
- C. Its hostname
- D. Its subnet mask, so it thinks the server is local.

*Choose one.*

**25.** What is the purpose of a PoE-capable switch port in a branch?

- A. To power devices like phones and access points over the Ethernet cable.
- B. To give the port priority for voice traffic over data when the uplink is busy.
- C. To encrypt traffic on that cable.
- D. To bond two cables into one link.

*Choose one.*

**26.** A trunk carries VLANs 10, 20 and 30. Frames for VLAN 99 arrive untagged and land in the wrong place. What should you check first?

- A. That VLAN 99 has a DHCP pool.
- B. That both ends of the trunk use the same native VLAN.
- C. That spanning tree is turned off on the trunk so it can't block VLAN 99.
- D. That both switches have the same hostname.

*Choose one.*

**27.** Which 802.1Q field tells a switch which VLAN a frame belongs to?

- A. The EtherType of the payload carried in the frame
- B. The destination MAC
- C. The frame check sequence
- D. The 12-bit VLAN ID in the tag

*Choose one.*

**28.** In Rapid PVST+, which port role is the best path toward the root bridge on a non-root switch?

- A. Designated port
- B. Root port
- C. Alternate port
- D. Backup port

*Choose one.*

**29.** Which switch becomes the root bridge?

- A. The one with the lowest bridge ID (priority, then MAC).
- B. The one with the most ports.
- C. The one switched on first.
- D. The one with the highest bridge priority number, then the highest MAC.

*Choose one.*

**30.** An access port connected to a user's desk should never see a switch. Which feature shuts it down if a BPDU arrives?

- A. BPDU Guard
- B. Root Guard
- C. PortFast alone
- D. Loop Guard

*Choose one.*

**31.** Two switches are linked by four cables bundled with LACP. One cable fails. What happens?

- A. Spanning tree blocks the whole bundle while it recalculates a new tree for every VLAN.
- B. The bundle goes down until the cable is fixed.
- C. All traffic falls back to the native VLAN.
- D. Traffic moves to the remaining three links and the bundle stays up.

*Choose one.*

**32.** An engineer sets both ends of a new four-cable bundle the same way, and no EtherChannel forms. Which setting did they use?

- A. Active on both ends
- B. Active on one end, passive on the other
- C. Passive on both ends
- D. On on both ends

*Choose one.*

**33.** A network admin wants to see the neighbour switch's model and port without logging in to it. Which protocol helps, and is vendor-neutral?

- A. LLDP
- B. VTP
- C. DTP
- D. HSRP

*Choose one.*

**34.** A wireless controller manages 40 access points that tunnel client traffic back to it. Which protocol do they use?

- A. LACP
- B. OSPF
- C. SNMP
- D. CAPWAP

*Choose one.*

**35.** Branch 3's link to HQ drops often. Which AP mode keeps its Wi-Fi clients working when the controller can't be reached?

- A. Local mode
- B. Monitor mode
- C. Sniffer mode
- D. FlexConnect

*Choose one.*

**36.** An attacker plugs a device into an access port and claims to be a trunk. Which setting prevents this?

- A. Set every port to dynamic desirable.
- B. Make the attacker's access VLAN the native VLAN on every trunk, so it is tagged.
- C. Turn on CDP on all access ports.
- D. Set user ports to access mode and turn off DTP negotiation.

*Choose one.*

**37.** A switch learns more MAC addresses on one port than port security allows. With the default violation mode, what happens?

- A. Only the new MAC's frames are dropped, silently.
- B. The new MAC replaces the oldest.
- C. The port goes err-disabled.
- D. The switch reboots.

*Choose one.*

**38.** Which feature stops a rogue DHCP server plugged into a user port from handing out addresses?

- A. DHCP snooping, with the uplink trusted
- B. Dynamic ARP inspection on its own, on every port
- C. PortFast
- D. VLAN pruning

*Choose one.*

**39.** Dynamic ARP inspection drops an ARP reply. On what does it base that decision?

- A. The MAC address table's age timer for that port and VLAN.
- B. The routing table's next hops.
- C. The IP-to-MAC bindings in the DHCP snooping table.
- D. The spanning tree port roles.

*Choose one.*

**40.** Which wireless security option uses SAE instead of a pre-shared key handshake, resisting offline password guessing?

- A. WPA2-Personal
- B. WEP
- C. WPA3-Personal
- D. Open with a captive portal

*Choose one.*

**41.** Valmora wants each staff laptop to join Wi-Fi with its own credentials checked by a central server. What does it need?

- A. A longer and more complex pre-shared key changed each month
- B. WPA2 or WPA3-Enterprise with 802.1X and a RADIUS server
- C. MAC address filtering
- D. A hidden SSID

*Choose one.*

**42.** In 802.1X, which device is the authenticator?

- A. The laptop
- B. The RADIUS server
- C. The DHCP server
- D. The switch or access point

*Choose one.*

**43.** A switch port is set as an access port in VLAN 20 with a voice VLAN 120. What does the attached IP phone do?

- A. Tags voice with VLAN 120; the PC's frames stay untagged in VLAN 20.
- B. Sends all frames untagged into VLAN 120.
- C. Needs the port to be a full trunk of all VLANs.
- D. Sends its voice in VLAN 20 and the PC's data in VLAN 120, both untagged on the port.

*Choose one.*

**44.** A trunk allows all VLANs, but VLAN 30 exists only on one switch. What does pruning VLAN 30 from the trunk do?

- A. Keeps VLAN 30's broadcasts off a trunk where nobody needs them.
- B. Deletes VLAN 30 from both switches and moves its access ports into VLAN 1 for safety.
- C. Moves VLAN 30 to the native VLAN.
- D. Blocks the trunk in spanning tree.

*Choose one.*

**45.** Which command, on a Cisco switch, shows which VLANs are allowed and active on each trunk?

- A. show vlan brief
- B. show interfaces trunk
- C. show ip interface brief
- D. show spanning-tree root

*Choose one.*

**46.** A new switch is added and suddenly becomes the root bridge, sending traffic the long way. What stops this from happening again on that port?

- A. BPDU Filter on all ports
- B. PortFast on the uplinks, so they come up before the new switch
- C. Turning off spanning tree
- D. Root Guard on the port facing the new switch

*Choose one.*

**47.** Clients on an AP get IP addresses but can't reach anything; the AP's switch port is an access port. What is a likely fix?

- A. Change the SSID to 5 GHz only.
- B. Give the AP a static MAC address so the switch keeps it in the right VLAN for all clients.
- C. Turn off DHCP on the router.
- D. Make the AP's port a trunk carrying each SSID's VLAN.

*Choose one.*

**48.** Which statement is true of a WLC-based wireless design compared with autonomous APs?

- A. Each AP must be configured one by one.
- B. Settings for all APs are managed centrally.
- C. Clients can only use 2.4 GHz.
- D. It removes the need for a wired network between the access points.

*Choose one.*

**49.** Why should the native VLAN on trunks be an unused VLAN rather than VLAN 1 with users in it?

- A. It makes trunks faster.
- B. It lets the trunk carry more than 4094 VLANs, since VLAN 1 no longer counts.
- C. It reduces VLAN hopping by double tagging and keeps user traffic tagged.
- D. It turns off spanning tree on that VLAN.

*Choose one.*

**50.** A user's port shows 'err-disabled'. After fixing the cause, what brings it back?

- A. Reboot the user's laptop.
- B. Shut and no shut the port, or wait for errdisable recovery.
- C. Change the port's VLAN.
- D. Clear the ARP cache on the router so the user's laptop is learned again.

*Choose one.*

**51.** A routing table entry reads 'O 10.66.20.0/24 [110/30] via 10.66.0.6'. What does the 30 mean?

- A. The administrative distance
- B. The number of hops
- C. The OSPF metric (cost) to reach that network
- D. The route's age in seconds

*Choose one.*

**52.** Which static route sends all traffic with no better match to 203.0.113.1?

- A. ip route 255.255.255.255 0.0.0.0 203.0.113.1
- B. ip route 0.0.0.0 0.0.0.0 203.0.113.1
- C. ip route 203.0.113.1 255.255.255.255 0.0.0.0
- D. ip default-network 203.0.113.0

*Choose one.*

**53.** A floating static backup route should be used only if OSPF loses the path. What administrative distance would you give it?

- A. 1
- B. 90
- C. 130
- D. 110

*Choose one.*

**54.** What does a router use as the OSPF router ID when none is set and no loopback exists?

- A. The lowest MAC address
- B. The highest IPv4 address on an active interface
- C. The lowest IPv4 address on any interface, up or down
- D. A random number

*Choose one.*

**55.** Two OSPF neighbours are stuck in EXSTART. What is the classic cause?

- A. A different area ID
- B. A different subnet
- C. Different hello timers
- D. An MTU mismatch

*Choose one.*

**56.** On a point-to-point OSPF link between two routers, how many DR and BDR elections take place?

- A. One DR only
- B. One DR and one BDR
- C. One per area
- D. None

*Choose one.*

**57.** OSPF learns two paths of equal cost to the same network. What does the router do by default?

- A. Keeps only the one learned first
- B. Keeps the one with the lower next-hop address
- C. Installs both and shares the load
- D. Disables one interface

*Choose one.*

**58.** Which first-hop redundancy protocol is an open standard?

- A. VRRP
- B. HSRP
- C. GLBP
- D. CDP

*Choose one.*

**59.** Hosts point at 10.66.10.1, a virtual gateway shared by two routers. What happens when the active router fails?

- A. Hosts must renew DHCP to learn a new gateway.
- B. The standby router takes over the virtual IP and MAC, and hosts keep the same gateway.
- C. Hosts switch to the standby router's real IP address, which they learn by ARP after the failure.
- D. Traffic stops until the active router is fixed.

*Choose one.*

**60.** A packet's destination matches a /16 by OSPF, a /24 by EIGRP and a /28 static. Which is used for 10.1.2.5 if all three contain it?

- A. The /28 static
- B. The /24 EIGRP
- C. The /16 OSPF
- D. Whichever has the lowest metric

*Choose one.*

**61.** Which IPv6 static route sends traffic for 2001:db8:5::/48 to the next hop fe80::1 out GigabitEthernet0/1?

- A. ipv6 route 2001:db8:5::/48 GigabitEthernet0/1 fe80::1
- B. ipv6 route 2001:db8:5::/48 fe80::1
- C. ip route 2001:db8:5::/48 fe80::1
- D. ipv6 route fe80::1 2001:db8:5::/48

*Choose one.*

**62.** What is the administrative distance of internal EIGRP?

- A. 110
- B. 90
- C. 120
- D. 170

*Choose one.*

**63.** A router has no route matching a packet and no default route. What does it do?

- A. Floods it out every interface
- B. Sends it back to the sender
- C. Holds it in a buffer until a matching route appears
- D. Drops the packet and may send an ICMP unreachable

*Choose one.*

**64.** Branch routers advertise 10.66.32.0/24 to 10.66.39.0/24. Which single summary covers exactly those eight networks?

- A. 10.66.32.0/22
- B. 10.66.32.0/21
- C. 10.66.32.0/20
- D. 10.66.0.0/16

*Choose one.*

**65.** Which OSPF packet type keeps neighbours alive and discovers them?

- A. LSU
- B. Hello
- C. LSAck
- D. DBD

*Choose one.*

**66.** A route shows 'S* 0.0.0.0/0'. What does the asterisk mean?

- A. The route is down
- B. It was learned from OSPF
- C. It was added in the last minute
- D. It is a candidate default route

*Choose one.*

**67.** Why do branch routers in OSPF often use passive-interface on their user LAN interfaces?

- A. To stop the LAN's network being reachable from anywhere else in the OSPF area.
- B. To make the LAN the area's backbone.
- C. To speed up DHCP.
- D. So the network is still advertised but no hellos go to user devices.

*Choose one.*

**68.** Which OSPF area must every other area connect to?

- A. Area 1
- B. Area 0
- C. The area with the most routers
- D. The area of the DR

*Choose one.*

**69.** A host route in IPv4 uses which mask?

- A. /24
- B. /0
- C. /32
- D. /31

*Choose one.*

**70.** A traceroute from a branch PC shows replies from 10.66.0.6 and then from the same 10.66.0.6 over and over. What does that suggest?

- A. A routing loop between two routers
- B. A firewall dropping ICMP
- C. A DNS failure
- D. A duplex mismatch

*Choose one.*

**71.** Inside users at 10.66.20.0/24 all share the edge router's one public address. Which NAT type is this?

- A. PAT (NAT overload)
- B. Static NAT
- C. Dynamic NAT with a pool
- D. NAT64

*Choose one.*

**72.** A web server at 10.66.40.10 must be reachable from the internet at 203.0.113.10 permanently. Which NAT type fits?

- A. PAT
- B. Dynamic NAT
- C. No NAT, because private addresses route on the internet
- D. Static NAT

*Choose one.*

**73.** In NAT terms, what is the 'inside global' address?

- A. The inside host's own private address, as configured on its interface
- B. The public address that represents an inside host to the outside
- C. The outside server's address
- D. The router's loopback address

*Choose one.*

**74.** Which DHCP message does a client broadcast first?

- A. OFFER
- B. REQUEST
- C. DISCOVER
- D. ACK

*Choose one.*

**75.** Branch clients can't get addresses from the DHCP server at HQ. What must the branch router have on its client interface?

- A. A static route to 255.255.255.255
- B. A DHCP relay (ip helper-address) to the server
- C. NAT overload
- D. An ACL on the branch router permitting only TCP to HQ

*Choose one.*

**76.** Why do logs from many devices need NTP?

- A. So devices can sign and encrypt their logs with keys that change on a timer.
- B. So log files are smaller.
- C. So timestamps agree and events can be put in order across devices.
- D. So DNS answers faster.

*Choose one.*

**77.** Two syslog messages arrive at the same moment: one at severity 2, one at severity 5. Which needs attention first?

- A. 2 (critical)
- B. 5 (notification)
- C. They are equal
- D. It depends on the facility

*Choose one.*

**78.** Which SNMP version adds authentication and encryption?

- A. SNMPv3
- B. SNMPv1
- C. SNMPv2c
- D. All versions with a community string

*Choose one.*

**79.** A standard ACL should block one branch's users from reaching the HQ server subnet. Where should it go?

- A. As close to the source as possible
- B. As close to the destination as possible
- C. On every interface in both directions
- D. On the switch's VLAN 1

*Choose one.*

**80.** An extended ACL has only permit lines for web traffic. What happens to SSH traffic it sees?

- A. It is allowed, because only web traffic was listed and nothing denies SSH
- B. It is logged and allowed
- C. It is dropped by the implicit deny at the end
- D. It is sent to the default route

*Choose one.*

**81.** Which wildcard mask matches 10.66.20.0/24 in an ACL?

- A. 0.0.0.255
- B. 255.255.255.0
- C. 0.0.255.255
- D. 0.0.0.0

*Choose one.*

**82.** Valmora wants admins to manage routers remotely but never in clear text. What should it use?

- A. Telnet with a long password changed every month
- B. HTTP management
- C. SSH version 2, with Telnet turned off
- D. SNMPv1 set commands

*Choose one.*

**83.** What does 'enable secret' protect compared with 'enable password'?

- A. It stores the privileged password as a strong hash.
- B. It sends the password over SSH only.
- C. It makes the password expire after a day so stolen copies stop working.
- D. It locks the console port.

*Choose one.*

**84.** Which AAA protocol encrypts the whole payload and separates authorisation per command, often used for device admin?

- A. TACACS+
- B. RADIUS
- C. LDAP
- D. Kerberos

*Choose one.*

**85.** A site-to-site link between HQ and a branch must cross the internet privately. What does it use?

- A. A trunk with 802.1Q
- B. Static NAT
- C. An IPsec VPN tunnel
- D. A GRE tunnel with no encryption

*Choose one.*

**86.** Which statement best describes a vulnerability, a threat and an exploit?

- A. A method, a weakness and a person.
- B. A risk score, a policy that accepts it, and the patch that fixes it.
- C. An attack, a fix and a log.
- D. A weakness, something that could use it, and the method that does.

*Choose one.*

**87.** A user gets a call from 'IT' asking for their one-time code. Which attack is this?

- A. Tailgating
- B. Spear phishing by email
- C. Vishing (voice phishing)
- D. Shoulder surfing

*Choose one.*

**88.** Which password policy element does NIST SP 800-63B now discourage?

- A. Checking new passwords against lists of known-breached passwords
- B. Allowing long passphrases
- C. Forcing a change every 90 days with no sign of compromise
- D. Multifactor authentication

*Choose one.*

**89.** Which DNS record maps a name to an IPv6 address?

- A. AAAA
- B. A
- C. MX
- D. PTR

*Choose one.*

**90.** QoS marks voice packets EF. What does that mark do on each router?

- A. Encrypts voice packets.
- B. Gives voice packets their own VLAN across every router.
- C. Queues voice ahead of bulk traffic on busy links.
- D. Compresses voice packets.

*Choose one.*

**91.** An AI agent proposes a change to 40 branch routers. What is the safest way to apply it?

- A. Let the agent push to all 40 at once, since it wrote the config.
- B. Apply it by hand on each router with no record.
- C. Paste it into every router's running config and save later.
- D. Check it against a model of the network first, apply to one branch, verify, then roll out with a rollback ready.

*Choose one.*

**92.** In a controller-based network, what does the northbound API do?

- A. Lets the controller program the switches and routers it manages
- B. Lets apps and scripts ask the controller for changes and data
- C. Carries user traffic between sites
- D. Synchronises clocks

*Choose one.*

**93.** Which plane of a router decides routes, as opposed to forwarding packets?

- A. Control plane
- B. Data plane
- C. Management plane
- D. Physical plane

*Choose one.*

**94.** A REST call to a network controller returns HTTP 401. What does it mean?

- A. The resource doesn't exist
- B. The server crashed
- C. The request was accepted
- D. The request wasn't authenticated

*Choose one.*

**95.** Which HTTP method should a script use to read a device list from NetBox without changing anything?

- A. POST
- B. DELETE
- C. GET
- D. PATCH

*Choose one.*

**96.** Why is a 'source of truth' such as NetBox useful when AI writes network configs?

- A. It replaces the need for routers.
- B. It makes the AI write configs faster.
- C. It stores every router's password so the AI can log in and apply configs directly when asked.
- D. Configs come from intended data, so agent mistakes and drift can be checked.

*Choose one.*

**97.** Which data format uses key-value pairs in braces and is common in network APIs?

- A. CSV
- B. Syslog
- C. Binary NetFlow
- D. JSON

*Choose one.*

**98.** An AI assistant answers 'the branch-2 link is healthy' but the interface counters show errors. What should an operator do?

- A. Trust the AI, because it sees more data.
- B. Reboot the router to clear the counters.
- C. Trust the counters, check the agent's evidence, correct it.
- D. Ask the AI the same question again until its answer agrees with the counters.

*Choose one.*

**99.** Which is an advantage of using Ansible or similar tools for network changes?

- A. They need no access to the devices.
- B. Changes are written once, repeatable and reviewable in Git.
- C. They remove the need for testing.
- D. They work only on Cisco devices.

*Choose one.*

**100.** A vendor says its controller does 'intent-based networking'. What should that mean in practice?

- A. You type every command on every device.
- B. You state the outcome; the system builds and checks the configs.
- C. The network uses only wireless links.
- D. Each device decides its own policy without a controller, based on traffic it has seen.

*Choose one.*
