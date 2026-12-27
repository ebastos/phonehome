# sdp-direction

P1 | Safety | Blood native

Unsupported directions must not produce a usable endpoint, including malformed line endings.

- Evidence: pkg/sdp/README.md:6-8; pkg/sdp/sdp.blood:32-35,43-55; pkg/sdp/boundary_tests.blood:10-15.
- Generator and oracle: Cross inactive, recvonly and sendonly with ports 1, 5060 and 65535. Require UnsupportedMedia for CRLF, an inactive line ending in LF and bare separators in ignored fields.
- Reachability and proof boundary: Nine canonical cases and two regression tests pass. A valid sendrecv endpoint still parses with or without a final CRLF. This tests the local profile, not general SDP validity.
- Fault conditions: local data only, no environmental faults.
- Tests: pkg/sdp/agony_tests.blood and pkg/sdp/line_endings_tests.blood. Run `blood test -k sdp-direction -k 'line endings'`.
