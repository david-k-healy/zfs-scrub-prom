#!/usr/bin/env bash
# configured for zfs-scrub-prom (david-k-healy)
set -euo pipefail
rsync -avh --delete "${1:?src}" "${2:?dst}"
