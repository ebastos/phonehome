#!/usr/bin/env bash
# Print the shared release version from a checkout, not from a Git tag.
set -euo pipefail
cd "${1:-$(dirname "$0")/..}"

manifest_version() {
    local value component='(0|[1-9][0-9]*)'
    value=$(sed -nE '/^[[:space:]]*version[[:space:]]*:/p' "$1")
    local pattern="^[[:space:]]*version[[:space:]]*:[[:space:]]*\"($component\\.$component\\.$component)\"[[:space:]]*$"
    if [[ ! $value =~ $pattern ]]; then
        echo "Expected one numeric release version in $1" >&2
        return 1
    fi
    printf '%s\n' "${BASH_REMATCH[1]}"
}

version=$(manifest_version pkg/sip/package.blood)
for package in sdp rtp g711; do
    file="pkg/$package/package.blood"
    actual=$(manifest_version "$file")
    if [[ $actual != "$version" ]]; then
        echo "$file: expected $version from pkg/sip, found $actual" >&2
        exit 1
    fi
done
printf '%s\n' "$version"
