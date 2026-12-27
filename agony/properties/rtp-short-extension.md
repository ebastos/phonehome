# rtp-short-extension

P1 | Reachability | Blood native

Increasing only the advertised extension length past the packet must reach InvalidExtension.

- Evidence: pkg/rtp/rtp.blood:87-97; pkg/rtp/options_tests.blood:25-32.
- Generator and oracle: Construct raw packets for all 16 source counts and 1 to 8 words. Require successful empty payload first, then advertise one additional word without extending the packet.
- Reachability and proof boundary: 128 paired controls and mutations. No padding or media bytes available to absorb the extra word.
- Fault conditions: local data only, no environmental faults.
- Test: pkg/rtp/agony_tests.blood, filter `-k rtp-short-extension`.
