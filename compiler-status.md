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

Native amd64 remains a development backend. Linux amd64 still defaults to LLVM;
complete native programmes, providers and compiler self-hosting are not yet accepted.

| Area | Available | Remaining |
| --- | --- | --- |
| CPU lowering | Scalar arithmetic, raw/checked integer lanes, byte/raw-memory operations and nested plain records. | Remaining instruction families and general value layouts. |
| Ownership | Automatic lifetimes for supported classes, records, collections, globals and closures; weak class fields. | Manual object ownership, remaining managed fields and general module initialisation. |
| Calls | Supported SysV scalar, record and handle boundaries; borrowed/owned managed callbacks. | General aggregate/callable ABI combinations and recursive target graphs. |
| Runtime objects | Hosted strings/errors, supported lists/maps, `argv` and formatting. | Fresh native runtime/stdlib providers, full hosted startup and coroutine/channel integration. |
| Recursion | Bounded scalar, borrowed-class and heap-cleanup recursion with precise roots. | General managed, aggregate and indirect frames, suspension and cancellation. |
| Targets | Linux scalar/minimal executables and hosted objects; freestanding emission and scalar Darwin/BSD objects. | Full Linux amd64 self-hosting and wider native platform/runtime acceptance. |

Hosted Linux client objects use `MEH_BACKEND=amd64-native`,
`MEH_BACKEND_OBJECT_ONLY=1` and `--runtime full`, with matching external runtime
providers. Linux minimal executables use `--runtime minimal` and a linker script
that supplies the heap bounds. These modes do not establish full hosted support.
Unsupported combinations remain explicitly rejected. Public C layouts stay
separate from private record representations.

Acceptance uses independent C/assembly and LLVM semantic controls across the
native pipelines, frozen-v3 compatibility, Darwin ARM64 compiler fixpoints and
native-mld/output comparisons. Linux independence still requires fresh native
providers and three compiler generations with LLVM code-generation tools denied
and matching second/third outputs. Performance parity and 2 GB builds remain open.

## Open acceptance gates

ARM64's full LLVM call-contract optimisation exceeded its existing timeout;
that is not a functional pass. Linux coroutine worker-count coverage, provider
cache/invalidation and isolated installation, full WASI execution, the supported-host
matrix and the constrained 2 GB cold build remain outstanding. Missing hosts
and failed/timed-out harnesses remain explicit gaps.

## Useful reproduction entry points

Use the maintained `tests/toolchain/amd64_*_test.sh` harnesses with a fresh
compiler, matching stdlib and the required execution host or runner. Record,
string/ownership and callback harnesses contain independent C/LLVM controls.
Compiler fixpoints use `scripts/selfhost-lib.sh`; the release checklist covers
platform acceptance. Keep generated evidence in the temporary build workspace.
