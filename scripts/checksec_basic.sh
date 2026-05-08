#!/usr/bin/env bash
set -euo pipefail

if [ "$#" -eq 0 ]; then
  echo "usage: $0 <binary>..." >&2
  exit 1
fi

for bin in "$@"; do
  echo "== $bin =="
  file "$bin"
  echo "-- GNU_STACK --"
  readelf -W -l "$bin" | grep GNU_STACK || true
  echo "-- Type / PIE hint --"
  readelf -h "$bin" | grep 'Type:' || true
  echo
 done
