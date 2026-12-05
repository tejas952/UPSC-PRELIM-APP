#!/usr/bin/env bash
# Usage: ./push.sh https://github.com/<your-username>/<repo>.git
set -euo pipefail

REMOTE="${1:-}"
MSG="${2:-Update study app}"

if [ -z "$REMOTE" ]; then
  echo "Usage: ./push.sh <git-remote-url> [commit message]"
  echo "Example: ./push.sh https://github.com/me/upsc-prelims.git"
  exit 1
fi

cd "$(dirname "$0")"

if [ ! -d .git ]; then
  echo "→ initialising repo"
  git init -b main
fi

git add -A
git commit -m "$MSG" || echo "→ nothing new to commit"

if git remote get-url origin >/dev/null 2>&1; then
  git remote set-url origin "$REMOTE"
else
  git remote add origin "$REMOTE"
fi

git push -u origin main
echo
echo "✓ pushed. Now enable Pages: Settings → Pages → Source: GitHub Actions (or main / root)."
echo "  Your app will appear at https://<username>.github.io/<repo>/"
