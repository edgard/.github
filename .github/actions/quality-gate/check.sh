#!/usr/bin/env bash
set -euo pipefail

jq -se 'length == 1 and (.[0] | type == "object" and length > 0 and all(.[]; .result == "success"))' <<< "$JOB_RESULTS"
