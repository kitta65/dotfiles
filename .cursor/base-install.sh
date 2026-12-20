#!/usr/bin/env bash
set -euo pipefail
cd /tmp
sudo apt-get update
sudo DEBIAN_FRONTEND=noninteractive apt-get install -y zsh
