# Phonehome verification boundary

At 0c3c74d5483229aa968da4a259afbb438446df16, the workspace distributes four independent Blood packages. Each declares no host capabilities. The consumer composes SIP with SDP and RTP with G.711 (tests/consumer/main.blood:3-20); the tests call each library directly.

- SIP separates envelope from opaque UTF-8 body. Normalized header spacing can increase length, so successful parsing alone does not guarantee reserialization near the cap.
- SDP extracts one IPv4 destination. The application still decides whether to send. Direction checks depend on line boundaries.
- RTP separates optional sources, extension words, media and padding. G.711 transforms individual samples or ordered frames.
- State is call-local. There is no durable store, queue, shared lock, clock or retry loop. The caller owns packet ordering, timing and sockets (docs/architecture.md:1-18). No meaningful eventual-progress contract applies.
- The recent fix-history search surfaced f4dd887, which tightened exact RTP and SDP errors. Use typed errors for recognized invalid forms and paired valid controls.

Run Blood 0.0.25 with Clang locally. No demo, external consumer fetch, network service, VM, container or package install is needed. This campaign checks functional behavior, not live interoperability or full standards compliance.
