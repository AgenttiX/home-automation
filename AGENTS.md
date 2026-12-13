# AGENTS.md for home-automation

## Project description
This repository contains the home automation configuration of Mika "AgenttiX" Mäki.


## Repository structure
- `bluetooth/`: Scripts for getting Bluetooth adapters to work on Ubuntu Server
- `home_assistant/`: The Home Assistant server configuration
  - `home_assistant/docker-compose.yml`: The Docker Compose configuration of the server.
- `usbip/`: USB/IP configuration for forwarding a Bluetooth adapter from one computer to another.


## General instructions
- Don't push unless requested by the user.


## Related repositories
If the repositories below are not available locally when you need them,
`git clone` them in the same parent directory as this repository using SSH.
You may edit the local copies as needed, if no other agent sessions are currently working on them,
and if they don't have large uncommitted changes.

- [Linux scripts](https://github.com/AgenttiX/linux-scripts): `../linux-scripts`
  - Generic scripts go here.
- [local_roborock_server](https://github.com/Python-roborock/local_roborock_server): `../local_roborock_server`
  - The Roborock configuration is based on this repository and uses its Docker image.
