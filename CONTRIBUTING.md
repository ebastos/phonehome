# Contributing

Use Blood 0.0.25. Keep library code deterministic and free of host services,
FFI and sibling dependencies. Put programs in separate workspace members.
Document ownership, limits and new error cases in the affected package README.

For a protocol change, include a specification section, an independent fixture
and negative tests. For a bug, add the smallest failing regression first.
Use synthetic values rather than production call data. New features require
a clear consumer use case and a compatibility note.

Run `blood check`, `blood lint`, and `BLOOD_NO_VERDICT_CACHE=1 blood test`
while editing. Commit locally before running `bash scripts/check.sh` because
the independent consumer clones HEAD. Run `bash scripts/interop.sh` with
Node and FFmpeg. Do not commit generated binaries. Contributions are under
the repository's Apache-2.0 license.
