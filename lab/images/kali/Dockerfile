# The lab's attacker machine. Tools are installed here, at build time, because the running lab is sealed.
# Claude runs them only as: docker exec clab-valmora-kali <tool> ...   (the scope guard checks every target)
FROM kalilinux/kali-rolling
RUN apt-get update && DEBIAN_FRONTEND=noninteractive apt-get install -y --no-install-recommends \
    nmap tshark tcpdump iproute2 iputils-ping curl dnsutils netcat-openbsd \
    nuclei sqlmap ffuf hydra john hashcat metasploit-framework zaproxy \
    python3-impacket bloodhound.py smbclient ldap-utils krb5-user gophish python3 \
    && rm -rf /var/lib/apt/lists/* \
    && nuclei -update-templates -silent   # templates baked in: the running lab can't download them
WORKDIR /work
CMD ["sleep", "infinity"]
