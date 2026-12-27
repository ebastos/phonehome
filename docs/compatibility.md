# Compatibility and measurements

| Target | Current checkout |
| --- | --- |
| Blood 0.0.25, macOS ARM64 | Locally tested, native Clang build |
| Blood 0.0.25, Ubuntu 24.04 x86-64 and ARM64 | GitHub Actions jobs configured; require a green run before claiming support |
| Other Blood versions, Windows, macOS Intel and WASM | Unverified |

The compiler pin is intentional. Upgrade it in a dedicated change and run
the full consumer gate. All packages share a version. During 0.x, minor
releases may change APIs; patches are intended to preserve them. Document
breaking changes in the changelog. Never move a published tag.

## Benchmark baseline

`blood build perf.main --release -o build/perf && build/perf` after
`mkdir -p build`. Each measurement averages 10,000 operations with a
checksum. A local ARM64 run on Blood 0.0.25 measured 1,650 ns for SIP
parse, 174 ns for SDP parse, 662 ns for 160-sample PCMU encode and 153 ns
for a 160-byte RTP encode/decode round trip. This is a smoke baseline, not
a latency guarantee. Compare several runs on the same hardware and compiler
before attributing a change to code.
