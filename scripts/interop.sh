#!/usr/bin/env bash
set -euo pipefail
cd "$(dirname "$0")/.."
mkdir -p build
blood build decode_g711.main -o build/decode
node -e 'process.stdout.write(Buffer.from(Array.from({length:256}, (_,i)=>i)))' > build/codes
reject_args() {
    if build/decode "$@" < build/codes > build/actual 2> build/usage; then
        echo "Unexpected decoder success: $*" >&2
        exit 1
    fi
    test ! -s build/actual
    grep -Fq 'Usage: decode' build/usage
}
reject_args typo
reject_args alaw extra
for fmt in mulaw alaw; do
    ffmpeg -loglevel error -y -f "$fmt" -ar 8000 -i build/codes -f s16le build/reference
    build/decode "$fmt" < build/codes > build/actual
    cmp build/reference build/actual
    if [[ $fmt == mulaw ]]; then
        build/decode < build/codes > build/default
        cmp build/reference build/default
    fi
    echo "$fmt: all 256 codes match FFmpeg"
done
