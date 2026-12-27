# Architecture

The workspace is a distribution unit, not a runtime. Each package is a leaf
with a matching namespace, no dependencies, no host capabilities and no
background work. No library package imports an example or a sibling package.

An application chooses how to layer the protocols:

1. Read a bounded datagram and decode UTF-8 outside SIP.
2. Parse its SIP envelope. Check the expected dialog, method and content type.
3. Pass an SDP body to the endpoint extractor. Apply the application's own
   destination policy before using an advertised address.
4. Select a codec explicitly, then pass encoded bytes to RTP. The application
   owns sequence numbers, timestamps, timing, jitter handling and sockets.

The demo validates both addresses against already-bound loopback sockets.
Its single-process orchestration is intentionally not a reusable transaction
engine. Typed protocol failures surface separately from I/O and demo errors.

## Design decisions

- Keep errors local to packages. Callers can propagate a qualified error or
  match an expected variant and propagate the remaining cases.
- Prefer owned results over borrowed data across public boundaries for now.
  A future borrowed RTP view needs benchmarks and a documented lifetime.
- Keep selection of transports, authentication and cryptographic providers
  outside these packages. No package silently falls back to plaintext.
- Keep the test consumer outside the workspace: workspace resolution must
  not hide packaging mistakes. Its Git dependencies are locked in a fresh
  temporary directory for each run.
