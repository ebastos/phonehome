---
name: phonehome
description: Use Phonehome 0.1.0 Blood packages for SIP datagrams, IPv4 PCMU endpoints, RTP packet framing and G.711 audio.
---

Read the relevant pkg/<name>/README.md before using a package. Select only
the dependencies needed. Use Blood 0.0.25, exact Git tags, caps: [] and
the tests/isolated clients for minimal examples. See tests/consumer/main.blood
for composition and examples/loopback for application-owned I/O.

Keep message parsing separate from transport. Propagate qualified errors.
Do not log private calls or automatically trust remote media destinations.
Do not assume full SIP, proxy fidelity, general SDP negotiation, encryption
or a production user agent. Run the workspace checks in CONTRIBUTING.md
when editing this repository.
