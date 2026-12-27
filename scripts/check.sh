#!/usr/bin/env bash
set -euo pipefail
cd "$(dirname "$0")/.."
mkdir -p build
blood check
# Blood exits zero for advice. Keep the zero-findings policy, including advice.
blood lint --json | tee build/lint.json
node -e '
    const report = require("./build/lint.json");
    if (report.count !== 0 || !Array.isArray(report.findings) || report.findings.length !== 0) {
        console.error("Expected zero Blood lint findings, including advice");
        process.exit(1);
    }
'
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
