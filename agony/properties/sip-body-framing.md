# sip-body-framing

P0 | Safety | Blood native

SIP preserves the typed envelope and body, counts UTF-8 bytes and rejects trailing bytes.

- Evidence: pkg/sip/README.md:6-12; pkg/sip/sip.blood:128-139,175-185.
- Generator and oracle: Build 0 to 64 fragments cycling through é, CRLF pairs, 界 and x. Sum known widths 2/4/3/1 independently of string length. Check the header and parsed message, then append x and require InvalidLength.
- Reachability and proof boundary: Empty and embedded delimiters included; small responses only, not maximum wire sizes.
- Fault conditions: local data only, no environmental faults.
- Test: pkg/sip/agony_tests.blood, filter `-k sip-body-framing`.
