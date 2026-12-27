# sdp-direction

P1 | Safety | Blood native

Unsupported directions must not produce a usable endpoint, including malformed line endings.

- Evidence: pkg/sdp/README.md:6-8; pkg/sdp/sdp.blood:32-35,43-55; pkg/sdp/boundary_tests.blood:10-15.
- Generator and oracle: Cross inactive, recvonly and sendonly with ports 1, 5060 and 65535. Require UnsupportedMedia for CRLF. Separately replace the final CRLF with LF on inactive and require rejection, without prescribing the error.
- Reachability and proof boundary: Nine canonical cases pass. The isolated LF replay fails. This tests the local CRLF profile, not general SDP validity.
- Fault conditions: local data only, no environmental faults.
- Test: pkg/sdp/agony_tests.blood, filter `-k sdp-direction`.
