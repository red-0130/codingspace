#!/usr/bin/env bash
set -euo pipefail

echo "==> [init] Starting Coder workspace initialization..."

# Ensure /workspaces is owned by the user
sudo chown -R $(id -u):$(id -g) /workspaces && echo "==> [init] ✓ Volume permissions verified"

# Prepare user home with default files on first start.
if [ ! -f ~/.init_done ]; then
  cp -rT /etc/skel ~
  touch ~/.init_done
fi

# Add any commands that should be executed at workspace startup (e.g install requirements, start a program, etc) here

echo "==> [init] Coder workspace startup complete and ready"
