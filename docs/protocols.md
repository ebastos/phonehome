# Implemented profiles

| Reference | Implemented | Not provided |
| --- | --- | --- |
| [SIP, RFC 3261](https://www.rfc-editor.org/rfc/rfc3261) | Single complete UTF-8 datagram, typed envelope, start line and CSeq checks | Full URI grammar, streams, proxy forwarding, compact or repeated headers, authentication, transactions |
| [SDP, RFC 8866](https://www.rfc-editor.org/rfc/rfc8866) | Generate and extract one IPv4 RTP/AVP PCMU destination | General session validation, multi-stream or codec negotiation, ICE |
| [RTP, RFC 3550](https://www.rfc-editor.org/rfc/rfc3550) | RTP v2 packet framing, marker, CSRCs, raw extension, padding | Extension interpretation, RTCP, packet scheduling, jitter buffer, encryption |
| [G.711](https://www.itu.int/rec/T-REC-G.711) | Signed PCM16 conversion, mu-law and A-law | Resampling, device I/O, container formats |

These are scope statements, not conformance certifications. The audio
decoder tests cover all 512 code words against FFmpeg. Encoder tests cover
reconstruction levels and monotonicity, not a complete independent encoder
certification. SIP, SDP and RTP use hand-authored fixtures and local tests.
There is no claim of interoperability with a live PBX or carrier.
