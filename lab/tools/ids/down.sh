#!/usr/bin/env bash
cd "$(dirname "$0")" && docker compose --profile soc down --timeout 5
