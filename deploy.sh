#!/bin/bash

set -euo pipefail

PROJECT="$(cd "$(dirname "$0")" && pwd)"
SOURCE="$PROJECT/httpdocs/"
REMOTE="hosting235134@202.61.233.246"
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


ssh "$REMOTE" "mkdir -p '$REMOTE_DIR'"

scp -r "$SOURCE".* "$REMOTE:$REMOTE_DIR" 2>/dev/null || true
scp -r "$SOURCE"* "$REMOTE:$REMOTE_DIR"

echo "=== Deployment abgeschlossen ==="

echo "=== Deployment abgeschlossen ==="