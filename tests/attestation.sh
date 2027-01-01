#!/usr/bin/env bash
set -euo pipefail

verify="$PWD/.github/actions/attest-release/verify.sh"
work=$(mktemp -d)
trap 'rm -rf -- "$work"' EXIT
cd "$work"
mkdir dist
printf 'fixture\n' > dist/app_arm64.zip
printf 'archive\n' > dist/linux-amd64.tar.gz
printf 'module example.com/fixture\n' > go.mod
printf 'version = 4\n' > Cargo.lock
(cd dist && shasum -a 256 app_arm64.zip linux-amd64.tar.gz) > dist/SHA256SUMS
bash "$verify" dist/SHA256SUMS Cargo.lock
cp dist/SHA256SUMS dist/sha256sums.txt
bash "$verify" dist/sha256sums.txt go.mod

reject() {
  if bash "$verify" dist/SHA256SUMS "$1"; then
    echo "Unexpected acceptance of $2" >&2
    exit 1
  fi
}
reject missing.lock 'missing dependency file'
: > dist/SHA256SUMS
reject Cargo.lock 'empty manifest'
echo 'abc  app_arm64.zip' > dist/SHA256SUMS
reject Cargo.lock 'invalid digest'
cat dist/sha256sums.txt dist/sha256sums.txt > dist/SHA256SUMS
reject go.mod 'duplicate subjects'
sed 's|app_arm64.zip|../dist/app_arm64.zip|' dist/sha256sums.txt > dist/SHA256SUMS
reject Cargo.lock 'path traversal'
cp dist/sha256sums.txt dist/SHA256SUMS
mv dist/app_arm64.zip original
reject Cargo.lock 'missing artifact'
ln -s ../original dist/app_arm64.zip
reject go.mod 'symlink'
mv -f original dist/app_arm64.zip
echo changed >> dist/linux-amd64.tar.gz
reject go.mod 'modified artifact'
