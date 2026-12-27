#!/usr/bin/env bash
set -euo pipefail
cd "$(dirname "$0")/.."
version=0.1.0
if [[ ${GITHUB_REF_TYPE:-} == tag && ${GITHUB_REF_NAME:-} != "v$version" ]]; then
    echo 'Release tag does not match manifest version' >&2
    exit 1
fi
for f in pkg/*/package.blood; do
    grep -Fq "version: \"$version\"" "$f"
done
test -z "$(git status --porcelain)"
mkdir -p build
name="phonehome-$version"
git archive --format=tar --prefix="$name/" HEAD | gzip -n > "build/$name.tar.gz"
cd build
shasum -a 256 "$name.tar.gz" > "$name.sha256"
shasum -a 256 -c "$name.sha256"
