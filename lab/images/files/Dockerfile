# Valmora's file server (Samba shares). Weak on purpose: step 13 has you find and fix what is wrong.
FROM debian:13-slim
RUN apt-get update && apt-get install -y --no-install-recommends samba isc-dhcp-client iproute2 rsyslog openssh-server auditd lynis curl gnupg ca-certificates \
 && curl -fsSL https://packages.wazuh.com/key/GPG-KEY-WAZUH | gpg --dearmor -o /usr/share/keyrings/wazuh.gpg \
 && echo "deb [signed-by=/usr/share/keyrings/wazuh.gpg] https://packages.wazuh.com/production/5.x/apt/ stable main" > /etc/apt/sources.list.d/wazuh.list \
 && apt-get update && WAZUH_MANAGER=placeholder apt-get install -y --no-install-recommends wazuh-agent=5.0.0-1 \
 && rm -rf /var/lib/apt/lists/*
COPY smb.conf /etc/samba/smb.conf
COPY start.sh /start.sh
CMD ["sh", "/start.sh"]
