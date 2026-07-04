#!/usr/bin/env bash
set -euo pipefail

OWNER="${GITHUB_OWNER:-addy338}"
REPO_NAME="${REPO_NAME:-addy338.github.io}"
REMOTE="https://github.com/${OWNER}/${REPO_NAME}.git"

if ! command -v gh >/dev/null 2>&1; then
  echo "GitHub CLI is not installed. Install gh first: https://cli.github.com/" >&2
  exit 127
fi

if ! gh auth status >/dev/null 2>&1; then
  echo "GitHub CLI is not authenticated." >&2
  echo "Run: gh auth login -h github.com" >&2
  exit 1
fi

if [ ! -d .git ]; then
  git init
fi

git add index.html styles.css script.js README.md upload-to-github.sh

if ! git diff --cached --quiet; then
  git commit -m "Create portfolio site"
fi

if ! gh repo view "${OWNER}/${REPO_NAME}" >/dev/null 2>&1; then
  gh repo create "${OWNER}/${REPO_NAME}" --public --source=. --remote=origin --push
else
  if ! git remote get-url origin >/dev/null 2>&1; then
    git remote add origin "$REMOTE"
  else
    git remote set-url origin "$REMOTE"
  fi

  branch="$(git branch --show-current)"
  if [ -z "$branch" ]; then
    branch="main"
    git checkout -B "$branch"
  fi

  git push -u origin "$branch"
fi

echo "Portfolio uploaded: https://github.com/${OWNER}/${REPO_NAME}"

if [ "$REPO_NAME" = "${OWNER}.github.io" ]; then
  echo "GitHub Pages URL: https://${OWNER}.github.io"
else
  echo "Project Pages URL: https://${OWNER}.github.io/${REPO_NAME}/"
fi
