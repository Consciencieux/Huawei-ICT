#!/bin/sh
set -eu

cd "$(dirname "$0")"

if ! command -v bun >/dev/null 2>&1; then
  printf '%s\n' 'Bun was not found. Install Bun and add it to PATH.' >&2
  exit 1
fi

exec bun run start
