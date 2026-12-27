# sdp-destination

P0 | Safety | Blood native

A single PCMU endpoint survives normalization; a second media line cannot silently win.

- Evidence: pkg/sdp/README.md:6-8; pkg/sdp/sdp.blood:37-55.
- Generator and oracle: Compose dotted decimal text with host octet seed modulo 256 and port 1 + seed modulo 65535. Compare parsed fields directly before reserialization. Append the same media line and require UnsupportedMedia.
- Reachability and proof boundary: Covers both port extremes and all last octets, not every address/port pair or destination policy.
- Fault conditions: local data only, no environmental faults.
- Test: pkg/sdp/agony_tests.blood, filter `-k sdp-destination`.
