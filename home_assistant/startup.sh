#!/usr/bin/env bash
# Pull the latest images for the services in docker-compose.yml
# and recreate the containers whose images have changed.
set -euo pipefail

if [ "${EUID}" -ne 0 ]; then
  echo "This script should be run as root."
  exit 1
fi

cd "$(dirname "$(realpath "${BASH_SOURCE[0]}")")"

# Mosquitto may refuse to start if the permissions are not restrictive enough.
chmod 0700 ./mosquitto/auth/passwd

# Download new images. The running containers keep running during this step.
echo "Pulling updated images."
docker compose pull

# Containers whose image and config are unchanged are left running.
# Containers with a new image or changed config are stopped, removed and recreated.
# Volumes and bind mounts are preserved.
# Stopped containers are started.
# --remove-orphans removes containers of services no longer in docker-compose.yml.
echo "Restarting containers with updated images."
docker compose up -d --remove-orphans

# Remove only dangling images that no container uses, so running services are unaffected.
echo "Removing old dangling images."
docker image prune -f

echo "Update complete."
echo "Running Docker Compose setups:"
docker compose ls
