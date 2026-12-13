#!/usr/bin/env bash
set -euo pipefail

if [ "${EUID}" -ne 0 ]; then
   echo "This script should be run as root."
   exit 1
fi

ufw allow 555 comment "Roborock HTTPS"
ufw allow 8123 comment "Home Assistant"
ufw allow 1883 comment "Home Assistant MQTT"
ufw allow 3478/udp comment "Roborock TURN"
ufw allow 8881 comment "Roborock MQTT TLS"
ufw allow 8883 comment "Home Assistant MQTT TLS"
