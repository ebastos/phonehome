# rtp-layout

P0 | Safety | Blood native

Optional fields never shift or consume opaque media bytes.

- Evidence: pkg/rtp/README.md:8-13; pkg/rtp/rtp.blood:34-73,109-123.
- Generator and oracle: Generate 0 to 15 CSRCs, 0 to 4 extension words, byte padding and 0 to 40 payload bytes. Vary values by position. Check total size, network order of sequence 258 and profile 4660, word count, each payload byte at its expected wire offset and the decoded structure.
- Reachability and proof boundary: Includes present empty extensions and empty payloads. Not an exhaustive padding cross product or a test of scheduling.
- Fault conditions: local data only, no environmental faults.
- Test: pkg/rtp/agony_tests.blood, filter `-k rtp-layout`.
