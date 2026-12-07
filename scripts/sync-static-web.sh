#!/usr/bin/env bash
set -euo pipefail

SRC_DIR="${1:-/home/bmbngsh/github-portfolio/portfolio-next/out}"
WEB_ROOT="${2:-/var/www/html}"

if [ ! -d "$SRC_DIR" ]; then
  echo "Source build directory not found: $SRC_DIR" >&2
  exit 1
fi

echo "==> Validating Nginx configuration..."
sudo nginx -t

echo "==> Syncing static build from $SRC_DIR to $WEB_ROOT..."
sudo rsync -av --delete "$SRC_DIR/" "$WEB_ROOT/"

echo "==> Reloading Nginx service..."
sudo systemctl reload nginx
echo "Done."
