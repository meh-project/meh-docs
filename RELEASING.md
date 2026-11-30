# Releasing Meh

Use the paired commands in the [distribution and signing guide](runbooks/distribution.md) for the selected version. Retain acceptance reports for the exact sources being released.

## Prerequisites

- Select the intended compiler revision and version with the operator. Releases
  use annotated `vX.Y.Z` tags; do not invent a version or create a tag implicitly.
  Development identities include the commit and UTC build date. This identity also appears in `build.Version()`.
- Follow [installation and toolchain requirements](../meh/docs/installation.md#toolchain-prerequisites).
  Use matching compiler, runtime and standard-library inputs. Darwin, Linux
  and FreeBSD default to native code generation on ARM64 and AMD64. Ennui
  defaults to native code generation on ARM64. Select
  `MEH_BACKEND=llvm` for explicit LLVM controls. Native hosted builds require
  the matching target SDK or sysroot. Use external tools for explicit compiler
  or linker overrides and signed distribution.
- Provide sibling meh-bootstrap and meh-tests checkouts. Export `MEH_TEST_ROOT`
  (normally `$PWD/../meh-tests`) and `MEH_COMPILER_ROOT` if the compiler lives
  elsewhere. Build fresh bootstrap and self-hosted compilers before acceptance.

## Required acceptance gates

- **Self-hosting:** distribution scripts force three balanced builds with
  independent fresh caches. Normalised second/third outputs must match; build,
  normalisation, hash or comparison failure stops packaging. Staged and extracted
  compiler payloads must match the validated compiler. Benchmark timings are
  optional and do not replace this gate.
  Block external compilers, assemblers and linkers on macOS and Linux ARM64
  and AMD64. Cover glibc and musl on both Linux architectures.
- **Native memory:** run `tests/memory/run.sh COMPILER` on native Linux and macOS,
  each on x86_64 and ARM64, with `MEH_MEMORY_REPORT_DIR` selecting retained reports.
  Include reject, leak, ownership, pool and coroutine stress coverage. Distribution
  scripts also run this gate with the validated compiler before staging.
- **HTTP/TLS and crypto:** run `$MEH_TEST_ROOT/toolchain/http_release_test.sh`
  against the fresh bootstrap compiler; it exercises both stages. Run full
  `$MEH_TEST_ROOT/wycheproof/run.sh COMPILER full REPORT_DIR` for bootstrap and
  self-hosted compilers. Repeat on required native platforms. Optional HTTP smoke
  probes use `MEH_ALLOW_NETWORK_TESTS=1`.
- **SEC-1/2/3:** retain supervised certificate checks, generated-code review and
  the full regression/interoperability matrix. Set `MEH_TEST_RUNTIME_ARGS='--runtime full'`
  for self-hosted network fixtures. SEC-3 requires both compiler stages and all
  five profiles on native macOS Intel/ARM64, native Linux x86_64 and Apple Silicon
  Ubuntu ARM64 QEMU/HVF. Its public HTTP/2 probe is mandatory; optional HTTP smoke
  tests do not replace it. Follow the [security contract](security.md)
  and [Linux evidence runbook](sec3-qemu-runbook.md); passing tests or inventories
  alone do not constitute generated-code review or certification.
- **FreeBSD:** use a cross-built compiler on ARM64 and AMD64. On FreeBSD
  AMD64, run `tests/toolchain/stage2_runtime_matrix_test.sh`
  with the bootstrap compiler, then `tests/toolchain/syscall_metadata_test.sh`,
  `tests/concurrency/coro_arena_stress_test.sh` and `tests/memory/run.sh` with the
  cross-built compiler. For ARM64 follow the
  [preflight](qemu-bsd-arm64-preflight.md)
  and [guest evidence contract](freebsd-arm64-qemu.md): the light gate and report/image
  hashes are mandatory; heavy memory/coroutine suites remain opt-in.

See [test selection and evidence retention](test-inventory.md) for detailed
procedures. Keep failures, revision/toolchain/platform metadata, artefact hashes
and guest backing-image hashes; keep credentials and images outside artefacts.

## Package and verify

Build the portable archives with `./package`. The [distribution and signing guide](runbooks/distribution.md) describes the notarised Mac installers, paired tags, archive checks and resumable draft uploads. Follow the [installation guide](../meh/docs/installation.md#release-packages) for the installed layout.

## Release notes and publication

- Keep one `changelog/vX.Y.0.md` per minor revision. Append patches as ascending
  `## vX.Y.Z` sections; do not create separate patch files. Keep features through
  v0.74.2 in [historical.md](changelog/historical.md), without old bug inventories.
  Current notes:
  [v0.79.0](changelog/v0.79.0.md).
- Use the [release-note helper](README.md#release-note-helper) when concatenating
  history. Its directory argument overrides `MEH_DOCS_ROOT`, then checkout-local
  `changelog` is the fallback.
- Run `./release vX.Y.Z` from Meh for the selected version. Both repositories receive an annotated tag, and the single public release records both revisions.
