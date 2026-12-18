#!/usr/bin/env bash
set -eo pipefail

SELFDIR=$(dirname "$0")
cd "$SELFDIR/.."
SANDBOX_NAME=$(grep '^name: ' sbxenv.yaml | sed 's|.*: ||')

case "$(uname -s)" in
Darwin)
    security find-generic-password -s "github-pat/$SANDBOX_NAME" -a "$USER" -w
    ;;
Linux)
    secret-tool lookup service "$SANDBOX_NAME" account github-pat
    ;;
*)
    echo "Unsupported operating system" >&2
    exit 1
    ;;
esac
