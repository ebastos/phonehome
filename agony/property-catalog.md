---
sut_path: .
commit: 0c3c74d5483229aa968da4a259afbb438446df16
updated: 2026-12-27
scope: "Repo only"
mode: free-local
---

# Phonehome property catalog

Six properties across four packages: four P0 and two P1. All use native Blood tests with high confidence in the documented local profiles. See [system boundary](sut-analysis.md) for exclusions. No liveness or P2 property was needed.

| Property | Priority | Class | Contract | Result |
|---|---|---|---|---|
| [sip-body-framing](properties/sip-body-framing.md) | P0 | Safety | SIP preserves the typed envelope and body, counts UTF-8 bytes and rejects trailing bytes. | Passed |
| [sdp-destination](properties/sdp-destination.md) | P0 | Safety | A single PCMU endpoint survives normalization; a second media line cannot silently win. | Passed |
| [sdp-direction](properties/sdp-direction.md) | P1 | Safety | Unsupported directions must not produce a usable endpoint, including malformed line endings. | [LF failed](../faults/sdp-inactive-lf.md) |
| [rtp-layout](properties/rtp-layout.md) | P0 | Safety | Optional fields never shift or consume opaque media bytes. | Passed |
| [rtp-short-extension](properties/rtp-short-extension.md) | P1 | Reachability | Increasing only the advertised extension length past the packet must reach InvalidExtension. | Passed |
| [g711-frame-order](properties/g711-frame-order.md) | P0 | Safety | Mu-law frames preserve sample count, order and code identity except for signed zero normalization. | Passed |

## Replay from repository root

```sh
export BLOOD_NO_VERDICT_CACHE=1 BLOOD_TEST_TIMEOUT_MS=10000
blood check
blood test
blood test -k agony --seeds 0:1024
blood test -k agony --seeds 65024:512
```

All 33 default tests passed, including the two fixed matrices. Seed mode selects only the other four new properties: 1,536 seeds each, 6,144 passing cases total. Repeated inputs are possible. The separate failing replay is not part of the default suite. These are finite checks, not proofs.
