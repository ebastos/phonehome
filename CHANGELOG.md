# Changelog

## 0.1.0 (local release candidate)

- Four independent, zero-capability Blood packages at pkg/{sip,sdp,rtp,g711}.
- SIP datagram and narrow SDP endpoint profiles with bounded input and typed errors.
- RTP v2 with CSRCs, header extensions, marker and padding.
- Mu-law and A-law sample conversion, plus mu-law frame helpers.
- Loopback, message and audio examples; independent consumer tests and benchmarks.

Migration from the prototype: replace the root application entry with
`loopback.main`. Import only the packages you use. Handle each package's
`Error` instead of a generic Malformed. RTP uses an owned header with optional
fields. Set Max-Forwards explicitly for SIP requests. SDP requires v=0.
