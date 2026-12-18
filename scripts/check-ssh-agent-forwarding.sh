#!/bin/sh
set -e

RED=$'\e[0;31m'
RESET=$'\e[0m'

VALUE=$(sbx settings get ssh.agentForwardingEnabled)
if test "$VALUE" = true; then
    echo "${RED}ERROR: You must disable Docker Sandbox SSH agent forwarding:"
    echo "  sbx settings set ssh.agentForwardingEnabled false"
    echo "  sbx daemon restart${RESET}"
    exit 1
fi
