# Compiler findings and current limits

These are verified compiler findings as of **v0.93.0**. The compiler's
[TODO.md](../meh/TODO.md) remains the authority for unfinished implementation
work.

## Correctness

Float32 declarations retain the established widened storage; explicit float32
conversions still round through binary32. Shared branch declarations are checked
against the analysed binding type before hoisting, using existing assignment
rules. LLVM C boundaries preserve declared narrow signed/unsigned results and
canonical boolean exports. Script-binding, branch-outcome and direct C controls
pass for the repaired cases. Basic/minimal freestanding LLVM arithmetic and
object fixtures also verify and link against their diagnostic providers. Literal
nil class arguments use the C parameter's pointer type in LLVM; native ARM64
and LLVM borrowed-result controls pass with zero leaks.
Heap helper calls preserve promoted homes before overwriting ABI argument
registers; native class-field execution and volatile-register clobber controls pass.
Source functions shadowing basic/minimal provider names use distinct
`mehfn.main.*` symbols; independent LLVM AMD64/ARM64 controls verify them.

Owned field slots are cleared before teardown callbacks, with C/LLVM controls
verifying child cleanup before parent storage is freed.
LLVM releases shared branch record slots and distinguishes frame storage
from heap-owned minimal records during replacement, moves and cleanup.
String slices hold their source through bound evaluation, including field
replacement and suspended calls. ARM64/LLVM controls cover normal and cancelled
slices, with implicit string cleanup preserved in manual functions.

CRC primitives require integer operands. Native amd64 byte/word updates pass
the C oracle and LLVM O0/O2 controls, including widened intermediates.
ARM native/LLVM lowering preserves those intermediates too: for example,
`uint64(rawCRC32Byte(0x100000000,0,0xEDB88320))` is `0x1000000`, previously
zero on ARM. This intentional correction leaves canonical checksum vectors
unchanged. Stores, explicit uint32 conversions and uint32 returns still narrow.

WASI analysis, bridge assembly and executable zero-frame/coroutine identity
contracts pass. Native frame depth is unchanged; native WebAssembly codegen and
full WASI programme acceptance remain open.

## Native ARM64 and AMD64 backends

macOS, Linux and FreeBSD on ARM64 and AMD64, plus Windows on AMD64, use the
native code generators by default for hosted builds. `mehc emit-ir` remains
available for LLVM IR output and WASI targets.

| Area | Available | Remaining |
| --- | --- | --- |
| CPU lowering | Scalar arithmetic, raw/checked integer lanes, bulk raw memory intrinsics (`rawRealloc`, `rawMemset`, `rawMemcpy`, `rawMemcmp`, `rawCopyToBytes`, `rawCopyFromBytes`), leaf scalar/raw inlining, counted-loop bounds-check elimination (ARM64 and AMD64), expression-form `match`, and nested plain records. | Remaining instruction families and general value layouts on AMD64. |
| Ownership and memory | Automatic ARC lifetimes for classes, records, collections, globals, closures, weak class fields, and `@manual` ownership. `borrow(self)` getters with read-only sibling method inference, non-escaping `strView` views, ARM64 read-only `for x = list` loop ARC elision, inline single-threaded/quiescent-atomic ARC fast paths, `--memory=arena` bump allocation, and scoped `stdlib/mem` arena checkpoints. | Non-`self` borrowed field projections, last-use borrow-scope release, and isolating lazy runtime/stdlib globals from rewindable bump arenas. |
| Calls | Supported SysV (ARM64/AMD64) and Win64 (Windows AMD64) scalar, record (including `error`, `list`, `map` and `set`), and handle boundaries, including borrowed and owned managed callbacks. Hosted macOS and Linux builds accept declared C and C++ sources; macOS also accepts Objective-C and Objective-C++. | Remaining general aggregate and callable ABI combinations on AMD64. |
| Hosted runtime | Embedded (`--static-runtime --static-stdlib`) and shared (`--shared-runtime external`) runtime and standard-library providers across macOS, Linux, FreeBSD (ARM64/AMD64), and Windows (AMD64), with coroutine, channel, and optional provider (`libmeh_check`, `libmeh_script`, `libmeh_net`, `libmeh_toolchain`, `libmeh_compress`, `libmeh_image`) support. | Windows Unix-domain sockets, native Windows thread CPU sampling counters, and broader Linux scheduler coverage. |
| Targets | macOS, Linux and FreeBSD hosted executables (including sysroot-free dynamic ELF cross-linking for pure-Meh targets via synthetic CRT and shared-library stubs), Windows AMD64 PE executables and DLLs (with `.cmd` alias shims), Linux minimal executables, freestanding emission, and scalar NetBSD/OpenBSD objects. | Cortex-A53 (Pi Zero 2 W) profile, native WASI backend, and optional argument forwarding on Windows `Symlink` shims. |
| Build tools | Native assembly sidecars (`--emit-asm`), DWARF debug info (`--debug-info`), unwind tables, `-D`/`--define` assembly preprocessor macros, and macOS dSYM bundles. Hosted sanitisers (`--sanitize=undefined`, `--sanitize=address`, `--sanitize=thread`), pre-analysis build replay, target/ABI/toolchain cache isolation, `--cache-compiler-epoch`, parallel front-end/lowering/assembly/link phases, and declarative `mehkfile` target profiles (`Optimisation`, `Memory`, `StaticRuntime`, `StaticStdlib`, `Symlink`, `Data`). | Further sanitiser coverage and adopting `v0.93.0` language/stdlib primitives inside `mehc/` itself. |

Use `--static-runtime --static-stdlib` to embed both providers in a hosted build.
Use `--shared-runtime external` (the default) to link native shared providers.
Add `--static-stdlib` to embed the stdlib while keeping the runtime shared.
Release builds use `--runtime auto`; use `--runtime full` when runtime
diagnostics such as leak reporting or profiling are needed, and `--memory=arena`
for short-lived batch tools or high-throughput builds where automatic `deinit`
is not required.
Use `-c` / `--emit-obj` for relocatable object output, `--runtime minimal` with
a linker script for minimal Linux executables, and `--runtime none` for native
static or shared libraries for scalar C callers on macOS, Linux and FreeBSD.
Libraries that share an external runtime with their Meh caller can pass and
return managed strings and opaque class handles, including calls made by
coroutines. The provider destroys an opaque class when its last reference is
released; declare that class with an empty body in the consumer.

Native compiler builds run on macOS (ARM64 and AMD64 via Rosetta), Linux
(ARM64/AMD64), FreeBSD (ARM64/AMD64), and cross-compile cleanly to Windows
AMD64 (`mehc`, `ms`, `mehlange`, and `runtime+stdlib`). Default `--memory=arc`
fits comfortably on 4 GB hosts; constrained 2 GB cold builds remain open.

## Known current limits

- **`borrow(self)` getters:** Returning borrowed fields reached through
  non-`self` paths is not yet permitted, and a live borrow currently extends to
  the end of its enclosing scope rather than the borrowed local's last use, so
  calling a mutating receiver method later in the same scope is rejected.
- **Outer-phase `mem.Rewind` under `--memory=arena`:** Lazy runtime and stdlib
  globals (such as `runtimeEnvEnsureState`, `asm/arm64/registers.meh`, and
  `appletools` caches) allocate inside the rewindable bump arena. Rewinding
  across outer driver or preprocessor phases can unmap those cached globals;
  restrict `mem.Rewind` / `arena.Reset()` to pure inner passes until a
  persistent allocator tier is added.
- **Windows `Symlink` shims:** `mehc package` generates `@"%~dp0<bin>.exe" %*`
  `.cmd` launchers for binary `Symlink` aliases on Windows without forwarding
  alias-specific flags. Multi-call tools that dispatch on flags rather than
  `argv[0]` still need custom `.cmd` wrappers until `Symlink` supports
  forwarded arguments.

## Open acceptance gates

The native ARM64 and AMD64 shared runtime and standard library pass hosted
execution on macOS and Linux (including QEMU four-worker scheduling, static
runtime archive reuse, C-to-Meh native archive calls, and cross-target builds
for Linux, FreeBSD, and Windows AMD64). Hosted executables have source-line and
unwind information and native assembly sidecars. Signed overflow checks and
AddressSanitizer libc interception run on macOS and Linux. Hosted ownership
fixtures cover cancellation during argument evaluation, expression evaluation,
return evaluation, deferred cleanup, and destruction.

Remaining open gates:

- Windows AMD64 native execution acceptance for Unix-domain sockets and thread
  CPU sampling counters.
- Cortex-A53 (Raspberry Pi Zero 2 W) profile and hardware execution acceptance.
- Native WebAssembly/WASI backend and full WASI programme acceptance.
- Constrained 2 GB host cold self-hosted build and broader Linux scheduler /
  isolated-install coverage.

## Useful reproduction entry points

Use the maintained `tests/toolchain/*_test.sh` harnesses and
`scripts/check-cross-targets.sh` with a fresh compiler and matching stdlib.
Record, string/ownership, and callback harnesses contain independent C/LLVM
controls. Compiler fixpoints use `scripts/selfhost-lib.sh`; the release
checklist covers platform acceptance. Keep generated evidence in the temporary
build workspace.
