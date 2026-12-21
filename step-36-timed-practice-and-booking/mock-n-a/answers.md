# PCCD-F Paper N, Mock A: answers

Claude wrote these questions; an expert check of the keys is still owed. Report a key you think is wrong as an issue in the bootcamp repo.

1. **D.** A /26 has 64 addresses, 62 usable, the smallest block that holds 50. A is wrong: it holds 126 hosts and wastes more than half. B is wrong: it holds only 30 hosts. C is wrong: it holds only 14 hosts. *PCCD-F Paper N, Domain 1 (CCNA 1: Network infrastructure and connectivity).* Read: [Cisco CCNA 200-301 v2.0 exam topics (PDF)](https://learningcontent.cisco.com/documents/marketing/exam-topics/200-301_CCNA_v2.0_Exam_Topics_PDF.pdf).

2. **D.** Blocks of 32 start at 64; the block 64 to 95 holds .77, and its last address is the broadcast. A is wrong: that ends the block before .77. B is wrong: that is the /25 broadcast. C is wrong: no /27 block ends at .79. *PCCD-F Paper N, Domain 1 (CCNA 1: Network infrastructure and connectivity).* Read: [Cisco CCNA 200-301 v2.0 exam topics (PDF)](https://learningcontent.cisco.com/documents/marketing/exam-topics/200-301_CCNA_v2.0_Exam_Topics_PDF.pdf).

3. **C.** APIPA (169.254.0.0/16) is what a host picks when DHCP fails. A is wrong: 169.254 is never handed out by a working DHCP server. B is wrong: a wrong mask doesn't change the address to 169.254. D is wrong: IPv6 doesn't produce IPv4 link-local addresses. *PCCD-F Paper N, Domain 1 (CCNA 1: Network infrastructure and connectivity).* Read: [Cisco CCNA 200-301 v2.0 exam topics (PDF)](https://learningcontent.cisco.com/documents/marketing/exam-topics/200-301_CCNA_v2.0_Exam_Topics_PDF.pdf).

4. **A.** Every IPv6 interface has a link-local address, used for neighbour discovery and next hops, valid only on its link. B is wrong: unique local is fc00::/7 and can route inside a site. C is wrong: global unicast is 2000::/3 and is routed on the internet. D is wrong: multicast is ff00::/8. *PCCD-F Paper N, Domain 1 (CCNA 1: Network infrastructure and connectivity).* Read: [Cisco CCNA 200-301 v2.0 exam topics (PDF)](https://learningcontent.cisco.com/documents/marketing/exam-topics/200-301_CCNA_v2.0_Exam_Topics_PDF.pdf).

5. **C.** Leading zeros drop in each group, and :: replaces one run of zero groups only once. A is wrong: it uses :: twice, which is ambiguous. B is wrong: dropping the trailing zero of 0450 changes the value. D is wrong: it uses :: twice and drops a needed zero. *PCCD-F Paper N, Domain 1 (CCNA 1: Network infrastructure and connectivity).* Read: [Cisco CCNA 200-301 v2.0 exam topics (PDF)](https://learningcontent.cisco.com/documents/marketing/exam-topics/200-301_CCNA_v2.0_Exam_Topics_PDF.pdf).

6. **C.** EUI-64 splits the MAC, inserts FFFE and flips the seventh bit. A is wrong: the prefix is the network part, not the interface ID. B is wrong: that describes privacy (temporary) addresses. D is wrong: the MAC isn't repeated. *PCCD-F Paper N, Domain 1 (CCNA 1: Network infrastructure and connectivity).* Read: [Cisco CCNA 200-301 v2.0 exam topics (PDF)](https://learningcontent.cisco.com/documents/marketing/exam-topics/200-301_CCNA_v2.0_Exam_Topics_PDF.pdf).

7. **B.** Real-time media prefers losing a packet to waiting for a resend. A is wrong: UDP has a simple checksum, not double checking. C is wrong: that is TCP. D is wrong: UDP reserves nothing; QoS does. *PCCD-F Paper N, Domain 1 (CCNA 1: Network infrastructure and connectivity).* Read: [Cisco CCNA 200-301 v2.0 exam topics (PDF)](https://learningcontent.cisco.com/documents/marketing/exam-topics/200-301_CCNA_v2.0_Exam_Topics_PDF.pdf).

8. **C.** The client sends SYN, the server answers SYN-ACK, the client confirms with ACK. A is wrong: FIN closes a connection. B is wrong: the order is wrong. D is wrong: RST aborts a connection. *PCCD-F Paper N, Domain 1 (CCNA 1: Network infrastructure and connectivity).* Read: [Cisco CCNA 200-301 v2.0 exam topics (PDF)](https://learningcontent.cisco.com/documents/marketing/exam-topics/200-301_CCNA_v2.0_Exam_Topics_PDF.pdf).

9. **D.** Late collisions on a full-duplex link almost always mean one side runs half duplex. A is wrong: a VLAN mismatch shows as native VLAN errors, not collisions. B is wrong: a gateway is a layer 3 setting. C is wrong: DHCP has nothing to do with collisions. *PCCD-F Paper N, Domain 1 (CCNA 1: Network infrastructure and connectivity).* Read: [Cisco CCNA 200-301 v2.0 exam topics (PDF)](https://learningcontent.cisco.com/documents/marketing/exam-topics/200-301_CCNA_v2.0_Exam_Topics_PDF.pdf).

10. **A.** Fibre ignores electrical noise and copper Ethernet stops at 100 metres. B is wrong: copper Ethernet is limited to 100 metres. C is wrong: shielding helps noise but not the 100-metre limit. D is wrong: coax isn't used for modern Ethernet links. *PCCD-F Paper N, Domain 1 (CCNA 1: Network infrastructure and connectivity).* Read: [Cisco CCNA 200-301 v2.0 exam topics (PDF)](https://learningcontent.cisco.com/documents/marketing/exam-topics/200-301_CCNA_v2.0_Exam_Topics_PDF.pdf).

11. **C.** Every leaf links to every spine, so any two servers are the same number of hops apart. A is wrong: leaves don't link to each other. B is wrong: that is a ring, not spine-leaf. D is wrong: leaf-to-leaf links are not part of the design. *PCCD-F Paper N, Domain 1 (CCNA 1: Network infrastructure and connectivity).* Read: [Cisco CCNA 200-301 v2.0 exam topics (PDF)](https://learningcontent.cisco.com/documents/marketing/exam-topics/200-301_CCNA_v2.0_Exam_Topics_PDF.pdf).

12. **B.** Small office/home office designs put routing, switching and wireless in one box. A is wrong: collapsed core still uses separate access and core switches. C is wrong: three-tier adds a distribution layer. D is wrong: spine-leaf is a data centre design. *PCCD-F Paper N, Domain 1 (CCNA 1: Network infrastructure and connectivity).* Read: [Cisco CCNA 200-301 v2.0 exam topics (PDF)](https://learningcontent.cisco.com/documents/marketing/exam-topics/200-301_CCNA_v2.0_Exam_Topics_PDF.pdf).

13. **B.** An IPS sits in the path and drops traffic that matches its signatures. A is wrong: a switch forwards frames by MAC. C is wrong: an AP bridges wireless clients. D is wrong: DHCP hands out addresses. *PCCD-F Paper N, Domain 1 (CCNA 1: Network infrastructure and connectivity).* Read: [Cisco CCNA 200-301 v2.0 exam topics (PDF)](https://learningcontent.cisco.com/documents/marketing/exam-topics/200-301_CCNA_v2.0_Exam_Topics_PDF.pdf).

14. **B.** ipconfig /all prints every interface's full IP settings. A is wrong: netstat -r shows the routing table, not DNS. C is wrong: arp -a shows the ARP cache. D is wrong: tracert shows the path to a host. *PCCD-F Paper N, Domain 1 (CCNA 1: Network infrastructure and connectivity).* Read: [Cisco CCNA 200-301 v2.0 exam topics (PDF)](https://learningcontent.cisco.com/documents/marketing/exam-topics/200-301_CCNA_v2.0_Exam_Topics_PDF.pdf).

15. **A.** Hypervisors run a virtual switch that links VMs on the same host. B is wrong: STP prevents loops; it doesn't connect VMs. C is wrong: a WLC manages APs. D is wrong: NAT translates addresses at the edge. *PCCD-F Paper N, Domain 1 (CCNA 1: Network infrastructure and connectivity).* Read: [Cisco CCNA 200-301 v2.0 exam topics (PDF)](https://learningcontent.cisco.com/documents/marketing/exam-topics/200-301_CCNA_v2.0_Exam_Topics_PDF.pdf).

16. **B.** Channels are 5 MHz apart and 20 MHz wide, so 1, 6 and 11 leave a gap. A is wrong: neighbouring channels overlap heavily. C is wrong: these still overlap partly. D is wrong: these overlap with 1, 6 and 11 plans and aren't the standard set. *PCCD-F Paper N, Domain 1 (CCNA 1: Network infrastructure and connectivity).* Read: [Cisco CCNA 200-301 v2.0 exam topics (PDF)](https://learningcontent.cisco.com/documents/marketing/exam-topics/200-301_CCNA_v2.0_Exam_Topics_PDF.pdf).

17. **A.** One SSID can be served by many radios, each with its own BSSID. B is wrong: the SSID is the shared name. C is wrong: the passphrase is the same for one network. D is wrong: channel width is a radio setting, not an identifier. *PCCD-F Paper N, Domain 1 (CCNA 1: Network infrastructure and connectivity).* Read: [Cisco CCNA 200-301 v2.0 exam topics (PDF)](https://learningcontent.cisco.com/documents/marketing/exam-topics/200-301_CCNA_v2.0_Exam_Topics_PDF.pdf).

18. **A.** Unknown unicast is flooded within the VLAN. B is wrong: switches don't send ICMP for unknown MACs. C is wrong: switches don't know the gateway at layer 2. D is wrong: switches don't hold frames waiting. *PCCD-F Paper N, Domain 1 (CCNA 1: Network infrastructure and connectivity).* Read: [Cisco CCNA 200-301 v2.0 exam topics (PDF)](https://learningcontent.cisco.com/documents/marketing/exam-topics/200-301_CCNA_v2.0_Exam_Topics_PDF.pdf).

19. **D.** Learning uses source addresses; forwarding uses destination addresses. A is wrong: destinations are looked up, not learned. B is wrong: a layer 2 switch doesn't send ARP for hosts. C is wrong: static entries are possible but not how it normally learns. *PCCD-F Paper N, Domain 1 (CCNA 1: Network infrastructure and connectivity).* Read: [Cisco CCNA 200-301 v2.0 exam topics (PDF)](https://learningcontent.cisco.com/documents/marketing/exam-topics/200-301_CCNA_v2.0_Exam_Topics_PDF.pdf).

20. **D.** The three private blocks are 10/8, 172.16/12 and 192.168/16. A is wrong: 172.32 is public space. B is wrong: 192.0.2.0/24 is for documentation. C is wrong: 100.64/10 is shared address space for carrier NAT. *PCCD-F Paper N, Domain 1 (CCNA 1: Network infrastructure and connectivity).* Read: [Cisco CCNA 200-301 v2.0 exam topics (PDF)](https://learningcontent.cisco.com/documents/marketing/exam-topics/200-301_CCNA_v2.0_Exam_Topics_PDF.pdf).

21. **A.** 21 bits: 8+8+5, and five bits in the third octet is 248. B is wrong: that is /20. C is wrong: that is /22. D is wrong: that is /29. *PCCD-F Paper N, Domain 1 (CCNA 1: Network infrastructure and connectivity).* Read: [Cisco CCNA 200-301 v2.0 exam topics (PDF)](https://learningcontent.cisco.com/documents/marketing/exam-topics/200-301_CCNA_v2.0_Exam_Topics_PDF.pdf).

22. **B.** Four extra bits give 2^4 = 16 subnets. A is wrong: that would be a /21. C is wrong: that would be a /22. D is wrong: that would be a /19. *PCCD-F Paper N, Domain 1 (CCNA 1: Network infrastructure and connectivity).* Read: [Cisco CCNA 200-301 v2.0 exam topics (PDF)](https://learningcontent.cisco.com/documents/marketing/exam-topics/200-301_CCNA_v2.0_Exam_Topics_PDF.pdf).

23. **C.** Routers don't forward broadcasts, so each interface is its own broadcast domain. A is wrong: a hub repeats everything. B is wrong: a switch floods broadcasts within a VLAN. D is wrong: a repeater only regenerates the signal. *PCCD-F Paper N, Domain 1 (CCNA 1: Network infrastructure and connectivity).* Read: [Cisco CCNA 200-301 v2.0 exam topics (PDF)](https://learningcontent.cisco.com/documents/marketing/exam-topics/200-301_CCNA_v2.0_Exam_Topics_PDF.pdf).

24. **D.** With the wrong mask, the PC ARPs for the server instead of sending to the gateway. A is wrong: MACs don't affect routing decisions. B is wrong: the ping is by address, so DNS isn't involved. C is wrong: hostnames don't affect delivery. *PCCD-F Paper N, Domain 1 (CCNA 1: Network infrastructure and connectivity).* Read: [Cisco CCNA 200-301 v2.0 exam topics (PDF)](https://learningcontent.cisco.com/documents/marketing/exam-topics/200-301_CCNA_v2.0_Exam_Topics_PDF.pdf).

25. **A.** Power over Ethernet sends power on the same cable as data. B is wrong: that is QoS. C is wrong: PoE does no encryption. D is wrong: that is EtherChannel. *PCCD-F Paper N, Domain 1 (CCNA 1: Network infrastructure and connectivity).* Read: [Cisco CCNA 200-301 v2.0 exam topics (PDF)](https://learningcontent.cisco.com/documents/marketing/exam-topics/200-301_CCNA_v2.0_Exam_Topics_PDF.pdf).

26. **B.** Untagged frames go to each side's native VLAN; a mismatch puts them in different VLANs. A is wrong: DHCP doesn't decide which VLAN a frame is in. C is wrong: turning off STP risks loops and doesn't fix tagging. D is wrong: hostnames don't matter to trunking. *PCCD-F Paper N, Domain 2 (CCNA 2: Switching and network access).* Read: [Linux bridge VLAN filtering (iproute2 bridge manual)](https://man7.org/linux/man-pages/man8/bridge.8.html).

27. **D.** The 4-byte tag holds a 12-bit VLAN ID (1 to 4094 usable). A is wrong: EtherType says what protocol is inside. B is wrong: the MAC says where it goes, not its VLAN. C is wrong: the FCS detects errors. *PCCD-F Paper N, Domain 2 (CCNA 2: Switching and network access).* Read: [Cisco CCNA 200-301 v2.0 exam topics (PDF)](https://learningcontent.cisco.com/documents/marketing/exam-topics/200-301_CCNA_v2.0_Exam_Topics_PDF.pdf).

28. **B.** Each non-root switch has one root port, its lowest-cost path to the root. A is wrong: designated ports face away from the root on each segment. C is wrong: alternate is a blocked backup path. D is wrong: backup is a second port on the same segment. *PCCD-F Paper N, Domain 2 (CCNA 2: Switching and network access).* Read: [Cisco CCNA 200-301 v2.0 exam topics (PDF)](https://learningcontent.cisco.com/documents/marketing/exam-topics/200-301_CCNA_v2.0_Exam_Topics_PDF.pdf).

29. **A.** Lowest priority wins; on a tie, the lowest MAC. B is wrong: port count isn't part of the election. C is wrong: boot order isn't part of it, though it can affect a tie in practice. D is wrong: a lower number is better. *PCCD-F Paper N, Domain 2 (CCNA 2: Switching and network access).* Read: [Cisco CCNA 200-301 v2.0 exam topics (PDF)](https://learningcontent.cisco.com/documents/marketing/exam-topics/200-301_CCNA_v2.0_Exam_Topics_PDF.pdf).

30. **A.** BPDU Guard err-disables an edge port that receives a BPDU. B is wrong: Root Guard stops a port becoming a root port but keeps it up. C is wrong: PortFast only speeds up the port. D is wrong: Loop Guard watches for missing BPDUs on non-designated ports. *PCCD-F Paper N, Domain 2 (CCNA 2: Switching and network access).* Read: [Cisco CCNA 200-301 v2.0 exam topics (PDF)](https://learningcontent.cisco.com/documents/marketing/exam-topics/200-301_CCNA_v2.0_Exam_Topics_PDF.pdf).

31. **D.** EtherChannel spreads load across members; losing one only reduces capacity. A is wrong: STP sees the bundle as one link. B is wrong: the bundle survives a member failure. C is wrong: native VLAN has nothing to do with it. *PCCD-F Paper N, Domain 2 (CCNA 2: Switching and network access).* Read: [Cisco CCNA 200-301 v2.0 exam topics (PDF)](https://learningcontent.cisco.com/documents/marketing/exam-topics/200-301_CCNA_v2.0_Exam_Topics_PDF.pdf).

32. **C.** Passive waits to be asked; two passive ends never start negotiation. A is wrong: two active ends negotiate. B is wrong: active starts and passive answers. D is wrong: 'on' forces a bundle without LACP. *PCCD-F Paper N, Domain 2 (CCNA 2: Switching and network access).* Read: [Cisco CCNA 200-301 v2.0 exam topics (PDF)](https://learningcontent.cisco.com/documents/marketing/exam-topics/200-301_CCNA_v2.0_Exam_Topics_PDF.pdf).

33. **A.** LLDP advertises identity and port details to neighbours; CDP is the Cisco-only version. B is wrong: VTP shares VLAN lists. C is wrong: DTP negotiates trunks. D is wrong: HSRP is gateway redundancy. *PCCD-F Paper N, Domain 2 (CCNA 2: Switching and network access).* Read: [Cisco CCNA 200-301 v2.0 exam topics (PDF)](https://learningcontent.cisco.com/documents/marketing/exam-topics/200-301_CCNA_v2.0_Exam_Topics_PDF.pdf).

34. **D.** Lightweight APs build CAPWAP tunnels to their WLC for control and data. A is wrong: LACP bundles links. B is wrong: OSPF routes. C is wrong: SNMP monitors devices. *PCCD-F Paper N, Domain 2 (CCNA 2: Switching and network access).* Read: [Cisco CCNA 200-301 v2.0 exam topics (PDF)](https://learningcontent.cisco.com/documents/marketing/exam-topics/200-301_CCNA_v2.0_Exam_Topics_PDF.pdf).

35. **D.** FlexConnect APs can switch locally and survive a WAN outage. A is wrong: local mode tunnels everything to the WLC. B is wrong: monitor mode serves no clients. C is wrong: sniffer mode captures frames for analysis. *PCCD-F Paper N, Domain 2 (CCNA 2: Switching and network access).* Read: [Cisco CCNA 200-301 v2.0 exam topics (PDF)](https://learningcontent.cisco.com/documents/marketing/exam-topics/200-301_CCNA_v2.0_Exam_Topics_PDF.pdf).

36. **D.** Switch spoofing needs DTP; hard-coded access ports don't negotiate. A is wrong: desirable invites a trunk. B is wrong: that would help the attacker. C is wrong: CDP gives information away. *PCCD-F Paper N, Domain 2 (CCNA 2: Switching and network access).* Read: [Cisco CCNA 200-301 v2.0 exam topics (PDF)](https://learningcontent.cisco.com/documents/marketing/exam-topics/200-301_CCNA_v2.0_Exam_Topics_PDF.pdf).

37. **C.** The default mode is shutdown; protect and restrict drop frames instead. A is wrong: that is protect mode. B is wrong: that isn't a violation mode. D is wrong: switches don't reboot on violations. *PCCD-F Paper N, Domain 2 (CCNA 2: Switching and network access).* Read: [Cisco CCNA 200-301 v2.0 exam topics (PDF)](https://learningcontent.cisco.com/documents/marketing/exam-topics/200-301_CCNA_v2.0_Exam_Topics_PDF.pdf).

38. **A.** Snooping drops server messages (OFFER, ACK) on untrusted ports. B is wrong: DAI checks ARP, using snooping's table. C is wrong: PortFast only speeds up the port. D is wrong: pruning limits which VLANs cross a trunk. *PCCD-F Paper N, Domain 2 (CCNA 2: Switching and network access).* Read: [Cisco CCNA 200-301 v2.0 exam topics (PDF)](https://learningcontent.cisco.com/documents/marketing/exam-topics/200-301_CCNA_v2.0_Exam_Topics_PDF.pdf).

39. **C.** DAI checks each ARP against the snooping bindings and drops mismatches. A is wrong: ageing doesn't validate ARP. B is wrong: routes don't validate ARP. D is wrong: STP roles don't validate ARP. *PCCD-F Paper N, Domain 2 (CCNA 2: Switching and network access).* Read: [Cisco CCNA 200-301 v2.0 exam topics (PDF)](https://learningcontent.cisco.com/documents/marketing/exam-topics/200-301_CCNA_v2.0_Exam_Topics_PDF.pdf).

40. **C.** SAE (Simultaneous Authentication of Equals) protects against offline dictionary attacks. A is wrong: WPA2-PSK handshakes can be captured and guessed offline. B is wrong: WEP is broken. D is wrong: open networks don't encrypt at all. *PCCD-F Paper N, Domain 2 (CCNA 2: Switching and network access).* Read: [hostapd and IEEE 802.1X (wpa_supplicant project)](https://w1.fi/hostapd/).

41. **B.** Enterprise mode authenticates each user or device through RADIUS. A is wrong: a PSK is still shared by everyone. C is wrong: MACs are easy to copy. D is wrong: hidden SSIDs are still visible to scanners. *PCCD-F Paper N, Domain 2 (CCNA 2: Switching and network access).* Read: [FreeRADIUS documentation](https://www.freeradius.org/documentation/).

42. **D.** The supplicant (laptop) talks to the authenticator (switch or AP), which asks the authentication server (RADIUS). A is wrong: the laptop is the supplicant. B is wrong: RADIUS is the authentication server. C is wrong: DHCP isn't part of 802.1X. *PCCD-F Paper N, Domain 2 (CCNA 2: Switching and network access).* Read: [FreeRADIUS documentation](https://www.freeradius.org/documentation/).

43. **A.** The voice VLAN lets one access port carry tagged voice and untagged data. B is wrong: voice is tagged. C is wrong: a voice VLAN avoids a full trunk. D is wrong: it is the other way round. *PCCD-F Paper N, Domain 2 (CCNA 2: Switching and network access).* Read: [Cisco CCNA 200-301 v2.0 exam topics (PDF)](https://learningcontent.cisco.com/documents/marketing/exam-topics/200-301_CCNA_v2.0_Exam_Topics_PDF.pdf).

44. **A.** Pruning narrows which VLANs a trunk carries. B is wrong: pruning doesn't delete VLANs. C is wrong: it doesn't change the native VLAN. D is wrong: it doesn't block the trunk. *PCCD-F Paper N, Domain 2 (CCNA 2: Switching and network access).* Read: [Cisco CCNA 200-301 v2.0 exam topics (PDF)](https://learningcontent.cisco.com/documents/marketing/exam-topics/200-301_CCNA_v2.0_Exam_Topics_PDF.pdf).

45. **B.** It lists trunk ports, native VLAN, allowed and forwarding VLANs. A is wrong: show vlan brief lists access ports per VLAN. C is wrong: that shows layer 3 interface state. D is wrong: that shows only the root. *PCCD-F Paper N, Domain 2 (CCNA 2: Switching and network access).* Read: [Cisco CCNA 200-301 v2.0 exam topics (PDF)](https://learningcontent.cisco.com/documents/marketing/exam-topics/200-301_CCNA_v2.0_Exam_Topics_PDF.pdf).

46. **D.** Root Guard blocks a port that receives a better BPDU. A is wrong: BPDU Filter can create loops. B is wrong: PortFast on uplinks risks loops. C is wrong: no STP means loops. *PCCD-F Paper N, Domain 2 (CCNA 2: Switching and network access).* Read: [Cisco CCNA 200-301 v2.0 exam topics (PDF)](https://learningcontent.cisco.com/documents/marketing/exam-topics/200-301_CCNA_v2.0_Exam_Topics_PDF.pdf).

47. **D.** An AP mapping SSIDs to VLANs needs a trunk to carry them. A is wrong: the band isn't the problem. B is wrong: the MAC isn't the issue. C is wrong: clients already get addresses. *PCCD-F Paper N, Domain 2 (CCNA 2: Switching and network access).* Read: [Cisco CCNA 200-301 v2.0 exam topics (PDF)](https://learningcontent.cisco.com/documents/marketing/exam-topics/200-301_CCNA_v2.0_Exam_Topics_PDF.pdf).

48. **B.** A controller pushes config, channels and power to its APs. A is wrong: that is autonomous APs. C is wrong: controllers support both bands. D is wrong: APs still need a wired network. *PCCD-F Paper N, Domain 2 (CCNA 2: Switching and network access).* Read: [Cisco CCNA 200-301 v2.0 exam topics (PDF)](https://learningcontent.cisco.com/documents/marketing/exam-topics/200-301_CCNA_v2.0_Exam_Topics_PDF.pdf).

49. **C.** Double tagging works when the attacker's access VLAN equals the native VLAN. A is wrong: speed doesn't change. B is wrong: the limit stays. D is wrong: STP still runs. *PCCD-F Paper N, Domain 2 (CCNA 2: Switching and network access).* Read: [Cisco CCNA 200-301 v2.0 exam topics (PDF)](https://learningcontent.cisco.com/documents/marketing/exam-topics/200-301_CCNA_v2.0_Exam_Topics_PDF.pdf).

50. **B.** An err-disabled port stays down until reset or auto-recovered. A is wrong: the laptop can't re-enable the switch port. C is wrong: the VLAN doesn't clear the state. D is wrong: ARP isn't involved. *PCCD-F Paper N, Domain 2 (CCNA 2: Switching and network access).* Read: [Cisco CCNA 200-301 v2.0 exam topics (PDF)](https://learningcontent.cisco.com/documents/marketing/exam-topics/200-301_CCNA_v2.0_Exam_Topics_PDF.pdf).

51. **C.** In [110/30], 110 is the administrative distance and 30 the metric. A is wrong: 110 is the distance. B is wrong: OSPF uses cost, not hops. D is wrong: age is shown elsewhere. *PCCD-F Paper N, Domain 3 (CCNA 3: IP routing).* Read: [FRRouting user guide](https://docs.frrouting.org/en/latest/).

52. **B.** 0.0.0.0/0 matches everything and loses to any more specific route. A is wrong: that is a host route to the broadcast address. C is wrong: that is a host route to the next hop itself. D is wrong: this is an older classful command, not a default route to that hop. *PCCD-F Paper N, Domain 3 (CCNA 3: IP routing).* Read: [Cisco CCNA 200-301 v2.0 exam topics (PDF)](https://learningcontent.cisco.com/documents/marketing/exam-topics/200-301_CCNA_v2.0_Exam_Topics_PDF.pdf).

53. **C.** It must be higher than OSPF's 110 to stay hidden while OSPF works. A is wrong: 1 would beat OSPF. B is wrong: 90 is still lower than 110. D is wrong: equal distance gives unpredictable results. *PCCD-F Paper N, Domain 3 (CCNA 3: IP routing).* Read: [Cisco CCNA 200-301 v2.0 exam topics (PDF)](https://learningcontent.cisco.com/documents/marketing/exam-topics/200-301_CCNA_v2.0_Exam_Topics_PDF.pdf).

54. **B.** Order: manual, highest loopback, highest active interface address. A is wrong: MACs aren't used. C is wrong: it is the highest, not lowest. D is wrong: it isn't random. *PCCD-F Paper N, Domain 3 (CCNA 3: IP routing).* Read: [FRRouting: OSPFv2](https://docs.frrouting.org/en/latest/ospfd.html).

55. **D.** Database exchange fails when one side's packets are too large for the other. A is wrong: area mismatch stops them earlier. B is wrong: a subnet mismatch stops them earlier. C is wrong: timer mismatch stops them earlier. *PCCD-F Paper N, Domain 3 (CCNA 3: IP routing).* Read: [FRRouting: OSPFv2](https://docs.frrouting.org/en/latest/ospfd.html).

56. **D.** Point-to-point networks don't elect a DR. A is wrong: DRs are for multi-access links. B is wrong: DR and BDR are for multi-access links. C is wrong: elections are per segment, not per area. *PCCD-F Paper N, Domain 3 (CCNA 3: IP routing).* Read: [FRRouting: OSPFv2](https://docs.frrouting.org/en/latest/ospfd.html).

57. **C.** OSPF does equal-cost multipath by default. A is wrong: it keeps both. B is wrong: next-hop address isn't a tie-breaker for installation. D is wrong: nothing is shut down. *PCCD-F Paper N, Domain 3 (CCNA 3: IP routing).* Read: [FRRouting: OSPFv2](https://docs.frrouting.org/en/latest/ospfd.html).

58. **A.** VRRP is an IETF standard; HSRP and GLBP are Cisco protocols. B is wrong: HSRP is Cisco. C is wrong: GLBP is Cisco. D is wrong: CDP isn't an FHRP. *PCCD-F Paper N, Domain 3 (CCNA 3: IP routing).* Read: [FRRouting: VRRP](https://docs.frrouting.org/en/latest/vrrp.html).

59. **B.** FHRPs move the virtual address so hosts don't notice. A is wrong: no renewal is needed. C is wrong: hosts keep using the virtual IP. D is wrong: that is what FHRPs prevent. *PCCD-F Paper N, Domain 3 (CCNA 3: IP routing).* Read: [FRRouting: VRRP](https://docs.frrouting.org/en/latest/vrrp.html).

60. **A.** The longest matching prefix wins before anything else. B is wrong: /24 is less specific than /28. C is wrong: /16 is least specific. D is wrong: metrics only compare routes from one protocol to one prefix. *PCCD-F Paper N, Domain 3 (CCNA 3: IP routing).* Read: [Cisco CCNA 200-301 v2.0 exam topics (PDF)](https://learningcontent.cisco.com/documents/marketing/exam-topics/200-301_CCNA_v2.0_Exam_Topics_PDF.pdf).

61. **A.** A link-local next hop needs the exit interface, because fe80 addresses exist on every link. B is wrong: without the interface the router can't tell which link. C is wrong: ip route is for IPv4. D is wrong: the order is reversed. *PCCD-F Paper N, Domain 3 (CCNA 3: IP routing).* Read: [Cisco CCNA 200-301 v2.0 exam topics (PDF)](https://learningcontent.cisco.com/documents/marketing/exam-topics/200-301_CCNA_v2.0_Exam_Topics_PDF.pdf).

62. **B.** Internal EIGRP is 90; external is 170. A is wrong: that is OSPF. C is wrong: that is RIP. D is wrong: that is external EIGRP. *PCCD-F Paper N, Domain 3 (CCNA 3: IP routing).* Read: [Cisco CCNA 200-301 v2.0 exam topics (PDF)](https://learningcontent.cisco.com/documents/marketing/exam-topics/200-301_CCNA_v2.0_Exam_Topics_PDF.pdf).

63. **D.** Routers drop unroutable packets. A is wrong: routers don't flood. B is wrong: they don't reflect packets. C is wrong: they don't buffer waiting for routes. *PCCD-F Paper N, Domain 3 (CCNA 3: IP routing).* Read: [Cisco CCNA 200-301 v2.0 exam topics (PDF)](https://learningcontent.cisco.com/documents/marketing/exam-topics/200-301_CCNA_v2.0_Exam_Topics_PDF.pdf).

64. **B.** Eight /24s make a /21, and 32 is a multiple of 8. A is wrong: a /22 covers only four. C is wrong: a /20 covers sixteen. D is wrong: a /16 covers far more than eight. *PCCD-F Paper N, Domain 3 (CCNA 3: IP routing).* Read: [Cisco CCNA 200-301 v2.0 exam topics (PDF)](https://learningcontent.cisco.com/documents/marketing/exam-topics/200-301_CCNA_v2.0_Exam_Topics_PDF.pdf).

65. **B.** Hellos are sent on a timer to find and keep neighbours. A is wrong: LSUs carry link states. C is wrong: LSAcks acknowledge LSUs. D is wrong: DBDs summarise the database during exchange. *PCCD-F Paper N, Domain 3 (CCNA 3: IP routing).* Read: [FRRouting: OSPFv2](https://docs.frrouting.org/en/latest/ospfd.html).

66. **D.** The asterisk marks the candidate default. A is wrong: a down route isn't installed. B is wrong: S means static. C is wrong: it isn't a timestamp. *PCCD-F Paper N, Domain 3 (CCNA 3: IP routing).* Read: [Cisco CCNA 200-301 v2.0 exam topics (PDF)](https://learningcontent.cisco.com/documents/marketing/exam-topics/200-301_CCNA_v2.0_Exam_Topics_PDF.pdf).

67. **D.** Passive interfaces send no hellos, so nobody on the LAN can form an adjacency. A is wrong: the network is still advertised. B is wrong: passive has nothing to do with the backbone. C is wrong: DHCP isn't affected. *PCCD-F Paper N, Domain 3 (CCNA 3: IP routing).* Read: [FRRouting: OSPFv2](https://docs.frrouting.org/en/latest/ospfd.html).

68. **B.** Area 0 is the backbone. A is wrong: area 1 is an ordinary area. C is wrong: size doesn't matter. D is wrong: DRs are per segment. *PCCD-F Paper N, Domain 3 (CCNA 3: IP routing).* Read: [FRRouting: OSPFv2](https://docs.frrouting.org/en/latest/ospfd.html).

69. **C.** A /32 matches exactly one address. A is wrong: a /24 is a whole subnet. B is wrong: /0 is the default route. D is wrong: /31 is a two-address point-to-point link. *PCCD-F Paper N, Domain 3 (CCNA 3: IP routing).* Read: [Cisco CCNA 200-301 v2.0 exam topics (PDF)](https://learningcontent.cisco.com/documents/marketing/exam-topics/200-301_CCNA_v2.0_Exam_Topics_PDF.pdf).

70. **A.** Repeating hops mean the packet is bouncing between routers. B is wrong: a firewall shows as stars. C is wrong: DNS isn't used for hops by address. D is wrong: duplex doesn't cause repeating hops. *PCCD-F Paper N, Domain 3 (CCNA 3: IP routing).* Read: [Cisco CCNA 200-301 v2.0 exam topics (PDF)](https://learningcontent.cisco.com/documents/marketing/exam-topics/200-301_CCNA_v2.0_Exam_Topics_PDF.pdf).

71. **A.** Port address translation keeps sessions apart by port number. B is wrong: static NAT maps one inside address to one outside. C is wrong: dynamic NAT needs one public address per active user. D is wrong: NAT64 translates between IPv6 and IPv4. *PCCD-F Paper N, Domain 4 (CCNA 4: Network services and security).* Read: [Cisco CCNA 200-301 v2.0 exam topics (PDF)](https://learningcontent.cisco.com/documents/marketing/exam-topics/200-301_CCNA_v2.0_Exam_Topics_PDF.pdf).

72. **D.** A fixed one-to-one mapping lets outside users start connections. A is wrong: PAT doesn't let outside start connections by default. B is wrong: dynamic mappings change. C is wrong: private addresses don't route on the internet. *PCCD-F Paper N, Domain 4 (CCNA 4: Network services and security).* Read: [Cisco CCNA 200-301 v2.0 exam topics (PDF)](https://learningcontent.cisco.com/documents/marketing/exam-topics/200-301_CCNA_v2.0_Exam_Topics_PDF.pdf).

73. **B.** Inside local is private; inside global is how outside sees it. A is wrong: that is inside local. C is wrong: that is outside global. D is wrong: loopbacks aren't part of the terms. *PCCD-F Paper N, Domain 4 (CCNA 4: Network services and security).* Read: [Cisco CCNA 200-301 v2.0 exam topics (PDF)](https://learningcontent.cisco.com/documents/marketing/exam-topics/200-301_CCNA_v2.0_Exam_Topics_PDF.pdf).

74. **C.** DORA: Discover, Offer, Request, Ack. A is wrong: the server sends OFFER. B is wrong: REQUEST comes third. D is wrong: the server sends ACK last. *PCCD-F Paper N, Domain 4 (CCNA 4: Network services and security).* Read: [dnsmasq manual](https://thekelleys.org.uk/dnsmasq/docs/dnsmasq-man.html).

75. **B.** Routers don't forward broadcasts; a relay turns them into unicast to the server. A is wrong: broadcasts aren't routed. C is wrong: NAT doesn't relay DHCP. D is wrong: DHCP uses UDP. *PCCD-F Paper N, Domain 4 (CCNA 4: Network services and security).* Read: [dnsmasq manual](https://thekelleys.org.uk/dnsmasq/docs/dnsmasq-man.html).

76. **C.** Without synchronised clocks, an incident timeline is guesswork. A is wrong: NTP doesn't encrypt. B is wrong: size doesn't change. D is wrong: DNS isn't affected. *PCCD-F Paper N, Domain 4 (CCNA 4: Network services and security).* Read: [chrony documentation](https://chrony-project.org/documentation.html).

77. **A.** Lower numbers are more severe: 0 emergency to 7 debug. B is wrong: 5 is less severe. C is wrong: they differ. D is wrong: facility doesn't change severity. *PCCD-F Paper N, Domain 4 (CCNA 4: Network services and security).* Read: [Cisco CCNA 200-301 v2.0 exam topics (PDF)](https://learningcontent.cisco.com/documents/marketing/exam-topics/200-301_CCNA_v2.0_Exam_Topics_PDF.pdf).

78. **A.** v3 adds users, authentication and privacy. B is wrong: v1 uses plain community strings. C is wrong: v2c too. D is wrong: community strings are not encryption. *PCCD-F Paper N, Domain 4 (CCNA 4: Network services and security).* Read: [Cisco CCNA 200-301 v2.0 exam topics (PDF)](https://learningcontent.cisco.com/documents/marketing/exam-topics/200-301_CCNA_v2.0_Exam_Topics_PDF.pdf).

79. **B.** Standard ACLs match only source, so placing them near the source would block that branch from everything. A is wrong: that blocks too much. C is wrong: that blocks traffic you need. D is wrong: VLAN 1 isn't the path. *PCCD-F Paper N, Domain 4 (CCNA 4: Network services and security).* Read: [Cisco CCNA 200-301 v2.0 exam topics (PDF)](https://learningcontent.cisco.com/documents/marketing/exam-topics/200-301_CCNA_v2.0_Exam_Topics_PDF.pdf).

80. **C.** Every ACL ends with an implicit deny any. A is wrong: unlisted traffic is denied. B is wrong: it isn't allowed. D is wrong: ACLs don't route. *PCCD-F Paper N, Domain 4 (CCNA 4: Network services and security).* Read: [nftables wiki](https://wiki.nftables.org/wiki-nftables/index.php/Main_Page).

81. **A.** Wildcards are the inverse of the mask. B is wrong: that is the subnet mask. C is wrong: that matches a /16. D is wrong: that matches one host. *PCCD-F Paper N, Domain 4 (CCNA 4: Network services and security).* Read: [Cisco CCNA 200-301 v2.0 exam topics (PDF)](https://learningcontent.cisco.com/documents/marketing/exam-topics/200-301_CCNA_v2.0_Exam_Topics_PDF.pdf).

82. **C.** SSH encrypts the session; Telnet sends passwords in clear. A is wrong: passwords still travel in clear. B is wrong: HTTP is clear text. D is wrong: v1 has no encryption. *PCCD-F Paper N, Domain 4 (CCNA 4: Network services and security).* Read: [Cisco CCNA 200-301 v2.0 exam topics (PDF)](https://learningcontent.cisco.com/documents/marketing/exam-topics/200-301_CCNA_v2.0_Exam_Topics_PDF.pdf).

83. **A.** enable secret is hashed; enable password is clear or weakly encoded. B is wrong: it isn't transport. C is wrong: it doesn't expire. D is wrong: it doesn't lock ports. *PCCD-F Paper N, Domain 4 (CCNA 4: Network services and security).* Read: [Cisco CCNA 200-301 v2.0 exam topics (PDF)](https://learningcontent.cisco.com/documents/marketing/exam-topics/200-301_CCNA_v2.0_Exam_Topics_PDF.pdf).

84. **A.** TACACS+ encrypts the full body and supports per-command authorisation. B is wrong: RADIUS encrypts only the password. C is wrong: LDAP is a directory protocol. D is wrong: Kerberos is ticket-based authentication. *PCCD-F Paper N, Domain 4 (CCNA 4: Network services and security).* Read: [Cisco CCNA 200-301 v2.0 exam topics (PDF)](https://learningcontent.cisco.com/documents/marketing/exam-topics/200-301_CCNA_v2.0_Exam_Topics_PDF.pdf).

85. **C.** IPsec encrypts and authenticates traffic between sites. A is wrong: trunks don't cross the internet. B is wrong: NAT doesn't encrypt. D is wrong: plain GRE is not private. *PCCD-F Paper N, Domain 4 (CCNA 4: Network services and security).* Read: [strongSwan documentation](https://docs.strongswan.org/docs/latest/index.html).

86. **D.** Vulnerability = weakness; threat = potential cause of harm; exploit = how it is used. A is wrong: the order is wrong. B is wrong: those are management terms. C is wrong: those are outcomes. *PCCD-F Paper N, Domain 4 (CCNA 4: Network services and security).* Read: [Cisco CCNA 200-301 v2.0 exam topics (PDF)](https://learningcontent.cisco.com/documents/marketing/exam-topics/200-301_CCNA_v2.0_Exam_Topics_PDF.pdf).

87. **C.** Social engineering by phone call is vishing. A is wrong: tailgating is following someone through a door. B is wrong: that is by email. D is wrong: that is watching over someone's shoulder. *PCCD-F Paper N, Domain 4 (CCNA 4: Network services and security).* Read: [OWASP Multifactor Authentication Cheat Sheet](https://cheatsheetseries.owasp.org/cheatsheets/Multifactor_Authentication_Cheat_Sheet.html).

88. **C.** Routine forced changes lead to weaker, predictable passwords. A is wrong: NIST recommends breach checks. B is wrong: it recommends long passphrases. D is wrong: it recommends MFA. *PCCD-F Paper N, Domain 4 (CCNA 4: Network services and security).* Read: [NIST SP 800-63B: authentication](https://pages.nist.gov/800-63-4/sp800-63b.html).

89. **A.** AAAA holds IPv6 addresses; A holds IPv4. B is wrong: A is IPv4. C is wrong: MX names mail servers. D is wrong: PTR is reverse lookup. *PCCD-F Paper N, Domain 4 (CCNA 4: Network services and security).* Read: [dnsmasq manual](https://thekelleys.org.uk/dnsmasq/docs/dnsmasq-man.html).

90. **C.** Expedited Forwarding asks for low-latency queuing. A is wrong: QoS doesn't encrypt. B is wrong: VLANs are layer 2. D is wrong: marking doesn't compress. *PCCD-F Paper N, Domain 4 (CCNA 4: Network services and security).* Read: [Cisco CCNA 200-301 v2.0 exam topics (PDF)](https://learningcontent.cisco.com/documents/marketing/exam-topics/200-301_CCNA_v2.0_Exam_Topics_PDF.pdf).

91. **D.** Validate, stage, verify and roll back: the agent proposes, the checks and the person decide. A is wrong: one mistake would hit every branch. B is wrong: no record means no audit. C is wrong: unsaved changes and no checks are risky. *PCCD-F Paper N, Domain 5 (CCNA 5: AI, and network operations and management).* Read: [Batfish documentation](https://batfish.readthedocs.io/en/latest/).

92. **B.** Northbound faces apps; southbound faces devices. A is wrong: that is southbound. C is wrong: that is the data plane. D is wrong: that is NTP. *PCCD-F Paper N, Domain 5 (CCNA 5: AI, and network operations and management).* Read: [Cisco CCNA 200-301 v2.0 exam topics (PDF)](https://learningcontent.cisco.com/documents/marketing/exam-topics/200-301_CCNA_v2.0_Exam_Topics_PDF.pdf).

93. **A.** The control plane runs routing protocols and builds tables; the data plane forwards. B is wrong: the data plane forwards. C is wrong: the management plane is how admins reach it. D is wrong: that isn't a plane. *PCCD-F Paper N, Domain 5 (CCNA 5: AI, and network operations and management).* Read: [Cisco CCNA 200-301 v2.0 exam topics (PDF)](https://learningcontent.cisco.com/documents/marketing/exam-topics/200-301_CCNA_v2.0_Exam_Topics_PDF.pdf).

94. **D.** 401 means missing or bad credentials. A is wrong: that is 404. B is wrong: that is 5xx. C is wrong: that is 2xx. *PCCD-F Paper N, Domain 5 (CCNA 5: AI, and network operations and management).* Read: [NetBox documentation](https://netboxlabs.com/docs/netbox/).

95. **C.** GET reads; the others create, delete or change. A is wrong: POST creates. B is wrong: DELETE removes. D is wrong: PATCH changes. *PCCD-F Paper N, Domain 5 (CCNA 5: AI, and network operations and management).* Read: [NetBox documentation](https://netboxlabs.com/docs/netbox/).

96. **D.** Intent in one place lets you generate and verify. A is wrong: it doesn't route. B is wrong: speed isn't the point. C is wrong: a source of truth shouldn't hand the AI secrets. *PCCD-F Paper N, Domain 5 (CCNA 5: AI, and network operations and management).* Read: [NetBox documentation](https://netboxlabs.com/docs/netbox/).

97. **D.** JSON objects are key-value pairs in braces. A is wrong: CSV is rows and columns. B is wrong: syslog is a log line format. C is wrong: NetFlow is binary. *PCCD-F Paper N, Domain 5 (CCNA 5: AI, and network operations and management).* Read: [Cisco CCNA 200-301 v2.0 exam topics (PDF)](https://learningcontent.cisco.com/documents/marketing/exam-topics/200-301_CCNA_v2.0_Exam_Topics_PDF.pdf).

98. **C.** Evidence beats an AI summary; check what the agent actually read. A is wrong: the counters are evidence. B is wrong: rebooting hides the fault. D is wrong: repeating asks doesn't verify. *PCCD-F Paper N, Domain 5 (CCNA 5: AI, and network operations and management).* Read: [Cisco CCNA 200-301 v2.0 exam topics (PDF)](https://learningcontent.cisco.com/documents/marketing/exam-topics/200-301_CCNA_v2.0_Exam_Topics_PDF.pdf).

99. **B.** Configuration as code is repeatable and reviewable. A is wrong: they need access. C is wrong: changes still need testing. D is wrong: they support many vendors. *PCCD-F Paper N, Domain 5 (CCNA 5: AI, and network operations and management).* Read: [Cisco CCNA 200-301 v2.0 exam topics (PDF)](https://learningcontent.cisco.com/documents/marketing/exam-topics/200-301_CCNA_v2.0_Exam_Topics_PDF.pdf).

100. **B.** Intent is translated into config and continuously verified. A is wrong: that is manual config. C is wrong: not about wireless. D is wrong: that is the opposite. *PCCD-F Paper N, Domain 5 (CCNA 5: AI, and network operations and management).* Read: [Cisco CCNA 200-301 v2.0 exam topics (PDF)](https://learningcontent.cisco.com/documents/marketing/exam-topics/200-301_CCNA_v2.0_Exam_Topics_PDF.pdf).

## Questions by domain

| Domain | Questions | Minimum for the readiness gate (60%) |
| --- | --- | --- |
| 1. Network infrastructure and connectivity | 25 | 15 |
| 2. Switching and network access | 25 | 15 |
| 3. IP routing | 20 | 12 |
| 4. Network services and security | 20 | 12 |
| 5. AI, and network operations and management | 10 | 6 |
| **Total** | **100** | **80 (80%)** |

The readiness gate (step 36): both mocks of this paper at 80% or better, and no domain below 60% in either. The exam itself passes at 75% with no domain below 60%.
