# Velociraptor (step 32): collects evidence from lab machines. The binary is fetched at build time.
# Debian 13: Velociraptor 0.77 needs glibc 2.38 or newer (bookworm has 2.36).
FROM debian:13-slim
# Release assets are gzipped: velociraptor-<tag>-linux-<arch>.gz under the full tag (for example v0.77.5).
ARG VELOCIRAPTOR_VERSION=v0.77.5
ARG TARGETARCH
RUN apt-get update && apt-get install -y --no-install-recommends ca-certificates curl && rm -rf /var/lib/apt/lists/* \
 && test -n "$VELOCIRAPTOR_VERSION" \
 && curl -fsSL "https://github.com/Velocidex/velociraptor/releases/download/${VELOCIRAPTOR_VERSION}/velociraptor-${VELOCIRAPTOR_VERSION}-linux-${TARGETARCH}.gz" \
    | gunzip > /usr/local/bin/velociraptor \
 && chmod +x /usr/local/bin/velociraptor && velociraptor version
WORKDIR /data
CMD ["velociraptor", "--config", "/data/server.config.yaml", "frontend", "-v"]
