#!/usr/bin/env bash
set -euo pipefail

SOURCE_DIR="/Users/zhangjiawei/Library/CloudStorage/OneDrive-个人/资料/Python"
REPO_DIR="$(cd "$(dirname "${BASH_SOURCE[0]}")" && pwd)"
COMMIT_MESSAGE="${1:-Update Python reports $(date '+%Y-%m-%d %H:%M')}"

if [[ ! -d "$SOURCE_DIR" ]]; then
  echo "Source directory does not exist: $SOURCE_DIR" >&2
  exit 1
fi

cd "$REPO_DIR"

if [[ ! -d .git ]]; then
  echo "This script must be run inside the Code_Python_Reports Git repository." >&2
  exit 1
fi

echo "Pulling latest changes..."
git pull --rebase --autostash

echo "Syncing reports from OneDrive..."
rsync -av --delete \
  --exclude='.git/' \
  --exclude='.DS_Store' \
  --exclude='.claude/' \
  --exclude='/README.md' \
  --exclude='/.gitignore' \
  --exclude='/sync_reports.sh' \
  "$SOURCE_DIR/" \
  "$REPO_DIR/"

if [[ -z "$(git status --porcelain)" ]]; then
  echo "No changes to commit."
  exit 0
fi

echo "Committing changes..."
git add -A
git commit -m "$COMMIT_MESSAGE"

echo "Pushing to GitHub..."
git push

echo "Done."
