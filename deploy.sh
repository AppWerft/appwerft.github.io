#!/bin/bash

set -euo pipefail

PROJECT="$(cd "$(dirname "$0")" && pwd)"
SOURCE="$PROJECT/httpdocs/"
REMOTE="netcup"
REMOTE_DIR="rainer.familientagebuch.de/httpdocs/"
PROJECT="$(cd "$(dirname "$0")" && pwd)"

# GitHub
BRANCH="main"

python3 build.py

# Netcup
    
cd "$PROJECT"

echo "=== GitHub Deployment ==="

git add .
git commit -m "Update Roman" || true
git push origin "$BRANCH"

echo "=== Netcup Deployment ==="
echo "=== Netcup Deployment ==="

COPYFILE_DISABLE=1 tar -czf /tmp/roman-deploy.tar.gz \
    --exclude='.DS_Store' \
    --exclude='._*' \
    -C "$PROJECT/httpdocs" .

scp -q /tmp/roman-deploy.tar.gz "$REMOTE:/tmp/roman-deploy.tar.gz"

ssh "$REMOTE" "
    find '$REMOTE_DIR' -mindepth 1 -maxdepth 1 -exec rm -rf {} +
    tar -xzf /tmp/roman-deploy.tar.gz -C '$REMOTE_DIR'
    rm /tmp/roman-deploy.tar.gz
"

rm /tmp/roman-deploy.tar.gz

echo "=== Deployment abgeschlossen ==="