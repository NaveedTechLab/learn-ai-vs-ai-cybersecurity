# Suricata with the ET Open rules fetched at build time (the running lab is sealed, so rules can't update later).
FROM jasonish/suricata:8.0.9
RUN suricata-update --no-test
COPY start.sh /start.sh
ENTRYPOINT ["/bin/sh", "/start.sh"]
