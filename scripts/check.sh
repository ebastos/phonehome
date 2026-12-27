#!/usr/bin/env bash
set -euo pipefail
cd "$(dirname "$0")/.."
mkdir -p build
blood check
blood lint 2>&1 | tee build/lint.log
grep -Fxq 'ok: 0 lint findings' build/lint.log
BLOOD_NO_VERDICT_CACHE=1 blood test
blood build loopback.main --release -o build/loopback
build/loopback
blood build parse_sip.main -o build/parse_sip
printf 'SIP/2.0 200 OK\r\nVia: SIP/2.0/UDP host\r\nFrom: a\r\nTo: b\r\nCall-ID: abc\r\nCSeq: 2 BYE\r\nContent-Length: 0\r\n\r\n' > build/message
build/parse_sip < build/message > build/received
cmp build/message build/received
blood build decode_g711.main -o build/decode
blood build perf.main --release -o build/perf
build/perf
bash scripts/consumer.sh
