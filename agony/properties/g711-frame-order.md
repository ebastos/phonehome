# g711-frame-order

P0 | Safety | Blood native

Mu-law frames preserve sample count, order and code identity except for signed zero normalization.

- Evidence: pkg/g711/g711.blood:27-39; pkg/g711/reference_tests.blood:3-26.
- Generator and oracle: Walk octets in strides of 73 with varying start and length 0 to 320. Compare each decoded position with scalar decoding and re-encoded bytes with original codes, mapping 127 to 255.
- Reachability and proof boundary: Includes empty frames and all octets. Scalar reference is shared; existing reference vectors provide separate decoder evidence. No A-law frame API tested.
- Fault conditions: local data only, no environmental faults.
- Test: pkg/g711/agony_tests.blood, filter `-k g711-frame-order`.
