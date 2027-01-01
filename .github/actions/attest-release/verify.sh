#!/usr/bin/env bash
# Both callers stage a flat directory of installers beside a SHA-256 manifest.
set -euo pipefail

manifest=$1
dependencies=$2
[[ -s "$dependencies" && -f "$dependencies" && ! -L "$dependencies" ]]
[[ -s "$manifest" && -f "$manifest" && ! -L "$manifest" ]]
cd -- "$(dirname -- "$manifest")"
manifest=$(basename -- "$manifest")
# Require the common two-space format, unique basenames and no path components.
LC_ALL=C awk -v manifest="$manifest" '
  !/^[0-9a-f]+  [a-zA-Z0-9][a-zA-Z0-9._+-]*$/ || length($1) != 64 { exit 1 }
  $2 == manifest || seen[$2]++ { exit 1 }
  END { if (!NR) exit 1 }
' "$manifest"
while read -r digest file || [[ -n "$file" ]]; do
  [[ -s "$file" && -f "$file" && ! -L "$file" ]]
  actual=$(shasum -a 256 -- "$file")
  [[ "${actual%% *}" == "$digest" ]]
done < "$manifest"
