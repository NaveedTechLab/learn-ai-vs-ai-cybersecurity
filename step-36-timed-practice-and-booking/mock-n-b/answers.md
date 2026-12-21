# PCCD-F Paper N, Mock B: answers

Claude wrote these questions; an expert check of the keys is still owed. Report a key you think is wrong as an issue in the bootcamp repo.

1. **D.** RFC 3021 lets a /31 use both addresses on a point-to-point link. A is wrong: a /30 works but wastes two addresses. B is wrong: a /29 wastes six. C is wrong: a /32 is a single host. *PCCD-F Paper N, Domain 1 (CCNA 1: Network infrastructure and connectivity).* Read: [Cisco CCNA 200-301 v2.0 exam topics (PDF)](https://learningcontent.cisco.com/documents/marketing/exam-topics/200-301_CCNA_v2.0_Exam_Topics_PDF.pdf).

2. **B.** A /20 moves in blocks of 16 in the third octet; 75 sits in the block that starts at 64. A is wrong: that is the /24. C is wrong: that is the /21 block. D is wrong: that block ends at 63. *PCCD-F Paper N, Domain 1 (CCNA 1: Network infrastructure and connectivity).* Read: [Cisco CCNA 200-301 v2.0 exam topics (PDF)](https://learningcontent.cisco.com/documents/marketing/exam-topics/200-301_CCNA_v2.0_Exam_Topics_PDF.pdf).

3. **A.** 512 addresses minus network and broadcast. B is wrong: it forgets the two reserved addresses. C is wrong: that is a /24. D is wrong: that is a /22. *PCCD-F Paper N, Domain 1 (CCNA 1: Network infrastructure and connectivity).* Read: [Cisco CCNA 200-301 v2.0 exam topics (PDF)](https://learningcontent.cisco.com/documents/marketing/exam-topics/200-301_CCNA_v2.0_Exam_Topics_PDF.pdf).

4. **D.** 100 needs a /25, 50 needs a /26 (62 usable), 20 needs a /27. A is wrong: the /25 goes to the 100-host subnet. B is wrong: a /27 holds only 30. C is wrong: a /24 is the whole block. *PCCD-F Paper N, Domain 1 (CCNA 1: Network infrastructure and connectivity).* Read: [Cisco CCNA 200-301 v2.0 exam topics (PDF)](https://learningcontent.cisco.com/documents/marketing/exam-topics/200-301_CCNA_v2.0_Exam_Topics_PDF.pdf).

5. **C.** Global unicast addresses start with 2 or 3. A is wrong: that is unique local. B is wrong: that is link-local. D is wrong: that is multicast. *PCCD-F Paper N, Domain 1 (CCNA 1: Network infrastructure and connectivity).* Read: [Cisco CCNA 200-301 v2.0 exam topics (PDF)](https://learningcontent.cisco.com/documents/marketing/exam-topics/200-301_CCNA_v2.0_Exam_Topics_PDF.pdf).

6. **A.** IPv6 has no broadcast; NDP uses multicast to find neighbours. B is wrong: DHCPv6 assigns addresses. C is wrong: RARP is an old IPv4 protocol. D is wrong: IPv6 has no broadcast. *PCCD-F Paper N, Domain 1 (CCNA 1: Network infrastructure and connectivity).* Read: [Cisco CCNA 200-301 v2.0 exam topics (PDF)](https://learningcontent.cisco.com/documents/marketing/exam-topics/200-301_CCNA_v2.0_Exam_Topics_PDF.pdf).

7. **C.** SLAAC uses the router advertisement's prefix. A is wrong: stateful DHCPv6 hands out the address itself. B is wrong: APIPA is IPv4. D is wrong: NAT64 translates protocols. *PCCD-F Paper N, Domain 1 (CCNA 1: Network infrastructure and connectivity).* Read: [Cisco CCNA 200-301 v2.0 exam topics (PDF)](https://learningcontent.cisco.com/documents/marketing/exam-topics/200-301_CCNA_v2.0_Exam_Topics_PDF.pdf).

8. **A.** Normal queries use UDP 53; large answers and zone transfers use TCP 53. B is wrong: 25 is SMTP. C is wrong: 67 is the DHCP server. D is wrong: 443 is HTTPS. *PCCD-F Paper N, Domain 1 (CCNA 1: Network infrastructure and connectivity).* Read: [Cisco CCNA 200-301 v2.0 exam topics (PDF)](https://learningcontent.cisco.com/documents/marketing/exam-topics/200-301_CCNA_v2.0_Exam_Topics_PDF.pdf).

9. **D.** A zero window pauses the sender until the receiver has room. A is wrong: FIN closes. B is wrong: it doesn't ask for a resend. C is wrong: it isn't a protocol switch. *PCCD-F Paper N, Domain 1 (CCNA 1: Network infrastructure and connectivity).* Read: [tshark manual](https://www.wireshark.org/docs/man-pages/tshark.html).

10. **D.** A hub repeats bits to every port. A is wrong: a switch reads MACs at layer 2. B is wrong: a router reads IP at layer 3. C is wrong: a firewall reads layer 3 and up. *PCCD-F Paper N, Domain 1 (CCNA 1: Network infrastructure and connectivity).* Read: [Cisco CCNA 200-301 v2.0 exam topics (PDF)](https://learningcontent.cisco.com/documents/marketing/exam-topics/200-301_CCNA_v2.0_Exam_Topics_PDF.pdf).

11. **A.** Two-tier designs collapse core and distribution. B is wrong: access is still there. C is wrong: three-tier routes at distribution and core. D is wrong: it isn't wireless-only. *PCCD-F Paper N, Domain 1 (CCNA 1: Network infrastructure and connectivity).* Read: [Cisco CCNA 200-301 v2.0 exam topics (PDF)](https://learningcontent.cisco.com/documents/marketing/exam-topics/200-301_CCNA_v2.0_Exam_Topics_PDF.pdf).

12. **A.** In IaaS the customer manages from the OS up. B is wrong: that is SaaS. C is wrong: that is on-premises. D is wrong: that is a storage service only. *PCCD-F Paper N, Domain 1 (CCNA 1: Network infrastructure and connectivity).* Read: [Cisco CCNA 200-301 v2.0 exam topics (PDF)](https://learningcontent.cisco.com/documents/marketing/exam-topics/200-301_CCNA_v2.0_Exam_Topics_PDF.pdf).

13. **C.** VMs include a guest OS; containers share the kernel. A is wrong: that is VMs. B is wrong: they share hosts. D is wrong: they can have interfaces, as the lab shows. *PCCD-F Paper N, Domain 1 (CCNA 1: Network infrastructure and connectivity).* Read: [containerlab documentation](https://containerlab.dev/).

14. **C.** Bonding joins channels for speed but reduces how many fit. A is wrong: power doesn't widen channels. B is wrong: hidden SSIDs change nothing here. D is wrong: WPA3 is security. *PCCD-F Paper N, Domain 1 (CCNA 1: Network infrastructure and connectivity).* Read: [Cisco CCNA 200-301 v2.0 exam topics (PDF)](https://learningcontent.cisco.com/documents/marketing/exam-topics/200-301_CCNA_v2.0_Exam_Topics_PDF.pdf).

15. **C.** Closer to 0 dBm is stronger; -85 is weak. A is wrong: -85 is weak. B is wrong: RSSI is signal, not load. D is wrong: nothing says the channel is clean. *PCCD-F Paper N, Domain 1 (CCNA 1: Network infrastructure and connectivity).* Read: [Cisco CCNA 200-301 v2.0 exam topics (PDF)](https://learningcontent.cisco.com/documents/marketing/exam-topics/200-301_CCNA_v2.0_Exam_Topics_PDF.pdf).

16. **A.** CRC errors mean frames arrived corrupted. B is wrong: output drops mean congestion. C is wrong: giants may be expected with jumbo frames. D is wrong: broadcasts are normal traffic. *PCCD-F Paper N, Domain 1 (CCNA 1: Network infrastructure and connectivity).* Read: [Cisco CCNA 200-301 v2.0 exam topics (PDF)](https://learningcontent.cisco.com/documents/marketing/exam-topics/200-301_CCNA_v2.0_Exam_Topics_PDF.pdf).

17. **C.** The OUI identifies the vendor. A is wrong: that is IPv4. B is wrong: that is IPv6. D is wrong: that is a hostname. *PCCD-F Paper N, Domain 1 (CCNA 1: Network infrastructure and connectivity).* Read: [Cisco CCNA 200-301 v2.0 exam topics (PDF)](https://learningcontent.cisco.com/documents/marketing/exam-topics/200-301_CCNA_v2.0_Exam_Topics_PDF.pdf).

18. **B.** ip addr lists interface addresses. A is wrong: nslookup queries DNS. C is wrong: ping tests reachability. D is wrong: route print is Windows. *PCCD-F Paper N, Domain 1 (CCNA 1: Network infrastructure and connectivity).* Read: [Cisco CCNA 200-301 v2.0 exam topics (PDF)](https://learningcontent.cisco.com/documents/marketing/exam-topics/200-301_CCNA_v2.0_Exam_Topics_PDF.pdf).

19. **D.** Stateful inspection remembers sessions. A is wrong: firewalls work at layer 3 and up. B is wrong: it is the other way round. C is wrong: firewalls filter by port. *PCCD-F Paper N, Domain 1 (CCNA 1: Network infrastructure and connectivity).* Read: [nftables wiki](https://wiki.nftables.org/wiki-nftables/index.php/Main_Page).

20. **A.** 224.0.0.0/4 is multicast; 224.0.0.5 is all OSPF routers. B is wrong: it isn't in RFC 1918. C is wrong: broadcast ends in all ones. D is wrong: loopback is 127/8. *PCCD-F Paper N, Domain 1 (CCNA 1: Network infrastructure and connectivity).* Read: [Cisco CCNA 200-301 v2.0 exam topics (PDF)](https://learningcontent.cisco.com/documents/marketing/exam-topics/200-301_CCNA_v2.0_Exam_Topics_PDF.pdf).

21. **C.** Duplicate IPs confuse ARP. A is wrong: they conflict. B is wrong: switches don't check IPs by default. D is wrong: DNS isn't affected network-wide. *PCCD-F Paper N, Domain 1 (CCNA 1: Network infrastructure and connectivity).* Read: [Cisco CCNA 200-301 v2.0 exam topics (PDF)](https://learningcontent.cisco.com/documents/marketing/exam-topics/200-301_CCNA_v2.0_Exam_Topics_PDF.pdf).

22. **A.** Windowing improves throughput. B is wrong: that is stop-and-wait. C is wrong: ports don't change. D is wrong: TCP doesn't encrypt. *PCCD-F Paper N, Domain 1 (CCNA 1: Network infrastructure and connectivity).* Read: [Cisco CCNA 200-301 v2.0 exam topics (PDF)](https://learningcontent.cisco.com/documents/marketing/exam-topics/200-301_CCNA_v2.0_Exam_Topics_PDF.pdf).

23. **C.** Loopbacks are stable IDs for routing and management. A is wrong: it is virtual. B is wrong: it accepts traffic. D is wrong: the console is separate. *PCCD-F Paper N, Domain 1 (CCNA 1: Network infrastructure and connectivity).* Read: [Cisco CCNA 200-301 v2.0 exam topics (PDF)](https://learningcontent.cisco.com/documents/marketing/exam-topics/200-301_CCNA_v2.0_Exam_Topics_PDF.pdf).

24. **A.** Single-mode carries light far; multimode suits shorter runs. B is wrong: that is usually copper or multimode. C is wrong: fibre carries no power. D is wrong: that is copper. *PCCD-F Paper N, Domain 1 (CCNA 1: Network infrastructure and connectivity).* Read: [Cisco CCNA 200-301 v2.0 exam topics (PDF)](https://learningcontent.cisco.com/documents/marketing/exam-topics/200-301_CCNA_v2.0_Exam_Topics_PDF.pdf).

25. **A.** TTL bounds a packet's life. B is wrong: it doesn't encrypt. C is wrong: it doesn't detect duplicates. D is wrong: size is MTU. *PCCD-F Paper N, Domain 1 (CCNA 1: Network infrastructure and connectivity).* Read: [Cisco CCNA 200-301 v2.0 exam topics (PDF)](https://learningcontent.cisco.com/documents/marketing/exam-topics/200-301_CCNA_v2.0_Exam_Topics_PDF.pdf).

26. **B.** VLANs are created in vlan config mode and named there. A is wrong: that creates an SVI. C is wrong: ports use numbers, not names. D is wrong: not a current command. *PCCD-F Paper N, Domain 2 (CCNA 2: Switching and network access).* Read: [Cisco CCNA 200-301 v2.0 exam topics (PDF)](https://learningcontent.cisco.com/documents/marketing/exam-topics/200-301_CCNA_v2.0_Exam_Topics_PDF.pdf).

27. **D.** show vlan brief gives VLAN IDs, names, status and access ports. A is wrong: that lists trunks only. B is wrong: that counts learned MACs. C is wrong: that is the routing table. *PCCD-F Paper N, Domain 2 (CCNA 2: Switching and network access).* Read: [Cisco CCNA 200-301 v2.0 exam topics (PDF)](https://learningcontent.cisco.com/documents/marketing/exam-topics/200-301_CCNA_v2.0_Exam_Topics_PDF.pdf).

28. **C.** One trunk to the router, one sub-interface per VLAN. A is wrong: hubs don't route. B is wrong: layer 2 doesn't route. D is wrong: a WLC manages APs. *PCCD-F Paper N, Domain 2 (CCNA 2: Switching and network access).* Read: [Cisco CCNA 200-301 v2.0 exam topics (PDF)](https://learningcontent.cisco.com/documents/marketing/exam-topics/200-301_CCNA_v2.0_Exam_Topics_PDF.pdf).

29. **C.** SVIs are the switch's virtual routed interfaces. A is wrong: trunks carry VLANs. B is wrong: access ports don't route. D is wrong: console is management. *PCCD-F Paper N, Domain 2 (CCNA 2: Switching and network access).* Read: [Cisco CCNA 200-301 v2.0 exam topics (PDF)](https://learningcontent.cisco.com/documents/marketing/exam-topics/200-301_CCNA_v2.0_Exam_Topics_PDF.pdf).

30. **D.** Ports on the active tree forward. A is wrong: discarding is for blocked ports. B is wrong: learning is temporary. C is wrong: blocking is the older term for discarding. *PCCD-F Paper N, Domain 2 (CCNA 2: Switching and network access).* Read: [Cisco CCNA 200-301 v2.0 exam topics (PDF)](https://learningcontent.cisco.com/documents/marketing/exam-topics/200-301_CCNA_v2.0_Exam_Topics_PDF.pdf).

31. **A.** Ethernet frames have no TTL, so loops never end without STP. B is wrong: routing is layer 3. C is wrong: STP doesn't encrypt. D is wrong: that is DHCP. *PCCD-F Paper N, Domain 2 (CCNA 2: Switching and network access).* Read: [Cisco CCNA 200-301 v2.0 exam topics (PDF)](https://learningcontent.cisco.com/documents/marketing/exam-topics/200-301_CCNA_v2.0_Exam_Topics_PDF.pdf).

32. **B.** Priority is the setting you control. A is wrong: MACs aren't something you choose. C is wrong: that risks loops. D is wrong: cables don't change the election. *PCCD-F Paper N, Domain 2 (CCNA 2: Switching and network access).* Read: [Cisco CCNA 200-301 v2.0 exam topics (PDF)](https://learningcontent.cisco.com/documents/marketing/exam-topics/200-301_CCNA_v2.0_Exam_Topics_PDF.pdf).

33. **D.** Members must agree on settings. A is wrong: more ports don't fix a mismatch. B is wrong: BPDU Guard would err-disable it. C is wrong: hostnames don't matter. *PCCD-F Paper N, Domain 2 (CCNA 2: Switching and network access).* Read: [Cisco CCNA 200-301 v2.0 exam topics (PDF)](https://learningcontent.cisco.com/documents/marketing/exam-topics/200-301_CCNA_v2.0_Exam_Topics_PDF.pdf).

34. **B.** PAgP is Cisco's bundling protocol. A is wrong: DTP negotiates trunking. C is wrong: VTP shares VLANs. D is wrong: STP prevents loops. *PCCD-F Paper N, Domain 2 (CCNA 2: Switching and network access).* Read: [Cisco CCNA 200-301 v2.0 exam topics (PDF)](https://learningcontent.cisco.com/documents/marketing/exam-topics/200-301_CCNA_v2.0_Exam_Topics_PDF.pdf).

35. **A.** Discovery protocols leak details on untrusted ports. B is wrong: the ISP doesn't need it. C is wrong: it only leaks more. D is wrong: CDP doesn't route. *PCCD-F Paper N, Domain 2 (CCNA 2: Switching and network access).* Read: [Cisco CCNA 200-301 v2.0 exam topics (PDF)](https://learningcontent.cisco.com/documents/marketing/exam-topics/200-301_CCNA_v2.0_Exam_Topics_PDF.pdf).

36. **C.** Autonomous APs hold their own configuration. A is wrong: that is a lightweight AP. B is wrong: they can serve several. D is wrong: they serve clients. *PCCD-F Paper N, Domain 2 (CCNA 2: Switching and network access).* Read: [Cisco CCNA 200-301 v2.0 exam topics (PDF)](https://learningcontent.cisco.com/documents/marketing/exam-topics/200-301_CCNA_v2.0_Exam_Topics_PDF.pdf).

37. **A.** Dynamic interfaces map WLANs to VLANs. B is wrong: the service port is out-of-band management. C is wrong: the redundancy port is for HA. D is wrong: the virtual interface is for things like web auth. *PCCD-F Paper N, Domain 2 (CCNA 2: Switching and network access).* Read: [Cisco CCNA 200-301 v2.0 exam topics (PDF)](https://learningcontent.cisco.com/documents/marketing/exam-topics/200-301_CCNA_v2.0_Exam_Topics_PDF.pdf).

38. **B.** Isolation needs a policy at the point where the VLAN is routed. A is wrong: the passphrase doesn't limit where traffic goes. C is wrong: hidden SSIDs don't isolate. D is wrong: channels don't isolate. *PCCD-F Paper N, Domain 2 (CCNA 2: Switching and network access).* Read: [Cisco CCNA 200-301 v2.0 exam topics (PDF)](https://learningcontent.cisco.com/documents/marketing/exam-topics/200-301_CCNA_v2.0_Exam_Topics_PDF.pdf).

39. **D.** Sticky MACs are learned dynamically and saved to the config. A is wrong: that isn't sticky. B is wrong: it doesn't touch VLANs. C is wrong: it doesn't touch CDP. *PCCD-F Paper N, Domain 2 (CCNA 2: Switching and network access).* Read: [Cisco CCNA 200-301 v2.0 exam topics (PDF)](https://learningcontent.cisco.com/documents/marketing/exam-topics/200-301_CCNA_v2.0_Exam_Topics_PDF.pdf).

40. **D.** BPDU Guard shuts the port when the home switch sends BPDUs. A is wrong: those don't detect loops. B is wrong: those only discover neighbours. C is wrong: those spread VLANs and trunks. *PCCD-F Paper N, Domain 2 (CCNA 2: Switching and network access).* Read: [Cisco CCNA 200-301 v2.0 exam topics (PDF)](https://learningcontent.cisco.com/documents/marketing/exam-topics/200-301_CCNA_v2.0_Exam_Topics_PDF.pdf).

41. **D.** PEAP builds a TLS tunnel with the server certificate, then sends user credentials inside. A is wrong: EAP-TLS needs client certificates too. B is wrong: LEAP is weak and old. C is wrong: WEP isn't an EAP method. *PCCD-F Paper N, Domain 2 (CCNA 2: Switching and network access).* Read: [FreeRADIUS documentation](https://www.freeradius.org/documentation/).

42. **D.** Personal mode is a PSK with AES-CCMP. A is wrong: that is Enterprise. B is wrong: that is WEP. C is wrong: that is open. *PCCD-F Paper N, Domain 2 (CCNA 2: Switching and network access).* Read: [hostapd and IEEE 802.1X (wpa_supplicant project)](https://w1.fi/hostapd/).

43. **B.** Per-VLAN STP can block one VLAN on a trunk and forward another. A is wrong: it would not be listed as allowed and active. C is wrong: it shows as a trunk. D is wrong: VLAN 10 passes. *PCCD-F Paper N, Domain 2 (CCNA 2: Switching and network access).* Read: [Cisco CCNA 200-301 v2.0 exam topics (PDF)](https://learningcontent.cisco.com/documents/marketing/exam-topics/200-301_CCNA_v2.0_Exam_Topics_PDF.pdf).

44. **D.** SPAN mirrors traffic for analysis. A is wrong: PortFast speeds up the port. B is wrong: port security limits MACs. C is wrong: storm control limits broadcast rates. *PCCD-F Paper N, Domain 2 (CCNA 2: Switching and network access).* Read: [Cisco CCNA 200-301 v2.0 exam topics (PDF)](https://learningcontent.cisco.com/documents/marketing/exam-topics/200-301_CCNA_v2.0_Exam_Topics_PDF.pdf).

45. **D.** WLC-based roaming keeps the client's context. A is wrong: the IP stays. B is wrong: same SSID. C is wrong: it is automatic. *PCCD-F Paper N, Domain 2 (CCNA 2: Switching and network access).* Read: [Cisco CCNA 200-301 v2.0 exam topics (PDF)](https://learningcontent.cisco.com/documents/marketing/exam-topics/200-301_CCNA_v2.0_Exam_Topics_PDF.pdf).

46. **C.** The portal holds traffic until the guest completes the page. A is wrong: it doesn't encrypt. B is wrong: it doesn't hide SSIDs. D is wrong: it lets guests through after the page. *PCCD-F Paper N, Domain 2 (CCNA 2: Switching and network access).* Read: [Cisco CCNA 200-301 v2.0 exam topics (PDF)](https://learningcontent.cisco.com/documents/marketing/exam-topics/200-301_CCNA_v2.0_Exam_Topics_PDF.pdf).

47. **D.** Transparent switches don't sync VLANs but forward VTP. A is wrong: that is client mode. B is wrong: it doesn't delete. C is wrong: it doesn't stop trunks. *PCCD-F Paper N, Domain 2 (CCNA 2: Switching and network access).* Read: [Cisco CCNA 200-301 v2.0 exam topics (PDF)](https://learningcontent.cisco.com/documents/marketing/exam-topics/200-301_CCNA_v2.0_Exam_Topics_PDF.pdf).

48. **C.** Use it with a fixed trunk or access mode. A is wrong: STP stays. B is wrong: VLANs still pass on a trunk. D is wrong: it isn't 'no switchport'. *PCCD-F Paper N, Domain 2 (CCNA 2: Switching and network access).* Read: [Cisco CCNA 200-301 v2.0 exam topics (PDF)](https://learningcontent.cisco.com/documents/marketing/exam-topics/200-301_CCNA_v2.0_Exam_Topics_PDF.pdf).

49. **B.** Monitor mode listens. A is wrong: that needs a serving mode. C is wrong: that is bridge mode. D is wrong: that is FlexConnect. *PCCD-F Paper N, Domain 2 (CCNA 2: Switching and network access).* Read: [Cisco CCNA 200-301 v2.0 exam topics (PDF)](https://learningcontent.cisco.com/documents/marketing/exam-topics/200-301_CCNA_v2.0_Exam_Topics_PDF.pdf).

50. **A.** Routed links or MLAG remove the layer 2 loop. B is wrong: that still loops. C is wrong: that risks storms. D is wrong: a hub adds collisions. *PCCD-F Paper N, Domain 2 (CCNA 2: Switching and network access).* Read: [Cisco CCNA 200-301 v2.0 exam topics (PDF)](https://learningcontent.cisco.com/documents/marketing/exam-topics/200-301_CCNA_v2.0_Exam_Topics_PDF.pdf).

51. **B.** Longest prefix beats administrative distance. A is wrong: distance only compares equal prefixes. C is wrong: different prefixes don't share load. D is wrong: a match exists. *PCCD-F Paper N, Domain 3 (CCNA 3: IP routing).* Read: [Cisco CCNA 200-301 v2.0 exam topics (PDF)](https://learningcontent.cisco.com/documents/marketing/exam-topics/200-301_CCNA_v2.0_Exam_Topics_PDF.pdf).

52. **A.** Via names the next hop. B is wrong: the prefix is the destination. C is wrong: the interface is listed after. D is wrong: DNS isn't involved. *PCCD-F Paper N, Domain 3 (CCNA 3: IP routing).* Read: [Cisco CCNA 200-301 v2.0 exam topics (PDF)](https://learningcontent.cisco.com/documents/marketing/exam-topics/200-301_CCNA_v2.0_Exam_Topics_PDF.pdf).

53. **D.** Same prefix, so lower administrative distance wins: eBGP 20. A is wrong: 110 is higher. B is wrong: only one source per prefix by default. C is wrong: order doesn't decide. *PCCD-F Paper N, Domain 3 (CCNA 3: IP routing).* Read: [Cisco CCNA 200-301 v2.0 exam topics (PDF)](https://learningcontent.cisco.com/documents/marketing/exam-topics/200-301_CCNA_v2.0_Exam_Topics_PDF.pdf).

54. **C.** Full means adjacent and synchronised. A is wrong: 2-Way is normal between DROthers but not adjacency. B is wrong: Init means one-way. D is wrong: ExStart is the beginning of exchange. *PCCD-F Paper N, Domain 3 (CCNA 3: IP routing).* Read: [FRRouting: OSPFv2](https://docs.frrouting.org/en/latest/ospfd.html).

55. **D.** DROthers only form full adjacencies with the DR and BDR. A is wrong: that is not how OSPF scales. B is wrong: MTU shows at ExStart. C is wrong: OSPF is running. *PCCD-F Paper N, Domain 3 (CCNA 3: IP routing).* Read: [FRRouting: OSPFv2](https://docs.frrouting.org/en/latest/ospfd.html).

56. **D.** Cost = reference / bandwidth, rounded up to at least 1; so 1 Gbps and 100 Mbps both cost 1. A is wrong: that is 10 Mbps. B is wrong: that would be 1 Mbps. C is wrong: the minimum is 1. *PCCD-F Paper N, Domain 3 (CCNA 3: IP routing).* Read: [FRRouting: OSPFv2](https://docs.frrouting.org/en/latest/ospfd.html).

57. **D.** With 100 Mbps reference, everything at 100 Mbps and up costs 1. A is wrong: it doesn't slow convergence. B is wrong: it doesn't stop links. C is wrong: ECMP stays. *PCCD-F Paper N, Domain 3 (CCNA 3: IP routing).* Read: [FRRouting: OSPFv2](https://docs.frrouting.org/en/latest/ospfd.html).

58. **A.** ::/0 matches every IPv6 address. B is wrong: that is link-local. C is wrong: that is loopback. D is wrong: that is all-nodes multicast. *PCCD-F Paper N, Domain 3 (CCNA 3: IP routing).* Read: [Cisco CCNA 200-301 v2.0 exam topics (PDF)](https://learningcontent.cisco.com/documents/marketing/exam-topics/200-301_CCNA_v2.0_Exam_Topics_PDF.pdf).

59. **B.** Static routes need a resolvable next hop. A is wrong: unresolvable routes aren't installed. C is wrong: it doesn't change type. D is wrong: it doesn't change protocol. *PCCD-F Paper N, Domain 3 (CCNA 3: IP routing).* Read: [Cisco CCNA 200-301 v2.0 exam topics (PDF)](https://learningcontent.cisco.com/documents/marketing/exam-topics/200-301_CCNA_v2.0_Exam_Topics_PDF.pdf).

60. **D.** The control plane built the route; the data plane forwards packets. A is wrong: the control plane computes routes. B is wrong: management is admin access. C is wrong: not a standard plane. *PCCD-F Paper N, Domain 3 (CCNA 3: IP routing).* Read: [Cisco CCNA 200-301 v2.0 exam topics (PDF)](https://learningcontent.cisco.com/documents/marketing/exam-topics/200-301_CCNA_v2.0_Exam_Topics_PDF.pdf).

61. **C.** Default priority is 100; highest wins, highest IP breaks ties. A is wrong: higher wins. B is wrong: IP is highest on tie. D is wrong: interfaces don't count. *PCCD-F Paper N, Domain 3 (CCNA 3: IP routing).* Read: [Cisco CCNA 200-301 v2.0 exam topics (PDF)](https://learningcontent.cisco.com/documents/marketing/exam-topics/200-301_CCNA_v2.0_Exam_Topics_PDF.pdf).

62. **A.** Without pre-emption, the current active router keeps the role. B is wrong: that is GLBP's load sharing. C is wrong: not encryption. D is wrong: failover still works. *PCCD-F Paper N, Domain 3 (CCNA 3: IP routing).* Read: [FRRouting: VRRP](https://docs.frrouting.org/en/latest/vrrp.html).

63. **C.** Higher distance keeps the backup hidden until the main route disappears. A is wrong: that shares load. B is wrong: that shares load. D is wrong: that uses 4G always. *PCCD-F Paper N, Domain 3 (CCNA 3: IP routing).* Read: [Cisco CCNA 200-301 v2.0 exam topics (PDF)](https://learningcontent.cisco.com/documents/marketing/exam-topics/200-301_CCNA_v2.0_Exam_Topics_PDF.pdf).

64. **B.** It lists each neighbour, state and dead time. A is wrong: that shows routes, not neighbours. C is wrong: that shows config. D is wrong: that shows interfaces. *PCCD-F Paper N, Domain 3 (CCNA 3: IP routing).* Read: [FRRouting: OSPFv2](https://docs.frrouting.org/en/latest/ospfd.html).

65. **B.** Local routes mark the router's own addresses. A is wrong: it isn't learned. C is wrong: it isn't a loop. D is wrong: it isn't necessarily a loopback. *PCCD-F Paper N, Domain 3 (CCNA 3: IP routing).* Read: [Cisco CCNA 200-301 v2.0 exam topics (PDF)](https://learningcontent.cisco.com/documents/marketing/exam-topics/200-301_CCNA_v2.0_Exam_Topics_PDF.pdf).

66. **D.** Summaries aggregate prefixes. A is wrong: that is the opposite. B is wrong: both versions summarise. C is wrong: that is a floating route. *PCCD-F Paper N, Domain 3 (CCNA 3: IP routing).* Read: [Cisco CCNA 200-301 v2.0 exam topics (PDF)](https://learningcontent.cisco.com/documents/marketing/exam-topics/200-301_CCNA_v2.0_Exam_Topics_PDF.pdf).

67. **B.** Hello 10, dead 4 times hello. A is wrong: those are NBMA values. C is wrong: those are tuned fast timers. D is wrong: not defaults. *PCCD-F Paper N, Domain 3 (CCNA 3: IP routing).* Read: [FRRouting: OSPFv2](https://docs.frrouting.org/en/latest/ospfd.html).

68. **B.** Discarding unknown parts of the summary stops ping-pong with the default route. A is wrong: unrelated. C is wrong: unrelated. D is wrong: unrelated to layer 3. *PCCD-F Paper N, Domain 3 (CCNA 3: IP routing).* Read: [Cisco CCNA 200-301 v2.0 exam topics (PDF)](https://learningcontent.cisco.com/documents/marketing/exam-topics/200-301_CCNA_v2.0_Exam_Topics_PDF.pdf).

69. **C.** Routing protocols use link-local next hops in IPv6. A is wrong: globals are not usually used. B is wrong: MACs are layer 2. D is wrong: IPv4 isn't used. *PCCD-F Paper N, Domain 3 (CCNA 3: IP routing).* Read: [Cisco CCNA 200-301 v2.0 exam topics (PDF)](https://learningcontent.cisco.com/documents/marketing/exam-topics/200-301_CCNA_v2.0_Exam_Topics_PDF.pdf).

70. **B.** The /16 is longer than the default and matches, so it is discarded. A is wrong: the /16 matches first. C is wrong: routers don't flood. D is wrong: no branch route matches. *PCCD-F Paper N, Domain 3 (CCNA 3: IP routing).* Read: [Cisco CCNA 200-301 v2.0 exam topics (PDF)](https://learningcontent.cisco.com/documents/marketing/exam-topics/200-301_CCNA_v2.0_Exam_Topics_PDF.pdf).

71. **D.** Dynamic NAT maps inside addresses to a pool one-to-one while active. A is wrong: PAT shares one address by port. B is wrong: static NAT is fixed. C is wrong: port forwarding is a static mapping to a port. *PCCD-F Paper N, Domain 4 (CCNA 4: Network services and security).* Read: [Cisco CCNA 200-301 v2.0 exam topics (PDF)](https://learningcontent.cisco.com/documents/marketing/exam-topics/200-301_CCNA_v2.0_Exam_Topics_PDF.pdf).

72. **B.** PAT rewrites the address and port. A is wrong: DHCP gives addresses, doesn't rewrite. C is wrong: DNS resolves names. D is wrong: VRRP is gateway redundancy. *PCCD-F Paper N, Domain 4 (CCNA 4: Network services and security).* Read: [Cisco CCNA 200-301 v2.0 exam topics (PDF)](https://learningcontent.cisco.com/documents/marketing/exam-topics/200-301_CCNA_v2.0_Exam_Topics_PDF.pdf).

73. **A.** Option 3 carries the default gateway. B is wrong: 6 carries DNS. C is wrong: 51 is lease time. D is wrong: 43 is vendor info, used for AP discovery. *PCCD-F Paper N, Domain 4 (CCNA 4: Network services and security).* Read: [dnsmasq manual](https://thekelleys.org.uk/dnsmasq/docs/dnsmasq-man.html).

74. **B.** Leases expire and are renewed. A is wrong: MAC is the client ID. C is wrong: DHCP uses UDP 67 and 68. D is wrong: names are DNS. *PCCD-F Paper N, Domain 4 (CCNA 4: Network services and security).* Read: [dnsmasq manual](https://thekelleys.org.uk/dnsmasq/docs/dnsmasq-man.html).

75. **C.** They query DNS directly and show the answer. A is wrong: ping shows only the result. B is wrong: ARP is layer 2. D is wrong: netstat shows connections. *PCCD-F Paper N, Domain 4 (CCNA 4: Network services and security).* Read: [dnsmasq manual](https://thekelleys.org.uk/dnsmasq/docs/dnsmasq-man.html).

76. **B.** Traps are unsolicited notices. A is wrong: get is a poll. C is wrong: set changes a value. D is wrong: walk reads many values. *PCCD-F Paper N, Domain 4 (CCNA 4: Network services and security).* Read: [Cisco CCNA 200-301 v2.0 exam topics (PDF)](https://learningcontent.cisco.com/documents/marketing/exam-topics/200-301_CCNA_v2.0_Exam_Topics_PDF.pdf).

77. **A.** TFTP is minimal. B is wrong: that is FTP. C is wrong: neither encrypts. D is wrong: SFTP is over SSH. *PCCD-F Paper N, Domain 4 (CCNA 4: Network services and security).* Read: [Cisco CCNA 200-301 v2.0 exam topics (PDF)](https://learningcontent.cisco.com/documents/marketing/exam-topics/200-301_CCNA_v2.0_Exam_Topics_PDF.pdf).

78. **A.** Extended ACLs list protocol, source, destination, then port. B is wrong: HTTPS is TCP here. C is wrong: source and destination are reversed. D is wrong: ip can't take a port. *PCCD-F Paper N, Domain 4 (CCNA 4: Network services and security).* Read: [nftables wiki](https://wiki.nftables.org/wiki-nftables/index.php/Main_Page).

79. **B.** Extended ACLs are precise, so dropping early saves bandwidth. A is wrong: that is standard ACLs. C is wrong: it can go anywhere suitable. D is wrong: management VLAN isn't the path. *PCCD-F Paper N, Domain 4 (CCNA 4: Network services and security).* Read: [Cisco CCNA 200-301 v2.0 exam topics (PDF)](https://learningcontent.cisco.com/documents/marketing/exam-topics/200-301_CCNA_v2.0_Exam_Topics_PDF.pdf).

80. **C.** First match wins, so order matters. A is wrong: specificity doesn't reorder. B is wrong: order is as written. D is wrong: first, not last. *PCCD-F Paper N, Domain 4 (CCNA 4: Network services and security).* Read: [nftables wiki](https://wiki.nftables.org/wiki-nftables/index.php/Main_Page).

81. **B.** Remote access is user-to-site; site-to-site is router-to-router. A is wrong: that is site-to-site. C is wrong: VLANs aren't stretched that way. D is wrong: not VPN. *PCCD-F Paper N, Domain 4 (CCNA 4: Network services and security).* Read: [WireGuard quick start](https://www.wireguard.com/quickstart/).

82. **A.** ESP encrypts; AH only authenticates. B is wrong: AH doesn't encrypt. C is wrong: IKE negotiates keys. D is wrong: GRE doesn't encrypt. *PCCD-F Paper N, Domain 4 (CCNA 4: Network services and security).* Read: [strongSwan documentation](https://docs.strongswan.org/docs/latest/index.html).

83. **C.** Physical controls protect the space. A is wrong: that is technical. B is wrong: technical. D is wrong: administrative. *PCCD-F Paper N, Domain 4 (CCNA 4: Network services and security).* Read: [Cisco CCNA 200-301 v2.0 exam topics (PDF)](https://learningcontent.cisco.com/documents/marketing/exam-topics/200-301_CCNA_v2.0_Exam_Topics_PDF.pdf).

84. **D.** Targeted phishing at executives is whaling. A is wrong: smishing is by SMS. B is wrong: pharming redirects DNS. C is wrong: tailgating is physical. *PCCD-F Paper N, Domain 4 (CCNA 4: Network services and security).* Read: [OWASP Top 10](https://owasp.org/Top10/).

85. **C.** Factors must be different types. A is wrong: both are knowledge. B is wrong: same factor. D is wrong: both are knowledge. *PCCD-F Paper N, Domain 4 (CCNA 4: Network services and security).* Read: [NIST SP 800-63B: authentication](https://pages.nist.gov/800-63-4/sp800-63b.html).

86. **A.** 0 emergency, 1 alert, 2 critical, 3 error, 4 warning, 5 notice, 6 info, 7 debug. B is wrong: 1 is alert. C is wrong: 6 is informational. D is wrong: 7 is debug. *PCCD-F Paper N, Domain 4 (CCNA 4: Network services and security).* Read: [Cisco CCNA 200-301 v2.0 exam topics (PDF)](https://learningcontent.cisco.com/documents/marketing/exam-topics/200-301_CCNA_v2.0_Exam_Topics_PDF.pdf).

87. **B.** It blocks logins for a time after repeated failures. A is wrong: PortFast is STP. C is wrong: pruning is VLANs. D is wrong: proxy ARP answers ARP for others. *PCCD-F Paper N, Domain 4 (CCNA 4: Network services and security).* Read: [Cisco CCNA 200-301 v2.0 exam topics (PDF)](https://learningcontent.cisco.com/documents/marketing/exam-topics/200-301_CCNA_v2.0_Exam_Topics_PDF.pdf).

88. **D.** Policers cut excess traffic; shapers delay it. A is wrong: shaping buffers instead. B is wrong: classification only sorts. C is wrong: queuing orders packets. *PCCD-F Paper N, Domain 4 (CCNA 4: Network services and security).* Read: [Cisco CCNA 200-301 v2.0 exam topics (PDF)](https://learningcontent.cisco.com/documents/marketing/exam-topics/200-301_CCNA_v2.0_Exam_Topics_PDF.pdf).

89. **B.** Separate and filter the management plane. A is wrong: names don't restrict. C is wrong: hidden SSIDs are visible to tools. D is wrong: Telnet is clear text wherever it runs. *PCCD-F Paper N, Domain 4 (CCNA 4: Network services and security).* Read: [Cisco CCNA 200-301 v2.0 exam topics (PDF)](https://learningcontent.cisco.com/documents/marketing/exam-topics/200-301_CCNA_v2.0_Exam_Topics_PDF.pdf).

90. **A.** Zero trust removes implicit trust based on location. B is wrong: that is the old model. C is wrong: checks happen everywhere. D is wrong: credentials are still used. *PCCD-F Paper N, Domain 4 (CCNA 4: Network services and security).* Read: [Cloudflare Access](https://developers.cloudflare.com/cloudflare-one/policies/access/).

91. **A.** Agents investigate and propose; people approve changes. B is wrong: mass restarts cause outages. C is wrong: guessing a change can break more. D is wrong: deleting config is destructive. *PCCD-F Paper N, Domain 5 (CCNA 5: AI, and network operations and management).* Read: [Cisco CCNA 200-301 v2.0 exam topics (PDF)](https://learningcontent.cisco.com/documents/marketing/exam-topics/200-301_CCNA_v2.0_Exam_Topics_PDF.pdf).

92. **C.** Southbound faces devices. A is wrong: that is northbound. B is wrong: that is AAA. D is wrong: that is logging. *PCCD-F Paper N, Domain 5 (CCNA 5: AI, and network operations and management).* Read: [Cisco CCNA 200-301 v2.0 exam topics (PDF)](https://learningcontent.cisco.com/documents/marketing/exam-topics/200-301_CCNA_v2.0_Exam_Topics_PDF.pdf).

93. **B.** Square brackets hold an array. A is wrong: objects use braces. C is wrong: it is text. D is wrong: it isn't true or false. *PCCD-F Paper N, Domain 5 (CCNA 5: AI, and network operations and management).* Read: [Cisco CCNA 200-301 v2.0 exam topics (PDF)](https://learningcontent.cisco.com/documents/marketing/exam-topics/200-301_CCNA_v2.0_Exam_Topics_PDF.pdf).

94. **C.** Batfish models the network from configs. A is wrong: length isn't the point. B is wrong: it doesn't apply. D is wrong: it analyses rather than writes. *PCCD-F Paper N, Domain 5 (CCNA 5: AI, and network operations and management).* Read: [Batfish documentation](https://batfish.readthedocs.io/en/latest/).

95. **A.** 201 Created. B is wrong: 200 is plain OK. C is wrong: 204 has no content. D is wrong: 400 is a bad request. *PCCD-F Paper N, Domain 5 (CCNA 5: AI, and network operations and management).* Read: [NetBox documentation](https://netboxlabs.com/docs/netbox/).

96. **C.** It manages and monitors the campus. A is wrong: not a protocol. B is wrong: not a cable. D is wrong: devices remain. *PCCD-F Paper N, Domain 5 (CCNA 5: AI, and network operations and management).* Read: [Cisco CCNA 200-301 v2.0 exam topics (PDF)](https://learningcontent.cisco.com/documents/marketing/exam-topics/200-301_CCNA_v2.0_Exam_Topics_PDF.pdf).

97. **D.** Models can be confidently wrong; verify. A is wrong: they do. B is wrong: averaging wrong answers isn't verification. C is wrong: not sensible. *PCCD-F Paper N, Domain 5 (CCNA 5: AI, and network operations and management).* Read: [Cisco CCNA 200-301 v2.0 exam topics (PDF)](https://learningcontent.cisco.com/documents/marketing/exam-topics/200-301_CCNA_v2.0_Exam_Topics_PDF.pdf).

98. **B.** Drift is the gap between intent and reality. A is wrong: physical move. C is wrong: roaming. D is wrong: performance. *PCCD-F Paper N, Domain 5 (CCNA 5: AI, and network operations and management).* Read: [NetBox documentation](https://netboxlabs.com/docs/netbox/).

99. **B.** YANG models are used by NETCONF and RESTCONF. A is wrong: not routing. C is wrong: not wireless. D is wrong: not physical. *PCCD-F Paper N, Domain 5 (CCNA 5: AI, and network operations and management).* Read: [Cisco CCNA 200-301 v2.0 exam topics (PDF)](https://learningcontent.cisco.com/documents/marketing/exam-topics/200-301_CCNA_v2.0_Exam_Topics_PDF.pdf).

100. **C.** Limit what an agent can break. A is wrong: speed isn't the reason. B is wrong: they do. D is wrong: cost isn't the reason. *PCCD-F Paper N, Domain 5 (CCNA 5: AI, and network operations and management).* Read: [Cisco CCNA 200-301 v2.0 exam topics (PDF)](https://learningcontent.cisco.com/documents/marketing/exam-topics/200-301_CCNA_v2.0_Exam_Topics_PDF.pdf).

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
