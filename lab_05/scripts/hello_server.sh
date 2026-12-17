#!/usr/bin/env bash
set -e

MAINTAINER="Atay"
HOST=$(hostname)
TODAY=$(date +%Y-%m-%d)

echo "======================================"
echo "Maintainer : $MAINTAINER"
echo "Host       : $HOST"
echo "Date       : $TODAY"
echo "User       : $(whoami)"
echo "Uptime     : $(uptime -p)"
echo "======================================"
