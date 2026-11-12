# SEC-3 Linux evidence runbook

Extended suites require the separate `meh-tests` checkout. Set
`MEH_TEST_ROOT` to its path (default: the compiler's sibling `../meh-tests`)
and export `MEH_COMPILER_ROOT` when the compiler is elsewhere. For commands
below, use `export MEH_TEST_ROOT="${MEH_TEST_ROOT:-$PWD/../meh-tests}"`
from the compiler root.

SEC-3 evidence is collected manually on macOS Intel and ARM64 and Linux ARM64
and x86-64. Keep all state, keys, firmware variables, images and reports outside
the repository.

## Local Apple Silicon ARM64 guest

On an Apple Silicon Mac with Homebrew QEMU 11.1.1, create a new empty state
directory. The builder downloads the official Ubuntu 26.04 ARM64 cloud image,
verifies its SHA-256 against Ubuntu's published `SHA256SUMS`, provisions a
dedicated `sec3` account and immutable qcow2 image, and verifies LLVM 23.1,
Go, curl and ML-KEM OpenSSL in the guest before declaring it ready.

```sh
"$MEH_TEST_ROOT/scripts/build-sec3-linux-arm64-image.sh" --state /secure/sec3-arm64-state
```

The state directory is mode 0700 and contains the SSH client key, pinned guest
host key, cloud-init seed, UEFI code and variables, and image. Treat all of it
as operator-only material. The runner uses `sec3-qemu-arm64` as the SSH host-key
alias from `sec3-known-hosts`.

Run the evidence into a new, empty report directory:

```sh
"$MEH_TEST_ROOT/scripts/qemu-linux-sec3-preflight.sh" \
  --image /secure/sec3-arm64-state/ubuntu-26.04-sec3-arm64.qcow2 \
  --seed /secure/sec3-arm64-state/sec3-seed.iso \
  --uefi-code /secure/sec3-arm64-state/uefi-code.fd \
  --uefi-vars /secure/sec3-arm64-state/uefi-vars.fd \
  --ssh-user sec3 \
  --ssh-key /secure/sec3-arm64-state/sec3-client-ed25519 \
  --known-hosts /secure/sec3-arm64-state/sec3-known-hosts \
  --reports /secure/sec3-reports/linux-arm64
```

The preflight rejects non-Darwin/non-ARM64 hosts, any QEMU other than 11.1.1,
and anything without HVF. It has no TCG fallback. It copies UEFI variables and
creates a qcow2 overlay in a temporary directory; the backing image SHA-256 is
recorded before and after the run.

## Native x86-64 VPS

The native matrix account is `orb`; running from the configured operator account
uses that account's SSH key and pinned host record automatically. Do not use
`root` for the matrix. `--ssh-key` and `--known-hosts` are available only as an
explicit paired override. Both accepted VPS environments use LLVM 23.1.1; the
preflight sets `MEH_LLVM_PREFIX=/usr/lib/llvm-23` and makes no package or
alternatives change.

```sh
"$MEH_TEST_ROOT/scripts/sec3-linux-vps-preflight.sh" \
  --host yog.monster --ssh-user orb \
  --profiles 0 \
  --reports /secure/sec3-reports/linux-x86_64-yog-o0

"$MEH_TEST_ROOT/scripts/sec3-linux-vps-preflight.sh" \
  --host node1.grimdork.net --ssh-user orb \
  --profiles 1,2,3,s \
  --reports /secure/sec3-reports/linux-x86_64-node1
```

The VPS preflight refuses anything other than Linux x86-64 with Go, curl, LLVM
23.1 and an OpenSSL group list containing `X25519MLKEM768`. It streams the
checkout into a mode-0700 temporary remote directory, uses bounded SSH calls,
retrieves only reports, then removes that remote directory. The accepted x86-64
evidence used Yog for `O0` and node1 for `O1`, `O2`, `O3` and `Os`; these are
one aggregate matrix, not two separate release gates.

## Release evidence review

For acceptance, review the macOS Intel and ARM64 artefacts, the complete local
Linux ARM64 set, and the aggregate native Linux x86-64 set. The accepted x86-64
profiles are split between the operator hosts: Yog `O0`, and node1 `O1`, `O2`,
`O3` and `Os`. Check each profile's completion marker, environment metadata,
and both bootstrap and self-hosted Wycheproof summaries; each must report
10,978 executed cases and zero failures. For the local guest also compare the
before/after image hashes in `qemu-environment.txt`; they must match. Review
failure diagnostics without copying guest overlays, images, seeds, private keys
or known-hosts material into release artefacts.

The public `grimdork.net` HTTP/2 probe remains a hard release dependency. A
timeout, redirect, non-2xx result, failed `h2` ALPN, missing ML-KEM peer or
missing `completed.txt` fails SEC-3.
