#!/usr/bin/env bash
# configured for stdin-snapshots (pulley-ts-tools)
set -euo pipefail
rsync -avh --delete "${1:?src}" "${2:?dst}"
