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

Native amd64 supports scalar programmes, freestanding basic records and Linux
minimal value records with nested plain fields. Basic records include nested private addresses,
independent copies, owned results
and SysV foreign data-record calls. Private nested records use child pointers;
C aggregates use their separate inline layout. Copying preserves null-child
provenance and the validated ownership/alias rules.

At the nested-record checkpoint, the three native pipelines and the fresh third-generation
compiler produce the same 162 record outputs. All 45 LLVM reference executions,
49 rejection controls and ten broader native suites pass. The 105 original
comparison controls retain their previously accepted identities/transitions.
Frozen bootstrap compatibility, the Darwin ARM64 normalised second/third
compiler fixpoint and native mld's frozen image comparisons pass.

Native `CALLReg` and `rawCallFn` support freestanding basic/minimal builds and
Linux minimal programmes/objects. Three native pipelines and LLVM O0/O2 pass
C, Meh and assembly callbacks, live integer/FP values, operand order, loops,
alignment and volatile-register clobbers. Address-only local functions and their
callees remain emitted under source module symbols; published library names stay
intact. Qualified modules, repeated addresses, runtime-helper shadows, owned-class
cleanup and failed-link publication controls pass. Managed callback signatures
and general coroutine integration remain separate work.

Scalar signatures can exceed eight parameters. Independent C and LLVM O0/O2
controls pass for GP, FP and stack arguments in all three pipelines, including
mixed eighteen-argument exports and private stack calls. Exported integer
parameters retain the canonical 64-bit slots declared by generated C headers;
booleans use C `_Bool`. Freestanding builds retain thirty-home frames and the
248-byte conservative call-chain bound, including hidden result storage.
Hosted Linux objects support direct and mutual recursion for scalar call graphs,
flat borrowed-class reads and bounded heap-only cleanup graphs. Precise frame
roots cover borrowed parameter homes and live staged/stack arguments. Recursive
class/list destruction, shared children and heap locals preserve lifetimes across
repeated stack copies, using freshly native-compiled callbacks with an explicit
frame contract. C/assembly and LLVM controls cover numeric address lookalikes,
GP/FP/stack arguments, diagnostics and balanced ownership; missing roots or an
incompatible callback provider fail explicitly. Managed arguments/results,
addressable, large and foreign/indirect recursive frames remain rejected;
minimal/freestanding recursion and full coroutine/runtime integration stay open.

Hosted `argv` reads use the runtime's fresh managed-list conversion. Native and
LLVM controls cover empty and UTF-8 arguments, independent snapshots, returned
values and cleanup. Local, parameter, global, constant and function declarations
retain their shadowing behaviour. Complete executable startup remains separate.

Hosted formatting lowers `print`, `println`, `eprint`, `eprintln` and `format`
through the existing renderer ABI. C and LLVM controls verify widened numeric
values, late argument mutations, ownership and cancellation cleanup; all three
native pipelines also execute against a fresh LLVM reference runtime. Frozen-v3,
Darwin fixpoint and unchanged output/image gates pass. Fresh native formatting
providers and complete executable startup remain outstanding.


Freestanding minimal classes support scalar fields, widened numeric storage,
local aliases, nil, `share`/`move`/`take`, field updates and automatic cleanup
on returns, branch merges and loop exits. All three native pipelines pass
independent C layout/lifetime controls with built-in and C replacement providers;
LLVM O0/O2 controls pass. Non-zero allocation contents, temporary ownership,
volatile-register clobbers, concurrent reference counts and nil-store diagnostic
order/source locations are covered. Owned fields outside Linux minimal process
frames, methods, pools and hosted runtime integration remain unfinished.

Linux minimal classes also own class references and plain record fields when
their cleanup type graph is acyclic. Class aliases retain object identity;
record field copies are independent. Three native pipelines and C/LLVM O0/O2
controls verify default allocation, replacement, temporary projections, borrowed
and owned results, destructor order and volatile-register preservation. The same
controls use built-in and replacement retain/release providers. Typed callback
edges avoid false recursion in stack validation while preserving the provider
ABI. Recursive cleanup types remain rejected pending runtime stack growth.

Owned class arguments/results use SysV pointers without hidden record-result
storage. Three native pipelines and LLVM O0/O2 pass direct C callers, nine-parameter
stack calls, nil results, owner replacement and local/parameter cleanup order.
Returned owners survive cleanup; borrowed sources gain the callee's reference.
Unqualified class arguments/results also cross C boundaries as pointers. The
compiler holds each argument through later-argument evaluation and the call,
then releases those holds while preserving integer, boolean, floating and owned
class results. C and LLVM O0/O2 controls pass in all three native pipelines,
including nil arguments, nine-argument calls and observable cleanup order.
Automatic class calls support `borrow[...]`, `take[...]` and `borrow(parameter)`
results. Temporary arguments stay owned by the caller; returned aliases are
secured before cleanup when their source expires. Reassigned borrowed parameters
hold an entry reference on every path. C/LLVM O0/O2 controls pass across all three
pipelines, including forwarding, nils, stack arguments and temporary field reads.
Discarded class parameters now have independent cleanup homes. Results borrowed
without a named source and manual class ownership remain explicitly unsupported.
Ordinary class methods capture and check the receiver before arguments, including
imported nominal receivers. Default class parameters borrow; default record
parameters use caller-owned copies, while take-qualified records transfer once.
Scalar, owned, record and multiple results preserve cleanup. Automatic
initialisers run after allocation and field setup, preserving argument temporaries,
mixed stack/register arguments and safe implicit defaults. Fallible hosted
initialisers return both the object and error, including on failure; both owners
survive argument cleanup, replacement and discarded destinations. Constructor
arguments now receive the same analysis checks in single- and two-result forms.
Owned class-comparison temporaries are released and the left operand survives
RHS evaluation. Automatic destructors run exactly once with fields live and
a protected reference header, then release fields, invalidate weak references
and free storage. Alias-delayed destruction and nested cleanup order pass C/LLVM
O0/O2 controls in all three pipelines; frozen-v3 compatibility, Darwin fixpoint
and the 105 accepted outputs and 162 record hashes pass unchanged. Manual
initialisers and manual destructors remain unsupported. Borrowed receivers stay
alive through later arguments that replace their source; returned aliases are
secured before that hold expires. Scalar and mixed tuple forwarding and discards
pass native/C/LLVM lifetime controls. LLVM restores the original single-result
borrow when forwarding and retains borrowed error tuple lanes. Recursive cleanup
graphs still require stack-growth support.
Hosted class fields support weak class references: stores borrow their targets,
reads can acquire strong owners, and target destruction zeros tracked slots.
Owners unregister slots before freeing storage; user destructors still see live
fields. Self and mutual weak links, replacement and temporary/indexed receivers
pass C/LLVM lifetime controls. Weak plain-record and interface fields stay rejected.


Linux amd64 minimal programmes can use a parameterless `main`: native startup
aligns the process stack, calls it and exits with its result. Select
`MEH_BACKEND=amd64-native`, `--runtime minimal` and `--linker-script`; the script
still defines the existing heap bounds. The named `-o` executable is published
atomically. Three pipelines and C/LLVM O0/O2 controls pass stack alignment,
class cleanup, bump/no-op-free allocation, byte routines, ELF mappings and fatal
diagnostics. Pure Meh builds need an ELF linker and do not discover a C compiler.
Full hosted startup, fresh native providers and general module initialisation
remain unfinished.

Linux amd64 value lowering supports data classes, nested plain records and
multiple results. Fresh scalar-field record constructors can remain in the
frame; nested constructors and defaults own their children. Copies preserve
independent values, padding, widened float32 storage and null-child provenance.
Defaults precede explicit initialisers. Named borrows, temporary projections,
replacement, comparisons, transfers and structured cleanup preserve ownership.

Private record calls use pointers. Public C records and tuple exports use SysV
by-value layouts, including inline children, GP/SSE/memory results and exhausted
argument registers. Class handles remain opaque pointers. C callees returning
several values instead fill a trailing output buffer. Calls and forwarding
secure borrowed lanes before argument cleanup; packed assignments snapshot all
RHS values before changing destinations and apply the analysed numeric widths.

Use `MEH_BACKEND_OBJECT_ONLY=1` with `--runtime full` for hosted Linux amd64
client objects. These require matching external allocation, reference-counting,
weak-invalidation and diagnostic providers. They define no minimal fallbacks or
implicit heap bounds. Destruction clears weak references before freeing storage.
Hosted executable startup, cancellation integration and fresh native providers
remain outstanding.

Hosted string objects support literals/constants, owned parameters/results,
class/record fields, transfers, concatenation, comparison, length and byte
indexing and copying slices. Local `+=` and `value = value + ...` chains consume
the existing reference, preserving unique/shared string behaviour. Public C
exports use managed string pointers; C externs receive byte
buffers and their results are copied before argument cleanup. Null C results
use the immortal empty string. String field
`+=` captures class receivers once before the RHS and resolves replaced record
children afterwards. Prepend preserves unique/shared ownership and headroom;
eligible concatenation chains reuse their accumulator. Saved LLVM prepend
prefixes remain alive through later evaluation and cancellation. Scalar `.str()`
conversions preserve signed/unsigned integer values, widened float storage and
explicit binary32 rounding; floating formatter arguments use the SSE ABI.
Boolean conversions use immortal literals and string identity conversions
preserve ownership. Hosted errors use nullable managed string pointers:
`error(text)` preserves identity and ownership, equality compares identity, and
`.str()` maps nil to the immortal empty string. Error fields, transfers, method
arguments and scalar/tuple C boundaries preserve nil and declared types; C records
containing errors remain rejected. `bytes(n)` creates zeroed buffers.
`strbytes(text)` and `str(buffer)` create owned copies, preserving binary data
and producing empty values for nil inputs. `str(buffer, start, count)` holds
its buffer through bound evaluation and requires integer bounds.
Private concat-helper call allocation parity, rune conversions,
formatting, mutable globals and minimal-runtime strings remain unfinished.

Hosted lists support scalars, strings, errors, classes, plain records and nested
lists: constructors, length/capacity, indexed access, slicing, append, compound
assignments and iteration. Records copy as values; reference elements retain their owners.
Iteration holds its source and element bindings through reassignment and loop
transfers. Owned indexed results survive their source list. Typed release
wrappers preserve callback identity. Word-list literals now use normal growth,
matching LLVM capacity and allocation behaviour; packed `list(...)` construction
keeps its exact-sized buffer. Packed byte lists keep 48-byte headers and
backing-storage owners, including foreign views that detach on growth. C pointer
and tuple boundaries work; C records containing lists, recursive ownership
graphs and remaining element types and collection operations stay rejected.

Analysed imports preserve qualified call targets, nominal class identities and
owning-module literal scalar globals. Scalar constants and enum members retain analysed bindings and operand types,
including unsigned arithmetic, rune literals, narrow integers and widened float
storage. Boolean comparisons and short-circuit logic fold with canonical C results;
constant string expressions preserve static lifetimes without runtime allocation. General module initialisation is pending.
Process frames support larger homes, staged arguments and acyclic call chains;
signed 32-bit encodings and the available process stack bound storage. Recursive
calls await runtime stack growth. Remaining collections and managed fields,
nullable plain fields, field ownership qualifiers, plain-record methods and manual object
ownership remain unsupported.

Independent C and LLVM controls cover ownership, poisoned frees, aliasing,
argument evaluation, narrow/boolean boundaries and volatile-register clobbers
across all three native pipelines. Frozen bootstrap compatibility, Darwin
fixpoints and native-mld reference checks remain compiler acceptance gates.

Native raw lanes (`9811170`) cover all 64 single-result operations at
8/16/32/64 bits: unary bit operations, wrapping and saturating arithmetic,
zero-safe division/remainder, masked shifts and unsigned min/max. Three
pipelines and the fresh third-generation compiler pass independent C and LLVM
O0/O2 controls, including truncation, operand order and live integer/FP values.
Unsigned register MUL supplies both product halves; implicit-register proofs
are tested. The 86,498-instruction corpus matches independent assemblers.
Existing record, comparison, frozen-bootstrap, Darwin fixpoint and mld
controls remain accepted.

Native checked lanes cover all 28 operations at 8/16/32/64 bits through direct
value/failure destructuring. All three pipelines and the fresh third-generation
compiler pass an independent wide-integer C oracle and LLVM amd64/ARM64 O0/O2 controls. Cases cover overflow, truncated
operands, zero divisors, invalid shift counts, local/global stores, branches,
loops, discards, conversions and operand order. General tuple storage and
multi-result function ABIs remain unfinished.

Checked integer division/remainder supports dynamic and zero divisors in
freestanding basic/minimal mode. The native fatal handler (`c72ebed`) needs no
external provider; a statically linked strong C or assembly definition of
`mehfn.divZero` can override it. Three pipelines and the fresh third-generation
compiler pass direct C and LLVM O0/O2 controls for values, source locations,
operand order, alignment and stack bounds. Returning diagnostic providers halt.
Hosted linkage remains unfinished; existing comparison and compiler gates pass.

Hosted Linux amd64 objects support borrowed and owned callables, declared
function references and closures capturing scalars/classes. Managed callbacks
carry strings, class/list/map/error handles and callable pairs, with owned
reference results. Constructors preserve both lanes across register and stack
boundaries. The public data/itab pair, descriptors and allocation/lifetime
behaviour match LLVM. Ordinary class
fields hold both words with eight-byte alignment, canonical nil defaults and
replacement published before destructor re-entry. Temporary reads survive their
receivers; teardown clears both words before releasing the old owner. Plain-record
callable fields remain rejected. All three
pipelines pass direct C and LLVM O0/O2 controls for register/stack boundaries,
narrow C arguments/results, moves, returned owners, capture mutation/shadowing,
scope cleanup and exact reference counts. Linux LLVM C exports preserve SysV
interface-pair rollback at register exhaustion. Callable-valued captures,
borrowed or multiple callback results, plain-record callable boundaries, foreign
C callable arguments/results and general recursive target graphs remain unsupported.

Hosted Linux amd64 objects support maps with scalar/string keys and values:
construction, sharing and transfers, private calls and C handle boundaries,
lookup with a found flag, stores, deletion, length, cleanup and iteration.
Iteration retains its receiver and gives string entries ordinary body-scope
ownership, including deletion, receiver replacement and early exits. Compound
map stores and remaining entry families stay unsupported. Classes and plain records
can own these maps, and lists can contain them. Record copies share map handles;
field replacement publishes the new handle before releasing the old one and
refreshes nested storage after RHS callbacks. C records containing maps remain
rejected.

Ordinary owned class/list/map/callable globals support absent, nil and supported
constructor/call initialisers; string globals support static initialisers and
errors default to nil. ELF objects root a declaration-ordered initialiser in
`.init_array`. Omitted class defaults retain their analysed type and follow the
existing parameterless, nonfallible constructor policy. Stores secure and publish
replacements before releasing old owners, including both callable words before
destructor re-entry. List append holds its selected receiver through argument
evaluation. Three native pipelines and direct C/LLVM O0/O2 controls validate
ownership, allocation behaviour, runtime layouts and startup metadata. Frozen-v3
compatibility, the Darwin normalised compiler fixpoint, native mld references,
105 accepted outputs and 162 record hashes pass. Managed global access in manual
functions, nonstatic string initialisers and remaining global types stay rejected.
Provider ownership, imported-module initialisation and full hosted startup remain
separate gates.

Linux amd64 still defaults to LLVM. Native heap/owned runtime values, general
calls and stack handling, fresh runtime/stdlib providers and Linux compiler
self-hosting remain incomplete. These bounded results do not establish full
native programme support, LLVM performance parity or a 2 GB build capability.

## Open acceptance gates

ARM64's full LLVM call-contract optimisation exceeded its existing timeout;
that is not a functional pass. Linux coroutine worker-count coverage, provider
cache/invalidation and isolated installation, full WASI execution, the supported-host
matrix and the constrained 2 GB cold build remain outstanding. Missing hosts
and failed/timed-out harnesses remain explicit gaps.

## Useful reproduction entry points

From the compiler checkout, use `tests/toolchain/amd64_record_locals_test.sh`
with a freshly built compiler, explicit ELF linker and supported execution
runner. Also use `tests/toolchain/amd64_indirect_calls_test.sh` for callbacks and
`tests/toolchain/amd64_bits_test.sh` for integer/CRC primitives,
`tests/toolchain/amd64_wide_arguments_test.sh` for scalar argument/stack boundaries,
`tests/toolchain/amd64_heap_classes_test.sh` for minimal class ownership,
`tests/toolchain/amd64_value_records_test.sh` for minimal record storage/lifetimes,
`tests/toolchain/amd64_minimal_startup_test.sh` for Linux minimal startup,
`tests/toolchain/amd64_process_frames_test.sh` for larger Linux process frames, and
`tests/toolchain/amd64_division_test.sh` for checked arithmetic diagnostics.
Use `AMD64_BITS_ARM_CONTROL=1` on Darwin ARM64 for the LLVM ARM controls, and
`tests/toolchain/darwin_arm64_crc_wide_test.sh` for native ARM/C comparisons.
`tests/toolchain/wasm_ir_test.sh` executes the maintained WASM frame contracts.
Set `MEH_COMPILER` and run `sh tests/toolchain/minimal_runtime_test.sh symbols`
for LLVM provider-name controls.
The record script contains the maintained C/LLVM comparisons and unsupported
shape controls. Use `scripts/selfhost-lib.sh` through the existing self-hosting
gates for compiler fixpoints, and the release checklist for platform acceptance.
Keep generated output in temporary or ignored build directories. Optimisation
work follows completion of the missing native functionality.
