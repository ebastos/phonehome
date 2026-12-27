# Installation and first use

Use Blood 0.0.25. The workspace pins this version; a consuming application
controls its own compiler. Follow the [Blood package guide](https://github.com/anomalyco/blood/blob/v0.0.25/docs/guide/packages.md).

From a standalone Blood application outside this workspace, choose just
the packages you need. For a local checkout with the v0.1.0 tag, set
`PHONEHOME` to its absolute path. Example for SIP:

```sh
blood pkg add "file://$PHONEHOME" --tag v0.1.0 --path pkg/sip --name phonehome.sip
blood pkg lock
blood check --frozen
```

Use a trusted checkout. The test harness permits local Git sources only in
its temporary process. Do not enable local dependency fetching globally.
After publication, replace the local Git URL with the published HTTPS Git
URL and keep the same tag, path and name. Commit your application's
`package.lock`. For a reproducible local installation exercise, run
`bash scripts/consumer.sh` in the Phonehome checkout. It checks, builds
and runs four isolated applications and a fifth with all four imports.
Both the libraries and the test clients come from the committed tree.

The complete example sources are executable documentation. See
[the combined client](../tests/consumer/main.blood) and the four individual
clients in [tests/isolated](../tests/isolated). No FFI permission or network
capability is needed to call the APIs.

## Command examples

- `blood run loopback.main`: local call simulation.
- `blood build parse_sip.main -o ./build/parse_sip`: normalize one supported
  message from stdin to stdout. This does not retain unknown headers.
- `blood build decode_g711.main -o ./build/decode`: read up to 1 MiB of
  mu-law data on stdin and emit raw signed 16-bit little-endian PCM. Pass
  `alaw` as the first argument for A-law. No WAV header is emitted.

Create the build directory with `mkdir -p build` before using these outputs.
