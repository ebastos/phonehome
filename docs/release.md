# Release procedure

1. Run `version=$(bash scripts/version.sh)` and check its exit status.
   The SIP manifest is canonical. The script verifies the three other
   manifests; the archive and test consumer derive their version from it.
   Review the workspace toolchain, examples and changelog. Verify the Git
   tree is clean and the intended release commit is on main.
2. Run `bash scripts/check.sh` and `bash scripts/interop.sh`. The Git
   consumer checks committed files, not uncommitted edits.
3. Run `bash scripts/archive.sh`. It writes a source archive and SHA-256
   file under build/. Verify it from that directory with
   `shasum -a 256 -c "phonehome-$version.sha256"`.
4. Confirm the repository owner, visibility, reporting channel and license.
   Push main only with authorization. Wait for the Linux and macOS checks.
5. Verify the annotated version tag names that same commit before pushing it.
   The tag workflow reruns CI and uploads a source artifact. It does not
   create a public release or publish to any registry.
6. Verify installation over the remote Git URL from a fresh client before
   announcing availability. Attach the workflow artifact and checksum to
   the release. Submit to Awesome Blood only after publication and approval.

For later releases update the four manifests and release notes together.
Do not replace existing published tags.
