# FreeBSD 15.1 ARM64 QEMU evidence

Extended suites require the separate `meh-tests` checkout. Set
`MEH_TEST_ROOT` to its path (default: the compiler's sibling `../meh-tests`)
and export `MEH_COMPILER_ROOT` when the compiler is elsewhere. For commands
below, use `export MEH_TEST_ROOT="${MEH_TEST_ROOT:-$PWD/../meh-tests}"`
from the compiler root.

This run prepares a local, immutable FreeBSD 15.1 ARM64 cloud image and runs
the complete BSD validation suite on Apple Silicon. It requires QEMU 11.1.1
with HVF and the FreeBSD `BASIC-CLOUDINIT` VHD supplied by the operator. The
source VHD is never modified.

Create the protected state directory, then prepare the guest. The builder
accepts network access only while its one-shot boot provisioner installs the
official FreeBSD packages `cmake`, `git`, `sudo`, `curl`, `ripgrep` and
`llvm23` (LLVM 23 is the minimum; FreeBSD's `llvm.sh` is an APT setup script
and cannot run there). OpenSSL and zlib are supplied by the FreeBSD base system
and are verified by compilation. Validation later uses a loopback-only SSH
forward. Use the decompressed `BASIC-CLOUDINIT` qcow2 image from FreeBSD's
ARM64 release. The builder uses six guest CPUs by default. Set `MEH_QEMU_SMP`
when a different CPU count is required; set `MEH_QEMU_READY_ATTEMPTS` only when
a different readiness limit is required.

```sh
mkdir -m 700 /Users/orb/BSD/freebsd-arm64
"$MEH_TEST_ROOT/scripts/build-freebsd-arm64-image.sh" \
  --state /Users/orb/BSD/freebsd-arm64 \
  --source-image /Volumes/Secondary/BSD/FreeBSD-15.1-RELEASE-arm64-aarch64-BASIC-CLOUDINIT-ufs.qcow2 \
  --uefi-code /Users/orb/BSD/firmware/edk2-aarch64-code.fd
```

The state directory contains the image, NoCloud seed, client key and pinned
host key. Treat it as operator-only material. On a build failure, its QEMU and
provisioner diagnostics are retained only in that protected directory.

Create a new, empty report directory outside the repository and run FreeBSD:

```sh
"$MEH_TEST_ROOT/scripts/qemu-bsd-arm64-preflight.sh" \
  --reports /Users/orb/BSD/reports/freebsd-arm64-$(date +%Y%m%d-%H%M%S) \
  --freebsd-image /Users/orb/BSD/freebsd-arm64/freebsd-15.1-arm64-meh.qcow2 \
  --freebsd-efi /Users/orb/BSD/freebsd-arm64/uefi-code.fd \
  --freebsd-ssh-user meh \
  --freebsd-ssh-key /Users/orb/BSD/freebsd-arm64/meh-client-ed25519 \
  --freebsd-known-hosts /Users/orb/BSD/freebsd-arm64/meh-known-hosts \
  --freebsd-host-key-alias meh-freebsd-arm64
```

The runner builds the bootstrap compiler, produces a fresh self-hosted compiler
with `--stdlib "$PWD/stdlib"`, then runs the light gate
(`$MEH_TEST_ROOT/toolchain/bsd_smoke_test.sh`): the language core compile-and-run suite,
the metadata syscall fixture, local TLS client/server interoperability, a
benchmark and one public HTTPS fetch. The fetch needs outbound networking, so
the runner defaults to `user,restrict=off` with only a `127.0.0.1` SSH forward;
set `MEH_BSD_FETCH=0` for a fully offline run or override the policy with
`MEH_QEMU_NETWORK_RESTRICTION=on`. The heavy coroutine and memory suites are
opt-in with `MEH_BSD_FULL=1` and are not part of the release gate. Accept the
evidence only when `completed.txt`, `environment.txt`, and matching
before/after backing-image hashes are present in the FreeBSD report.
