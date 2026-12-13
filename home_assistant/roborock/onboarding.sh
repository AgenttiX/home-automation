#!/usr/bin/env bash

SCRIPT_DIR="$( cd "$( dirname "${BASH_SOURCE[0]}" )" &> /dev/null && pwd )"
ROBOROCK_REPO_DIR="$(dirname "$(dirname "$( dirname "${SCRIPT_DIR}")")")/local_roborock_server"

cd "${ROBOROCK_REPO_DIR}" || exit 1
uv run start_onboarding.py \
  --server "api-roborock.agx.fi" \
  --ssid "Agnet IoT WPA3" \
  --timezone "Europe/Helsinki" \
  --cst "EET-2EEST,M3.5.0/3,M10.5.0/4" \
  --country-domain "eu"
