#!/usr/bin/env bash
set -euo pipefail

check() {
  JOB_RESULTS="$1" bash .github/actions/quality-gate/check.sh >/dev/null
}

reject() {
  if check "$1" 2>/dev/null; then
    echo "Quality Gate accepted invalid job results: $1" >&2
    exit 1
  fi
}

check '{"test":{"result":"success"}}'
check '{"test":{"result":"success","outputs":{}},"shared":{"result":"success"}}'
for result in failure cancelled skipped unknown; do
  printf -v jobs '{"test":{"result":"success"},"shared":{"result":"%s"}}' "$result"
  reject "$jobs"
done
reject '{"test":{"result":"failure"},"shared":{"result":"success"}}'
reject '{"test":{}}'
reject '{"test":{"result":null}}'
reject '[]'
reject '[{"result":"success"}]'
reject '{}'
reject 'null'
reject ''
reject 'invalid'
reject '{"a":{"result":"success"}} {"b":{"result":"success"}}'
