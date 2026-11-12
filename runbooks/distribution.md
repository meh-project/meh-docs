# Distribution and signing

Run commands from the compiler checkout. For required acceptance and explicit
tag/upload decisions, use the [release checklist](../RELEASING.md).

## Local signed macOS package

The `scripts/dist-signed-darwin.sh` wrapper builds both the tarball and the
`.pkg` on macOS with signing and notarization, reading the Developer ID
certificates from your login keychain. It is the strict release path: it
**fails rather than ship unsigned artifacts**, and verifies both products
before finishing. Run without arguments to build and verify, or with a release
tag to also attach them to that release:

```sh
# Build a signed, notarized macOS tarball + pkg.
./scripts/dist-signed-darwin.sh

# ... then attach them to an existing release (requires the tag to exist and
# gh to be authenticated).
./scripts/dist-signed-darwin.sh v0.73.0
```

Before it builds, the wrapper needs:

- a **Developer ID Application** identity (from the keychain or
  `MEH_SIGNING_IDENTITY`), used to codesign the tarball's `bin/mehc` and
  `bin/mehshape` and `bin/mob`;
- a **Developer ID Installer** identity (from the keychain or
  `MEH_INSTALLER_IDENTITY`), used to sign the package — the single signing
  step for a `.pkg`; and
- `MEH_APPLE_ID`, `MEH_TEAM_ID` and `MEH_APP_PASSWORD`, to notarize and staple
  the package afterwards.

The package is signed in one step with `productsign`, then notarized and
stapled — the enclosed binary does not need its own signature for Gatekeeper to
accept the installer. The wrapper then verifies the results with
`codesign --verify`, `spctl -a -v --type install`, `pkgutil --check-signature`
and `xcrun stapler validate`, exiting non-zero on any failure. The binary in
the tarball is codesigned, but a tarball cannot carry the notarization ticket,
so tarball users may need to remove the quarantine attribute after unpacking —
the `.pkg` is the fully notarized, user-friendly install.

Every distribution build runs the shared self-hosting gate: three successive
forced `--opt=balanced` builds, each with its own temporary cache. The second and third
outputs must match exactly, except that Mach-O UUIDs and signing metadata are
normalised. Failed builds, normalisation, hashes or comparisons stop packaging.
The benchmark uses the same implementation; its optional timing samples remain
outside the packaging gate.

The combined signed macOS command validates and stages once, runs memory
coverage once, then creates both artefacts from that stage. Each standalone
command validates independently. Staged and extracted packaged compilers must
match the validated compiler, accounting for Mach-O signing metadata. Build logs,
memory reports and gate timings remain under `BUILD_DIR/verification.*` (by
default `build/dist/verification.*`). Benchmark logs remain in the temporary
directory printed by its runner. Disposable caches may be removed after review.

The repository-root `package` script creates the six portable compiler
archives below, where `<version>` is derived from the checkout:

- `dist/meh-<version>-darwin-arm64.tgz`
- `dist/meh-<version>-darwin-x86_64.tgz`
- `dist/meh-<version>-linux-arm64.tgz`
- `dist/meh-<version>-linux-x86_64.tgz`
- `dist/meh-<version>-freebsd-arm64.tgz`
- `dist/meh-<version>-freebsd-x86_64.tgz`

Each platform that links the Meh libraries dynamically also gets a runtime
distribution, because a program built with Meh needs those two libraries and
nothing else from this project. These are additional to the compiler archives,
and the FreeBSD targets skip them because they link both libraries statically:

- `dist/libraries/meh-runtime-<platform>-<arch>.tgz`
- `dist/libraries/install-meh-runtime-<platform>-<arch>.sh`

The installer embeds its own archive, so installing the shared libraries needs
no download and no network. It refuses to run on the wrong platform and
installs into `${MEH_PREFIX:-/usr/local/meh}/lib`, which the caller may need to
run with `sudo`. It lives in its own directory so `check-dist-archives.sh` only
sees the compiler archives.

Check the contents and embedded compiler identity of every generated archive
with `scripts/check-dist-archives.sh`. It checks the packaged version and
target OS/architecture without executing cross-target binaries; pass a
different archive directory as its first argument when needed.

Run it as `./package` from any working directory. Set `MEHC` to select the
compiler driver; otherwise `mehc` must be on `PATH`. All six targets require
Clang, LLVM tools and LLD. Linux cross-builds also require the matching musl
toolchain or sysroot; the script installs the pinned FreeBSD 15.1 sysroots with
`mehc tool install` into the plugin cache (`MEH_PLUGIN_DIR` overrides its path).
The script forces every build. It packages macOS ARM64 first, before sysroot
downloads, then macOS x86-64, Linux ARM64 and x86-64, and FreeBSD ARM64 and
x86-64. FreeBSD packages embed the Meh runtime and standard library using
`--static-runtime --static-stdlib`. Cross-builds replace the checkout binaries;
the script retains a separate copy of its compiler driver for the whole run.

`scripts/dist-tarball.sh` and `scripts/dist-pkg.sh` build one artifact each and
sign when the relevant identity/credentials are present, but stay permissive —
without them they produce unsigned artifacts. All of the scripts
honour `MEH_PREFIX`, `BUILD_DIR`, `STAGE_DIR`, `TARBALL_OUTPUT`/`PKG_OUTPUT`
(and `OUTPUT`), and the signing variables below.
Each payload is one Meh root containing `bin/`, `lib/`, `docs/` and `stdlib/`;
`README.md` is in `docs/`, and `lib/` holds the shared runtime and standard
library. It contains no compiler-specific `share/` or `scripts/` tree.

### Signing environment

| Variable                 | Meaning                                              |
|--------------------------|------------------------------------------------------|
| `MEH_SIGNING_IDENTITY`   | Override the Developer ID Application identity for `codesign`. |
| `MEH_INSTALLER_IDENTITY` | Override the Developer ID Installer identity for the pkg.      |
| `MEH_APPLE_ID`           | Apple ID used by `notarytool`.                       |
| `MEH_TEAM_ID`            | Apple Developer team ID.                             |
| `MEH_APP_PASSWORD`       | App-specific password for notarization.              |

When no identity resolves and the credentials are unset, packaging still
completes with unsigned artifacts, so the scripts double as a dry run.
