#!/usr/bin/env bash
# Test the committed tree via Git, without a public remote or workspace fallback.
set -euo pipefail
cd "$(dirname "$0")/.."
tmp=$(mktemp -d)
trap 'rm -rf "$tmp"' EXIT
git clone -q --no-local --no-tags . "$tmp/repo"
tag="v$(bash scripts/version.sh "$tmp/repo")"
git -C "$tmp/repo" tag "$tag"
cp -R "$tmp/repo/tests/consumer" "$tmp/client"
export BLOOD_PKG_CACHE="$tmp/cache" BLOOD_PKG_ALLOW_LOCAL=1
for p in sip sdp rtp g711; do
    mkdir "$tmp/$p"
    cp "$tmp/client/package.blood" "$tmp/$p/"
    cp "$tmp/repo/tests/isolated/$p.blood" "$tmp/$p/main.blood"
    (
        cd "$tmp/$p"
        blood pkg add "file://$tmp/repo" --tag "$tag" --path "pkg/$p" --name "phonehome.$p"
        blood check --frozen
        blood build consumer.main --frozen -o "$tmp/$p-client"
        "$tmp/$p-client"
        echo "Isolated $p consumer passed"
    )
done
cd "$tmp/client"
for p in sip sdp rtp g711; do
    blood pkg add "file://$tmp/repo" --tag "$tag" --path "pkg/$p" --name "phonehome.$p"
done
blood pkg lock
blood check --frozen
blood build consumer.main --frozen -o "$tmp/consumer"
"$tmp/consumer"
echo "External Git consumer passed"
