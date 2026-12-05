#!/bin/sh
set -euo pipefail

BOLD=$'\e[1m'
UNDERLINE=$'\e[4m'
YELLOW=$'\e[0;33m'
RESET=$'\e[0m'

SELFDIR=$(cd "$(dirname "${BASH_SOURCE[0]}")" && pwd)
SANDBOX_NAME=$(grep '^name: ' "$SELFDIR/sbxenv.yaml" | sed 's/^name: //')

if ! PORT=$(grep -A 1 '# VSCode port' "$SELFDIR/sbxenv.yaml" | grep 'sandbox:' | sed 's|.*: ||'); then
    echo "ERROR: failed to parse VSCode port from sbxenv.yaml" >&2
    exit 1
fi

echo "${BOLD}${YELLOW}VSCode server will be accessible on the host at ${UNDERLINE}http://localhost:${PORT}${RESET}"
if [[ -e /usr/bin/sw_vers ]]; then # macOS
    echo "${BOLD}${YELLOW}Open in browser app mode:${RESET}"
    echo " - Chrome: ${UNDERLINE}open -na 'Google Chrome' --args --app=http://localhost:${PORT}${RESET}"
    echo " - Edge: ${UNDERLINE}open -na 'Microsoft Edge' --args --app=http://localhost:${PORT}${RESET}"
    echo " - Firefox: ${UNDERLINE}open -na 'Firefox' --args --kiosk http://localhost:${PORT}${RESET}"
fi
echo "${BOLD}${YELLOW}--------------------------------------------------------------------${RESET}"
exec ./exec.sh code server serve-web \
    --host 0.0.0.0 \
    --port "$PORT" \
    --without-connection-token \
    --accept-server-license-terms \
    --default-folder . \
    "$@"
