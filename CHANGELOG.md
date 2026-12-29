# Changelog

## 0.2.0 (unreleased)

- Build with Blood 0.0.26.
- Breaking: SIP Message now takes a StartLine, Sequence and optional u8
  Max-Forwards instead of strings. Numeric headers normalize leading zeros.
  See [SIP migration examples](pkg/sip/README.md).
- Breaking: RTP Header replaces extension_profile and the byte vector
  with one optional [Extension](pkg/rtp/README.md).
- SIP enforces its datagram limit separately on input and normalized output.
- SDP now returns `UnsupportedMedia` for a bare CR or LF after the required
  `v=0\r\n` prefix. This prevents malformed line endings from hiding
  `a=inactive`. Use CRLF between lines; the final CRLF remains optional.
- External package checks now execute all four standalone clients.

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
