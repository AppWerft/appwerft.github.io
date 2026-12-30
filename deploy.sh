#!/bin/bash

set -euo pipefail

PROJECT="$(cd "$(dirname "$0")" && pwd)"
SOURCE="$PROJECT/httpdocs/"
REMOTE="netcup  "
REMOTE_DIR="rainer.familientagebuch.de/htdocs/"
PROJECT="$(cd "$(dirname "$0")" && pwd)"

# GitHub
BRANCH="main"

# Netcup
    
cd "$PROJECT"

echo "=== GitHub Deployment ==="

git add .
git commit -m "Update Roman" || true
git push origin "$BRANCH"

echo "=== Netcup Deployment ==="
tar -czf /tmp/roman-deploy.tar.gz \
    -C "$PROJECT/httpdocs" .

scp -q /tmp/roman-deploy.tar.gz "$REMOTE:/tmp/roman-deploy.tar.gz"

ssh "$REMOTE" \
    "mkdir -p '$REMOTE_DIR' && tar -xzf /tmp/roman-deploy.tar.gz -C '$REMOTE_DIR' && rm /tmp/roman-deploy.tar.gz"

rm /tmp/roman-deploy.tar.gz

echo "=== Deployment abgeschlossen ==="