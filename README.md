# Phonehome

Four independent VoIP building blocks written in Blood. Use them to read a
SIP message, extract a PCMU destination, frame an RTP packet or convert
G.711 samples. No sockets, clocks, FFI, runtime setup or dependencies in
the library packages. All four declare `caps: []`.

**Experimental, unreleased.** This checkout has breaking changes since
`v0.1.0`; see the [migration notes](CHANGELOG.md). These are bounded protocol profiles, not a SIP
proxy, a softphone, a full SDP negotiator or a secure media stack.

| Package | Public API and limits | Independent example |
| --- | --- | --- |
| [phonehome.sip](pkg/sip/README.md) | SIP/2.0 UTF-8 datagrams | [Parse one message](examples/parse_sip/main.blood) |
| [phonehome.sdp](pkg/sdp/README.md) | One IPv4 PCMU destination | [Read a destination](tests/isolated/sdp.blood) |
| [phonehome.rtp](pkg/rtp/README.md) | RTP v2 headers and opaque bytes | [Read a packet](tests/isolated/rtp.blood) |
| [phonehome.g711](pkg/g711/README.md) | Mu-law and A-law | [PCM16LE decoder](examples/decode_g711/main.blood) |

**SDP line endings:** Use CRLF (`\r\n`) between lines. The parser rejects
bare CR or LF, even in fields it otherwise ignores. The final line does
not need a trailing CRLF. See the [SDP profile](pkg/sdp/README.md#line-endings-in-the-phonehome-profile).

## Try it

Use Blood 0.0.26 and Clang. Run these from the checkout:

```sh
blood check
blood test
blood run loopback.main
```

The demo binds only ephemeral loopback sockets. It negotiates addresses,
sends 50 synthetic audio packets, verifies 8,000 samples and hangs up.
No microphone, provider, external destination or sound output is involved.

See [installation](docs/getting-started.md), [architecture](docs/architecture.md),
[protocol coverage](docs/protocols.md), [compatibility](docs/compatibility.md)
and [release notes](CHANGELOG.md). The [standalone consumer](tests/consumer/main.blood)
shows how to compose all four packages using only their public interfaces.

## Development

Run `bash scripts/check.sh` on a clean commit with Node.js installed for
the JSON lint gate. Run `bash scripts/interop.sh` with Node.js and FFmpeg
installed for an independent audio comparison.
Read [CONTRIBUTING.md](CONTRIBUTING.md) before changing the API.

Licensed under [Apache-2.0](LICENSE). See [SECURITY.md](SECURITY.md)
for data handling and reporting guidance.
