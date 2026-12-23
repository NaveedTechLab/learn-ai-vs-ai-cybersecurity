#!/usr/bin/env bash
docker exec clab-valmora-kali pkill -x gophish >/dev/null 2>&1 || true
