#!/bin/sh
set -euo pipefail

BOLD=$'\e[1m'
UNDERLINE=$'\e[4m'
YELLOW=$'\e[0;33m'
RESET=$'\e[0m'

SELFDIR=$(cd "$(dirname "${BASH_SOURCE[0]}")" && pwd)
SANDBOX_NAME=$(grep '^name: ' "$SELFDIR/sbxenv.yaml" | sed 's/^name: //')

if ! PORT=$(grep -A 1 '# OpenCode web port' "$SELFDIR/sbxenv.yaml" | grep 'sandbox:' | sed 's|.*: ||'); then
    echo "ERROR: failed to parse OpenCode web port from sbxenv.yaml" >&2
    exit 1
fi

echo "${BOLD}${YELLOW}OpenCode web server will be accessible on the host at ${UNDERLINE}http://localhost:${PORT}${RESET}"
echo "${BOLD}${YELLOW}--------------------------------------------------------------------${RESET}"
exec ./opencode.sh serve \
    --hostname 0.0.0.0 \
    --port "$PORT" \
    --cors "http://localhost:$PORT" \
    "$@"
