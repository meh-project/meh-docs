# Darwin/arm64 direct backend

Darwin/arm64 targets use direct native object generation by default, including
explicit cross-build targets. Structured instructions, data, labels and
references feed the Mach-O writer without an LLVM MC or assembly-text
intermediate. macOS AMD64, Linux and FreeBSD ARM64 and AMD64, and Ennui ARM64
also default to native code generation. Set `MEH_BACKEND=llvm` to select LLVM
explicitly. An empty or unset value selects the target default. Unknown
selectors, including the obsolete `darwin-arm64` value, are errors. Missing
required tools fail the build without an automatic fallback.

Supported pure native builds link Mach-O images in process by default.
The exact bare `--linker=mld` selects the in-process linker explicitly.
Other names and executable paths select external tools. Foreign-source compilers
are selected lazily through `--cc`/`--cxx` and `CC`/`CXX`. SDK discovery uses
native readers and honours `DEVELOPER_DIR`, `TOOLCHAINS`, `SDKROOT` and
`--sysroot`. Preserve ordered libraries/frameworks, deployment settings,
rpaths, install names and forwarded `LinkFlags` when selecting tools.
Object-only output skips downstream linking and finalisation.

`--emit-asm` retains `<resolved-output>.s` for Darwin/ARM64 executables and
libraries, including explicit LLVM builds. Ordinary builds retain no assembly
sidecar. Cache hits restore the requested assembly together with the binary.
LLVM sidecars describe the complete optimised module before shard splitting.

`--cpu=generic|cortex-a76` selects CPU policy independently of the operating
system and output format. Generic remains the default. Cortex-A76 is accepted
only for ARM64 targets and is passed to LLVM optimisation/code generation and
the direct assembler, including LLVM-built runtime dependencies. The direct
emitter currently shares its generic instruction selection between CPUs;
this flag does not yet establish a Cortex-A76 scheduling or performance gain.
CPU selection and the separately versioned platform ABI policy participate
in artefact and dependency cache identities. External prebuilt libraries
retain the CPU policy with which they were built.

Linked executables follow the same symbol-stripping policy as the LLVM path.
The default `--strip=auto` strips ordinary builds at the default `balanced`
optimisation level and the other optimisation levels. Debug-info, profiling-symbol
and sanitizer builds retain symbols automatically. Use `--strip=never` to keep
symbols or `--strip=always` to strip them explicitly. Debug bundles are generated
before stripping.

Runtime and standard-library dependency images retain the selected backend.
Explicit LLVM builds continue to use LLVM for their dependencies. Stage 2
interprets declarative `mehkfile` definitions independently of the selected
program backend. Direct and LLVM program artefacts have distinct cache identities.
Hosted support for other operating systems remains in [TODO.md](../meh/TODO.md).

## Design



The front end is shared: parsing, type analysis, module resolution, reachability
and most ownership analysis feed both backends. The direct emitter generates structured ARM64 code for reachable functions, methods, globals and adapters.
Unsupported reachable shapes should report source-labelled errors; unused
unsupported code should not block a build.

Emitter implementation starts in
[arm64_backend.meh](../meh/mehc/arm64/lowering/statements/arm64_backend.meh) and is divided among
call, record, class, collection, constructor, interface, lifetime, equality
and boxed-`any` helpers. Fixtures and the driver are in
[../meh-bench/darwin-arm64](../meh-bench/darwin-arm64).

Scalar values use registers when liveness permits. Values that cross calls or
need stable storage have stack homes. The local and parameter caches are an
optimisation focus: calls, branches and ownership changes must keep cached
values coherent.

### Incremental machine pipeline

The direct backend decodes a deliberately bounded set of existing scalar
instructions into typed effects in `arm64_machine.meh`. Whole-word stack
loads can use available GPR or scalar SIMD values within straight-line regions.
Overlapping register writes invalidate those values. Every control-flow edge,
call, unknown memory access, atomic, trap and runtime transition ends the region.
Stores remain in place, including ownership and cancellation roots. Scalar
SIMD forwarding retains the destination's upper-lane clearing.

`arm64_machine_frames.meh` can trim unused scratch space after emission, keeping
all local homes fixed and preserving a separate frame-chain record. Incoming
stack arguments, address-taken storage, cancellation tables, unrecognised stack
accesses and debug/sanitizer builds retain conservative layouts. Coroutine entry
checks use the resulting frame size. This does not change calling conventions
or allocate additional physical registers.

The pass runs for balanced, speed, aggressive and size policies. None and debug
retain the existing emitter. For internal comparison only,
`MEH_ARM64_PIPELINE=legacy` bypasses these passes; `stack` enables them under
eligible policies. The normal default also enables the allocation and NEON
categories below. The pipeline revision and selector are
part of direct artefact cache identities. Backend selection and LLVM tool
dependencies are unchanged. The broader virtual-register allocator, ARC,
loop/vectorisation and tail-call work remains separate from these initial
passes; this decoder is not a general assembly optimiser.

The internal `MEH_ARM64_PIPELINE=locals` comparison additionally promotes
eligible 64-bit integer and float64 local homes. Separate modules build control
flow, compute liveness to a fixed point, colour interference graphs with bounded
loop weights and copy affinities, rematerialise zero and reuse disjoint spill
homes. Expression registers remain pinned. Allocation reserves existing
physical register views and uses only `x19`–`x27` and the preserved low 64 bits
of `v8`–`v15`. Frames and saves are built after allocation; recursive and C calls
retain the existing ABI. No 128-bit vector is kept in a partially preserved
register across calls. This follows the [Arm procedure-call register rules](https://github.com/ARM-software/abi-aa/blob/main/aapcs64/aapcs64.rst#611general-purpose-registers).

This first allocation category excludes coroutine frames, incoming stack
arguments, unsafe functions, shadowed bindings, address escapes, unrecognised
SP/FP uses, indirect branches and functions exceeding its 64-local/8,192-line
analysis budgets. None, debug, size and sanitizer policies retain their
conservative allocation path; size still uses scratch-frame compaction.
Unresolved control flow or failed allocation validation keeps the original
function. Interval splitting, general expression allocation and wider
optimisation remain separate work.

Eligible functions decode once for local-home safety, CFG construction and
register-bank discovery. Register reservations are collected for both banks
in one traversal. Rewriting computes the resulting stack extent directly,
avoiding another decode of the rewritten assembly. The decoded tokens are
function-local and retain the existing 64-local/8,192-operation limits.
Later frame rewrites and forwarding still decode their changed input rather
than reusing stale effects.

Integer constants use the cheaper MOVZ/MOVK or MOVN/MOVK sequence; suitable
repeated rotated bit masks use a single ORR immediate when it saves
instructions. Small constants have a direct fast path. These substitutions
preserve flags and do not change floating-point operations.

`MEH_ARM64_PIPELINE=neon` adds a bounded automatic vectorisation category on top
of local allocation. C-style loops beginning at zero, stepping by one and
writing exactly `destination[i] = source[i] op scalar` can process two elements
per NEON operation. The scalar must be a compatible literal or invariant local.
Eligible operations are uint64 addition/subtraction, int64/uint64 bitwise
operations and independent float64 addition, subtraction, multiplication and
division. No reduction is reassociated and no fast-math assumption is added.
Signed arithmetic and widened float32 list storage retain scalar lowering.

Preheaders require at least eight destination elements and enough source
elements. Runtime address-range checks permit disjoint storage or an identical
data base; partial overlap falls back to the original scalar loop. Odd tails
also use that loop, retaining its ordinary bounds checks and final induction
value. Normal eight-byte element alignment suffices. FPCR exception enables or
alternate floating-point handling select the scalar path, preserving trapping
store order. Rounding modes retain the same per-element operations. Only
caller-clobbered vector registers are used, with no vector value live across a
call or coroutine suspension. None, debug, size and sanitizer policies disable
this category. The comparison selector remains internal; an unset variable or
`neon` selects the normal optimised pipeline.

Darwin reserves `x18`. Native calls preserve `x19`–`x28` and the low 64 bits of
`v8`–`v15`; the Meh runtime uses `x28` for its coroutine stack limit. Entry
adapters save the native caller's `x28`, clear it while native code runs, and
restore it on return. Signal handling uses libc's `sigaction` wrapper and the
runtime's alternate stack.

Interfaces are object/table pointer pairs. Function and interface values are
two words; calls preserve arguments and results across nested calls and
cleanup. Interface calls use the normal multi-result ABI: values return in
registers while they fit, then use the indirect `x8` result buffer. The emitter
saves register results before releasing temporary arguments or the receiver.
The multi-result assignment collector uses the interface signature to type
each destination. Unsupported result layouts receive a source-labelled
diagnostic. Paired fixtures cover local and field receivers, mixed scalar and
managed results, nested arguments, loops, and larger register and indirect
result lists.

Two-lane Boolean, integer and floating-point scalar tuples use
adjacent words in local storage and `x0`/`x1` at private function boundaries.
Tests cover mixed widths, signed and unsigned lanes, Boolean and floating-point
lanes, calls, local reassignment, destructuring and register-to-stack argument
boundaries. Managed pairs and wider tuples have field-wise transport and
sanitizer coverage for the supported ownership cases. More complex manual
ownership and aggregate-lane combinations remain listed in
[TODO.md](../meh/TODO.md). Meh currently has no tuple type syntax for
globals or fields, or first-class tuple C parameters/results. Existing
multi-result C library signatures use a generated return-structure bridge and
have paired coverage, including managed interface results. Plain records use their
declared internal layout. The supported C boundary includes scalars, pointers,
class/interface references, general-purpose or homogeneous-float records, and
tested multi-result signatures. Shared analysis rejects unions and tagged
variants, including variants nested in by-value records.

Tagged variants use a four-byte tag followed by packed payload bytes, with
aggregate alignment rounded to four bytes. Paired fixtures cover constructors,
copying, zero values, managed cleanup, equality and supported matches. The C
ABI does not expose this internal representation.

Runtime and standard-library linking use the normal build pipeline. Static
builds can embed both Meh libraries; shared builds use the normal runtime
libraries. Ordinary direct builds do not invoke LLVM generation tools. `MEH_BACKEND_OBJECT_ONLY=1` emits an object;
`MEH_CACHE_DIR` selects a cache.

## Build and test

```sh
mehc build ../meh-bench/darwin-arm64/locals_arithmetic.meh --force
```

Use separate output paths and caches for parallel builds. The Darwin driver
runs paired checks; see [TODO.md](../meh/TODO.md) for remaining acceptance work.
Run memory checks with `tests/memory/run.sh` and use sanitizers for ownership
or memory changes.

Deployment target, sysroot and linker flags apply as usual. Compiler workers
and runtime workers are separate settings. For performance comparisons,
alternate backends, repeat samples, record CPU and wall time, and keep other
workloads off the machine.

## Inlining and inspection

Small scalar helpers may be expanded automatically. Inlining is an optimisation,
not a language guarantee; there is no `@inline` directive. LLVM makes its own
inlining decisions. Exact eligibility and budgets live beside the implementation
in [arm64_scalar_inline.meh](../meh/mehc/arm64/lowering/expressions/arm64_scalar_inline.meh) and
[arm64_scalar_calls.meh](../meh/mehc/arm64/abi/arm64_scalar_calls.meh).

Debug information, `--profile-symbols`, undefined-behaviour sanitisation and
thread sanitisation disable the native scalar paths. `--strip=never` retains
symbols without requesting profiling symbols. Use `--emit-asm` or disassemble
the hot caller from a build with the benchmark's backend and options to see
whether a call remains. A retained helper symbol can serve other callers.
Measure correctness, runtime, memory and code size before changing helper shape.

## Shared architecture and linker boundaries

The [arm64 module](components/stdlib/arm64/README.md) owns instruction encoding,
decoding, validation, formatting and field fixups. Compiler allocation and
ownership stay in the compiler. Layout/relaxation and format-specific relocation
records belong to consumers and object writers. Unknown instructions must
remain visible as raw words to inspection tools.

The experimental Mach-O linker supports ordinary weak coalescing, strong TLS,
compact and supported PC-relative DWARF unwind records, retained symbols and
object-backed debug maps. `--debug-info` produces executable/dylib dSYMs before
stripping and signing. Objects remain available for debug-companion generation.
In-process stripping and ad-hoc signing use native writers; dylibs retain symbols
by default and honour explicit stripping. Full Apple-linker parity remains in
[TODO.md](../meh/TODO.md), including unsupported unwind and TLS forms.

Extend instruction families with independent assembler byte/relocation controls,
invalid operand and feature checks. Follow the [verification procedures](test-inventory.md)
and [self-build measurement protocol](../meh-bench/selfhost/README.md). Revalidate
ownership, ABI, debug/unwind, sanitiser and installed consumers after relevant
changes. Measure compiler, runtime-library and standard-library costs separately;
cache hits are not full rebuild timings. Cortex-A76 performance requires physical
hardware. WASM remains deferred.

## LLVM code-generation workers

On the LLVM path, after whole-program optimisation, executable modules with at least 1,000,000
bytes of IR are split across parallel LLVM code-generation workers. The worker
count follows the host CPU count, capped at ten; `MEHPROCS` overrides it. Set
`MEH_LLVM_SHARDS` from 1 to 16 for a build-specific override; `1` keeps the
serial bitcode pipeline. Small executables stay serial unless an explicit value
greater than one requests sharding. Libraries and ThreadSanitizer builds remain
serial to preserve their ABI and Clang runtime path.
