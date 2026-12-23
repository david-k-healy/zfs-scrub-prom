#!/bin/sh
set -eu
pattern="${1:-/var/log/zfs/*.status}"
printf '# TYPE zfs_scrub_errors gauge\n'
for f in $pattern; do
  [ -s "$f" ] || continue
  pool=$(basename "$f" .status)
  errs=$(awk '/errors:/ {print $2; exit}' "$f")
  printf 'zfs_scrub_errors{pool="%s"} %s\n' "$pool" "${errs:-0}"
done