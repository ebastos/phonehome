#!/usr/bin/env bash
# Test the committed tree via Git, without a public remote or workspace fallback.
set -euo pipefail
cd "$(dirname "$0")/.."
tmp=$(mktemp -d)
trap 'rm -rf "$tmp"' EXIT
git clone -q --no-local --no-tags . "$tmp/repo"
git -C "$tmp/repo" tag v0.1.0
cp -R tests/consumer "$tmp/client"
export BLOOD_PKG_CACHE="$tmp/cache" BLOOD_PKG_ALLOW_LOCAL=1
cd "$tmp/client"
for p in sip sdp rtp g711; do
    blood pkg add "file://$tmp/repo" --tag v0.1.0 --path "pkg/$p" --name "phonehome.$p"
done
blood pkg lock
blood check --frozen
blood build consumer.main --frozen -o "$tmp/consumer"
"$tmp/consumer"
echo "External Git consumer passed"
