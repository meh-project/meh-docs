# Compiler findings and current limits

These are verified compiler findings. The compiler's TODO.md remains the
authority for unfinished work.

## Correctness

Float32 declarations retain the established widened storage; explicit float32
conversions still round through binary32. Shared branch declarations are checked
against the analysed binding type before hoisting, using existing assignment
rules. LLVM C boundaries preserve declared narrow signed/unsigned results and
canonical boolean exports. Script-binding, branch-outcome and direct C controls
pass for the repaired cases. Basic/minimal freestanding LLVM arithmetic and
object fixtures also verify and link against their diagnostic providers. Literal
nil class arguments now use the C parameter's pointer type in LLVM; native ARM64
and LLVM borrowed-result controls pass with zero leaks.
Heap helper calls preserve promoted homes before overwriting ABI argument
registers; native class-field execution and volatile-register clobber controls pass.
Source functions shadowing basic/minimal provider names now use distinct
`mehfn.main.*` symbols; independent LLVM AMD64/ARM64 controls verify them.

Owned field slots are cleared before teardown callbacks, with C/LLVM controls
verifying child cleanup before parent storage is freed.
LLVM now releases shared branch record slots and distinguishes frame storage
from heap-owned minimal records during replacement, moves and cleanup.
String slices hold their source through bound evaluation, including field
replacement and suspended calls. ARM64/LLVM controls cover normal and cancelled
slices, with implicit string cleanup preserved in manual functions.

CRC primitives require integer operands. Native amd64 byte/word updates now
pass the C oracle and LLVM O0/O2 controls, including widened intermediates.
ARM native/LLVM lowering now preserves those intermediates too: for example,
`uint64(rawCRC32Byte(0x100000000,0,0xEDB88320))` is `0x1000000`, previously
zero on ARM. This intentional correction leaves canonical checksum vectors
unchanged. Stores, explicit uint32 conversions and uint32 returns still narrow.

WASI analysis, bridge assembly and executable zero-frame/coroutine identity
contracts pass. Native frame depth is unchanged; full WASI programme acceptance
remains a separate gate.

## Native amd64

macOS, Linux and FreeBSD AMD64 use the checked native backend by default
for hosted builds. To select it explicitly, set `MEH_BACKEND=amd64-native`
and `MEH_AMD64_CALLABLE_ABI=checked`. Set `MEH_BACKEND=llvm` for LLVM.

| Area | Available | Remaining |
| --- | --- | --- |
| CPU lowering | Scalar arithmetic, raw/checked integer lanes, byte/raw-memory operations and nested plain records. | Remaining instruction families and general value layouts. |
| Ownership | Automatic lifetimes for supported classes, records, collections, globals and closures, including weak class fields and `@manual` ownership (`manualSlice`, `manualSliceField`, `manualTuple`, `manualInterface`). Shared mid-level ownership classification and unified `ScalarExpressionTypes` (`compact` vs full) replace per-backend opt-in flags. | Remaining managed fields and general module initialisation. |
| Calls | Supported SysV scalar, record (including `error`, `list`, `map` and `set`) and handle boundaries, including borrowed and owned managed callbacks. Hosted macOS and Linux builds accept declared C and C++ sources. macOS also accepts Objective-C and Objective-C++. | General aggregate and callable ABI combinations and recursive target graphs. |
| Hosted runtime | Embedded and shared runtime and standard-library providers on macOS, Linux and FreeBSD, with coroutine and channel support for accepted layouts, including Linux AMD64 parked-stack compaction for channel and `select` queues when published slots live off-stack. | Shared-provider compiler self-hosting and wider runtime coverage. |
| Targets | macOS, Linux and FreeBSD hosted executables (including sysroot-free dynamic ELF cross-linking for pure-Meh targets via synthetic CRT and shared-library stubs), Linux minimal executables, freestanding emission and scalar NetBSD/OpenBSD objects. | Wider platform and runtime acceptance. |
| Build tools | Native assembly sidecars, source breakpoints, unwind tables and `-D`/`--define` assembly preprocessor macros for `.s`/`.S` sources. macOS emits dSYM bundles. Hosted signed overflow checks with `--sanitize=undefined`, libc interception with `--sanitize=address`, and data-race detection with `--sanitize=thread`. Pre-analysis build replay (Darwin, Linux, FreeBSD), target/ABI/toolchain cache isolation, derived compiler compatibility keys alongside `--cache-compiler-epoch`, CPU/memory-budgeted native jobs (preserving `MEHPROCS` and `--workers`), and eager ELF encoding buffer release. | Further sanitiser coverage. |

Use `--static-runtime --static-stdlib` to embed both providers in a hosted build.
Use `--shared-runtime external` to link both native shared providers. Native
builds use the installed pair, and cross builds can build the matching pair.
Add `--static-stdlib` to embed the stdlib and keep the runtime shared.
Release builds use `--runtime auto`. Use `--runtime full`
when runtime diagnostics such as leak reporting are needed. Unsupported
combinations are rejected during the build.
Linux also supports hosted client objects with `MEH_BACKEND_OBJECT_ONLY=1`
and `--runtime full`, and minimal executables with `--runtime minimal` and a
linker script that supplies the heap bounds.
Use `--runtime none` to build native static libraries for scalar C callers and
shared libraries for scalar C and Meh callers on macOS, Linux and FreeBSD AMD64.
Libraries that share an external runtime with their Meh caller can pass and
return managed strings and opaque class handles, including calls made by
coroutines. The provider destroys an opaque class when its last reference is
released. Declare that class with an empty body in the consumer.

Native builds of the compiler run on macOS amd64 via Rosetta and on Linux
amd64. For runtime ABI 6, the second and third native compiler generations
matched byte for byte on a Linux amd64 host with embedded providers and LLVM
code-generation tools blocked. The third generation built and ran a hosted
programme on the same machine.

Performance parity and 2 GB builds remain open.

## Open acceptance gates

The native ARM64 shared runtime and standard library have passed hosted
execution on macOS and Linux. The macOS suite checks ownership, cancellation,
provider cache reuse and ABI rejection. Linux runs under QEMU and also checks
four-worker scheduling, static runtime archive reuse and calls from C into a
native archive. Hosted ARM64 executables have source-line and unwind information
and native assembly sidecars on both platforms. Signed overflow checks and
AddressSanitizer libc interception run on macOS and Linux ARM64. Opaque class
handles passed through a shared library use provider-side destruction. Hosted ownership fixtures run on all four native targets and
exercise cancellation during argument and expression evaluation, return value
evaluation, deferred cleanup and destruction. Linux amd64 tests with a shared
runtime cover two, four and ten workers.

ARM64's full LLVM call-contract optimisation exceeded its existing timeout;
that is not a functional pass. Broader Linux scheduler coverage, provider cache
invalidation and isolated installation, full WASI execution, the supported-host
matrix and the constrained 2 GB cold build remain outstanding. Missing hosts
and failed/timed-out harnesses remain explicit gaps.

## Useful reproduction entry points

Use the maintained `tests/toolchain/amd64_*_test.sh` harnesses with a fresh
compiler, matching stdlib and the required execution host or runner. Record,
string/ownership and callback harnesses contain independent C/LLVM controls.
Compiler fixpoints use `scripts/selfhost-lib.sh`; the release checklist covers
platform acceptance. Keep generated evidence in the temporary build workspace.
