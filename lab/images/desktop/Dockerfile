# A staff desktop: a small Linux machine with the everyday tools staff and admins use.
FROM debian:13-slim
# Also baked in, because the running lab is sealed: the 802.1X supplicant (step 4), auditd and the Wazuh agent (steps 14, 20),
# Lynis (step 13) and Atomic Red Team's test definitions (step 20; Claude reads a test's YAML and runs its shell command).
ARG WAZUH_AGENT_VERSION=5.0.0
RUN apt-get update && apt-get install -y --no-install-recommends iproute2 iputils-ping curl dnsutils openssh-client \
    isc-dhcp-client smbclient ca-certificates wpasupplicant tcpdump tshark auditd lynis gnupg git \
 && curl -fsSL https://packages.wazuh.com/key/GPG-KEY-WAZUH | gpg --dearmor -o /usr/share/keyrings/wazuh.gpg \
 && echo "deb [signed-by=/usr/share/keyrings/wazuh.gpg] https://packages.wazuh.com/production/5.x/apt/ stable main" > /etc/apt/sources.list.d/wazuh.list \
 && apt-get update && WAZUH_MANAGER=placeholder apt-get install -y --no-install-recommends wazuh-agent=${WAZUH_AGENT_VERSION}-1 \
 && git clone --depth 1 --filter=blob:none --sparse https://github.com/redcanaryco/atomic-red-team /opt/atomic-red-team \
 && git -C /opt/atomic-red-team sparse-checkout set --no-cone '/atomics/T*/T*.yaml' \
 && rm -rf /var/lib/apt/lists/* /opt/atomic-red-team/.git
CMD ["sleep", "infinity"]
