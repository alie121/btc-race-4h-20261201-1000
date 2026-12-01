#!/bin/sh
# Grade this repo on the kit dev window with the process driver (no Docker).
# Usage: ./grade.sh [kit-dir]  (defaults to the 20261201-1000 kit)
set -e
KIT="${1:-$HOME/workspace/makefun/btc-race-4h-20261201-1000/kit/btc-race-4h-20261201-1000-kit}"
REPO="$(cd "$(dirname "$0")" && pwd)"
node "$KIT/cli/makefun.mjs" grade-local --kit "$KIT" --bot "$REPO" --driver process "$@"
