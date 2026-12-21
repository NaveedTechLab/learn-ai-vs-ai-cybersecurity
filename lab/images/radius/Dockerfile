# The lab's RADIUS server for 802.1X (step 4). Staff accounts are synthetic and created by you in step 4.
FROM debian:13-slim
RUN apt-get update && DEBIAN_FRONTEND=noninteractive apt-get install -y --no-install-recommends \
    freeradius freeradius-utils iproute2 isc-dhcp-client rsyslog && rm -rf /var/lib/apt/lists/*
CMD ["sleep", "infinity"]
