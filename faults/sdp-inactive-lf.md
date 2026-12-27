---
id: sdp-inactive-lf
severity: P1
property_id: sdp-direction
status: open
engine: blood-native
seed: "fixed:inactive/port=1/final=LF"
reproducible: verified
commit: 0c3c74d5483229aa968da4a259afbb438446df16
discovered: 2026-12-27
---

# SDP accepts an inactive endpoint when the last line ends in LF

## Summary

A one-byte change makes an unsupported direction appear usable. A caller relying on the extractor could select an inactive destination. No traffic was sent.

## Violated property

Safety: [sdp-direction](../agony/properties/sdp-direction.md). The local profile specifies CRLF and one active stream (pkg/sdp/README.md:6-8 and pkg/sdp/sdp.blood:6,32-35).

## Minimal counterexample

Escaped bytes, without quotes:

```text
v=0\r\nc=IN IP4 192.0.2.1\r\nm=audio 1 RTP/AVP 0\r\na=inactive\n
```

## Active fault conditions

Pure input mutation only. Remove the final carriage return from the CRLF control.

## Exact reproduction command

From the checkout root with Blood 0.0.25, run the attached fixture in a temporary package copy:

```sh
d=$(mktemp -d) && cp -R pkg/sdp "$d/sdp" &&
  cp agony/sdp-direction-repro.blood.txt "$d/sdp/repro_tests.blood" &&
  (cd "$d/sdp" && BLOOD_NO_VERDICT_CACHE=1 blood test -k 'mixed line endings')
```

## Observed vs expected

Expected rejection. The CRLF control returns UnsupportedMedia. LF alone returns success with port 1, failing repro_tests.blood:6.

## Suspected root cause (no fix applied)

pkg/sdp/sdp.blood:43 splits only on CRLF. The remaining LF becomes part of the attribute, so the exact comparisons at lines 32-35 miss it. The endpoint is then returned at line 55.

## Suggested verification gate once fixed

Require the replay and the nine canonical direction cases to pass together. Preserve ordinary sendrecv extraction and verify rejection rather than a particular error for malformed line endings.
