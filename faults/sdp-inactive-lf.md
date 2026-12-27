---
id: sdp-inactive-lf
severity: P1
property_id: sdp-direction
status: fixed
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

From the checkout root with Blood 0.0.25, run the permanent tests against the original parser in a temporary package copy:

```sh
d=$(mktemp -d) &&
  git archive 0c3c74d pkg/sdp | tar -x -C "$d" &&
  cp pkg/sdp/line_endings_tests.blood "$d/pkg/sdp/" &&
  (cd "$d/pkg/sdp" && BLOOD_NO_VERDICT_CACHE=1 blood test -k 'line endings')
```

## Observed vs expected

Before the fix, the CRLF control returned UnsupportedMedia. LF alone returned success with port 1, failing line_endings_tests.blood:6. The ignored-field test also failed.

## Root cause and correction

The split at pkg/sdp/sdp.blood:43 left the bare LF attached to the attribute, so the exact comparisons at lines 32-35 missed it. The parser now rejects residual CR or LF before dispatching each field, including ignored ones.

## Regression gate

Run `BLOOD_NO_VERDICT_CACHE=1 blood test -k sdp-direction -k 'line endings'` on the current tree. Both regression tests and the nine canonical direction cases must pass. The tests require UnsupportedMedia and preserve ordinary sendrecv extraction.
