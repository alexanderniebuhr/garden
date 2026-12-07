#!/usr/bin/env bash
set -euo pipefail

if ! command -v gh >/dev/null 2>&1; then
  echo "actions-lock:check: gh is required" >&2
  exit 1
fi

if ! gh actions-lock --version >/dev/null 2>&1; then
  echo "actions-lock:check: installing github/gh-actions-lock extension" >&2
  gh extension install github/gh-actions-lock
fi

gh actions-lock --verify-local
