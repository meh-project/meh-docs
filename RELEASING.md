# Releasing Meh

Run this checklist manually from the compiler checkout. Retain acceptance
reports for the exact sources being released. Tagging and uploading are explicit
operator decisions; building packages does not authorise either action.

## Prerequisites

- Select the intended compiler revision and version with the operator. Releases
  use annotated `vX.Y.Z` tags; do not invent a version or create a tag implicitly.
  Only a clean checkout at that tag reports exactly `vX.Y.Z`; other builds report
  the highest version tag with `-dirty`, or `dev-dirty` without tags. This identity
  also appears in `build.Version()`; no installed VERSION file is used.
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

- Run `./package` for the six Darwin, Linux and FreeBSD ARM64/x86_64 compiler
  archives. It installs the pinned FreeBSD sysroots as needed and may replace
  checkout binaries. Provide the matching target SDK or sysroot and cover
  both glibc and musl for Linux archive validation.
  Every target produces a shared runtime bundle and offline installer under
  `dist/libraries/`. A clean release tag can resume from complete archives.
- On FreeBSD 15.1 ARM64 and AMD64, move each extracted archive to a fresh
  prefix. Run all five tools and use the installed compiler to build and run
  shared and embedded programmes with the default backend and loader settings.
  Check both providers' ELF machine, OS ABI and SONAME, the stdlib's runtime
  dependency, and the tools' `$ORIGIN/../lib` search path. Check for text
  relocations, exercise the runtime-only installer with `MEH_PREFIX` and
  confirm release resume restores the provider pair from the archive.
- For the strict signed macOS tarball and installer, run
  `./scripts/dist-signed-darwin.sh` without arguments. Provide Developer ID
  Application and Installer identities (`MEH_SIGNING_IDENTITY` and
  `MEH_INSTALLER_IDENTITY` override discovery), plus `MEH_APPLE_ID`, `MEH_TEAM_ID`
  and `MEH_APP_PASSWORD`. Missing signing/notarisation inputs must fail this path.
- Standalone `scripts/dist-tarball.sh` and `scripts/dist-pkg.sh` each run their own
  acceptance/staging gate but permit unsigned output when credentials are absent.
  Treat those outputs accordingly. The combined strict path validates/stages and
  runs memory coverage once for both products.
- Run `scripts/check-dist-archives.sh [ARCHIVE_DIRECTORY]` for contents, embedded
  version and target identity without executing cross-target binaries. Verify
  staged/extracted compiler identity and retained guides. Payloads contain bin,
  lib, essential docs and stdlib only; full language documentation is separate.
- Verify signed binaries with `codesign --verify`, installer signatures with
  `pkgutil --check-signature` and `spctl -a -v --type install`, and notarisation
  with `xcrun stapler validate`. The strict wrapper performs these checks. Tarballs
  carry signed binaries but no stapled notarisation ticket.

Follow the [distribution/signing runbook](runbooks/distribution.md) for commands,
output overrides, signing details and log locations. Install/remove according
to the [installation guide](../meh/docs/installation.md#release-packages).
For boot media and serial consoles see the
[validation guest guide](../meh/docs/validation-guests.md).

## Release notes and publication

- Keep one `changelog/vX.Y.0.md` per minor revision. Append patches as ascending
  `## vX.Y.Z` sections; do not create separate patch files. Keep features through
  v0.74.2 in [historical.md](changelog/historical.md), without old bug inventories.
  Current notes:
  [v0.78.0](changelog/v0.78.0.md).
- Use the [release-note helper](README.md#release-note-helper) when concatenating
  history. Its directory argument overrides `MEH_DOCS_ROOT`, then checkout-local
  `changelog` is the fallback.
- After all gates pass, obtain the explicit operator decision to tag and upload.
  Passing a tag to `scripts/dist-signed-darwin.sh vX.Y.Z` uploads to that existing
  release and requires authenticated `gh`; omit it for build/verification only.
