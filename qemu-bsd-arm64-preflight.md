# FreeBSD ARM64 QEMU validation

Extended suites require the separate `meh-tests` checkout. Set
`MEH_TEST_ROOT` to its path (default: the compiler's sibling `../meh-tests`)
and export `MEH_COMPILER_ROOT` when the compiler is elsewhere. For commands
below, use `export MEH_TEST_ROOT="${MEH_TEST_ROOT:-$PWD/../meh-tests}"`
from the compiler root.

Phase 1 validates a prepared FreeBSD ARM64 guest on Apple Silicon. It requires
Darwin ARM64, QEMU 11.1.1 and HVF; there is no TCG fallback. x86_64 BSD guests
are deliberately out of scope. Rosetta does not accelerate arbitrary BSD guest
kernels or userlands. Manual native x86_64 verification supplies the evidence for FreeBSD
x86_64; NetBSD and OpenBSD are not v1.0.0 targets because neither platform
packages LLVM 23.

Prepare the external image with SSH enabled and CMake, Clang, LLVM 23.1 or
newer, OpenSSL and zlib already installed. Supply an SSH account, private key,
pinned `known_hosts` file and host-key alias for the guest. No packages are
installed and the guest has no external network access during validation. The
`--freebsd-efi` value is an ARM64 EDK II UEFI firmware flash image, such as
`/Users/orb/BSD/firmware/edk2-aarch64-code.fd`; it is not an operating system
`BOOTAA64.EFI` loader.

Use the dedicated [FreeBSD ARM64 evidence runbook](freebsd-arm64-qemu.md) to
prepare the image and run the gate.

```sh
"$MEH_TEST_ROOT/scripts/qemu-bsd-arm64-preflight.sh" --reports /secure/meh-bsd-reports \
  --freebsd-image /secure/freebsd-arm64.qcow2 --freebsd-efi /Users/orb/BSD/firmware/edk2-aarch64-code.fd \
  --freebsd-ssh-user meh --freebsd-ssh-key /secure/freebsd.key \
  --freebsd-known-hosts /secure/freebsd.known-hosts --freebsd-host-key-alias meh-freebsd-arm64
```

The runner detects the backing-image format, hashes it before and after the
run, and uses only a disposable qcow2 overlay. Evidence is written as
`run.log`, `environment.txt` and `completed.txt`. It never reports the overlay,
firmware, private key or known-hosts file. A pass requires the guest to complete
the bootstrap, the self-hosted build and the light gate
(`$MEH_TEST_ROOT/toolchain/bsd_smoke_test.sh`): the language core suite, the metadata
syscall fixture, local TLS interoperability, a benchmark and a public HTTPS
fetch. The heavy coroutine and memory suites are opt-in with `MEH_BSD_FULL=1`.

The guest toolchain is FreeBSD's official `llvm23` package. The ARM64 guest also
proves that its compiler emits both amd64 and arm64 objects
(`tests/toolchain/platform_targets_test.sh`), and a FreeBSD amd64 executable is
cross-linked from the host with `tests/toolchain/bsd_cross_link_test.sh` and an
extracted official `base.txz` sysroot (`MEH_FREEBSD_AMD64_SYSROOT`).
