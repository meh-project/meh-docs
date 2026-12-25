# Raw memory primitives

Meh exposes a small set of raw memory primitives for the runtime, allocators and
code that must talk to foreign interfaces. They operate on addresses rather than
values, so the compiler cannot check what they touch.

Every primitive requires an `unsafe` context: mark the function `@unsafe`, or
wrap the call in an `unsafe { ... }` block. The only exemption is code loaded
from beneath the configured standard-library root; module names, relative
imports, sibling files, project modules and external modules do not grant that
trust. `mehc check` reports `raw memory operations require an unsafe function`
otherwise.

| Primitive | Signature | Notes |
|---|---|---|
| `rawAlloc` | `rawAlloc(size) uint64` | Allocates `size` bytes from the runtime raw allocator and returns the address. The bytes are uninitialised. |
| `rawRealloc` | `rawRealloc(address, newSize) uint64` | Resizes a `rawAlloc` block (hosted runtimes). `address == 0` allocates; `newSize == 0` frees and returns `0`. Grows in place at the arena tail under `--memory=arena` when possible. |
| `rawFree` | `rawFree(address)` | Returns storage from `rawAlloc` to the runtime raw allocator. |
| `rawMemset` | `rawMemset(address, value, count)` | Fills `count` bytes starting at `address` with `value & 0xff` (hosted runtimes). No-op when `address == 0` or `count <= 0`. |
| `rawMemcpy` | `rawMemcpy(dst, src, count)` | Overlap-safe copy of `count` bytes from `src` to `dst` (hosted runtimes). |
| `rawMemcmp` | `rawMemcmp(a, b, count) int64` | Unsigned byte comparison of `count` bytes at `a` and `b`, returning `< 0`, `0`, or `> 0` (hosted runtimes). |
| `rawCopyToBytes` | `rawCopyToBytes(srcPtr, dstSlice, count)` | Copies `count` bytes from `srcPtr` into `dstSlice[0:count]` (hosted runtimes); traps on nil or out-of-range `count` and rejects borrowed slices. |
| `rawCopyFromBytes` | `rawCopyFromBytes(dstPtr, srcSlice, count)` | Copies `count` bytes from `srcSlice[0:count]` into `dstPtr` (hosted runtimes); traps on nil or out-of-range `count`. |
| `rawAddr` | `rawAddr(value) uint64` | Converts a pointer-like value to its address. Rejects numbers, floats and booleans. |
| `rawWrap` | `rawWrap(address) T` | Reinterprets an address as the pointer type expected by the surrounding expression. The result is owned. |
| `rawCtz64` | `rawCtz64(value) int64` | Counts trailing zero bits; `rawCtz64(0)` returns 64. |
| `rawLoad8` / `rawLoad16` / `rawLoad32` | `rawLoadN(address, offset) int64` | Loads 8, 16 or 32 bits at `address + offset` and zero-extends. |
| `rawLoad64` | `rawLoad64(address, offset) int64` | Loads a 64-bit word. |
| `rawLoadU64` | `rawLoadU64(address, offset) uint64` | Loads a 64-bit word without sign interpretation. |
| `rawLoadPtr` | `rawLoadPtr(address, offset) uint64` | Loads a pointer-sized word as an address. |
| `rawLoad` | `value:T = rawLoad(address:uint64, offset:uint64)` | Loads a concrete Meh value using `T`'s native layout and alignment; managed results are retained. |
| `rawStore8` / `rawStore16` / `rawStore32` | `rawStoreN(address, offset, value)` | Stores the low 8, 16 or 32 bits of `value`. |
| `rawStore64` | `rawStore64(address, offset, value)` | Stores a 64-bit word. |
| `rawStorePtr` | `rawStorePtr(address, offset, value)` | Stores an address as a pointer-sized word. |
| `rawStore` | `rawStore(address:uint64, offset:uint64, value:T)` | Stores a concrete Meh value using its native layout; managed input is retained before the previous value is released. |
| `rawLoadVolatile8` / `rawLoadVolatile16` / `rawLoadVolatile32` / `rawLoadVolatile64` | `rawLoadVolatileN(address, offset) int64` | Volatile device load, zero-extended below 64 bits. |
| `rawStoreVolatile8` / `rawStoreVolatile16` / `rawStoreVolatile32` / `rawStoreVolatile64` | `rawStoreVolatileN(address, offset, value)` | Volatile device store of the low N bits. |
| `rawDmb` / `rawDsb` / `rawIsb` | `rawDmb()` / `rawDsb()` / `rawIsb()` | Arm64 `dmb sy`, `dsb sy` and `isb` barriers with a compiler memory clobber. |
| `rawCacheClean` / `rawCacheInvalidate` / `rawCacheCleanInvalidate` | `(address:uint64, length:uint64)` | Arm64 cache-line operations. The line size comes from `ctr_el0`; each finishes with `dsb sy`. |
| `rawReadSysReg` / `rawWriteSysReg` | `rawReadSysReg("name") uint64`, `rawWriteSysReg("name", value:uint64)` | Typed Arm64 system-register access; names are literal register names. |
| `rawSmc` | `rawSmc(function:uint64, arg0:uint64, arg1:uint64, arg2:uint64) uint64` | Freestanding Arm64 SMCCC call using `smc #0`; function and arguments occupy `x0` through `x3`, and the result returns in `x0`. |
| `rawSetStackPointer` / `rawWaitForInterrupt` / `rawExceptionReturn` | `rawSetStackPointer(value:uint64)`, `rawWaitForInterrupt()`, `rawExceptionReturn()` | Arm64 privileged stack, idle and exception-return operations. |
| `rawAsm` | `rawAsm("instruction"[, operands...]) int64` | Freestanding Arm64-only single-statement inline assembly with an implicit memory clobber. |
| `rawAsmBranch` | `rawAsmBranch("instruction {{taken}}", asmIn(...)) bool` | Freestanding Arm64-only conditional inline branch; `true` means the compiler-owned target was taken. |
| `rawSymbolAddress` | `rawSymbolAddress("symbol") uint64` | Returns the address of a literal linker symbol. |
| `rawAtomicAdd32` / `rawAtomicAdd64` | `rawAtomicAddN(address, delta) int64` | Atomic read-modify-write; returns the new value. |
| `rawAtomicCAS32` | `rawAtomicCAS32(address, expected, replacement) int64` | Atomic compare-and-swap; returns the value observed before the attempt, so `observed == expected` reports success. |
| `rawAtomicLoad32` / `rawAtomicLoad64` | `rawAtomicLoadN(address) int64` | Atomic monotonic load. `rawAtomicLoad32` zero-extends. |
| `rawCpuRelax` | `rawCpuRelax()` | Relaxes the CPU inside a spin loop (`yield` on ARM, `pause` on x86-64). |
| `rawCallFn` | `rawCallFn(address, argument)` | Calls a function at `address` with one pointer argument and no result. |
| `rawCRC32Byte` | `rawCRC32Byte(crc, value, polynomial) uint32` | Updates a reflected CRC-32 with the low byte of `value`. The standard IEEE and Castagnoli polynomials use AArch64 CRC instructions when available; other polynomials use the portable lowering. Trusted standard-library primitive. |
| `rawCRC32Word` | `rawCRC32Word(crc, value, polynomial) uint32` | Updates a reflected CRC-32 with the eight low-to-high bytes of `value`. Trusted standard-library primitive. |

CRC operands must be integers. Their results retain the widened integer
expression representation; uint32 stores, explicit conversions and returns
narrow them. ARM hardware results are selected only for a 32-bit state and
the standard polynomials; other cases retain the portable result. Native
amd64 uses the portable update without requiring optional CPU instructions.

## Semantics and caveats

- **Private Windows AMD64 callbacks.** In runtime-free builds,
  `rawSymbolAddress("mehfn.…")` can resolve a private Meh function with one
  `int64` or `uint64` parameter and no result. `rawCallFn` passes that word in
  RDI using the private Meh calling convention. A Windows C callback needs
  a bridge that translates the calling convention.
- **Offsets are bytes.** Loads and stores compute `address + offset` with no
  bounds check, so `address` must come from `rawAlloc`, a foreign allocator or
  another valid mapping.
- **Natural access alignment.** Byte, halfword, word and 64-bit/pointer raw
  accesses use LLVM alignments of 1, 2, 4 and 8 respectively. This permits
  naturally aligned narrow MMIO registers; the address remains responsible for
  the alignment required by its selected width.
- **Atomic ordering.** `rawAtomicAdd32`/`rawAtomicAdd64` use `acq_rel`,
  `rawAtomicCAS32` uses `acq_rel` on success and `acquire` on failure, and the
  atomic loads are `monotonic`. If stronger or weaker ordering is required,
  build it from these plus `rawCpuRelax`.
- **Sizes are not checked.** The width decides how many bytes are touched;
  `rawLoad8` reads one byte and `rawLoad64` reads eight.
- **Typed access.** `rawLoad` needs a typed assignment or return context and
  rejects `void`, untyped `nil` and invalid types. `rawStore` infers its type
  from the value. Both address and offset are `uint64`.
- **Generic scalar layout.** Integer and floating values use eight-byte Meh
  value slots, including narrow integers and rounded `float32` values. A
  boolean occupies one byte. Use the width-specific primitives for packed
  fields or memory whose byte layout is defined externally.
- **Unsigned lanes.** `rawByteSwapN`, `rawClzN`, `rawCtzN` and
  `rawPopCountN` operate on `N = 8, 16, 32, 64` and return zero-extended
  `uint64`. Leading-zero counts return `N` for a zero lane; the direct ARM64
  backend lowers all four `rawClzN` widths with `CLZ`. `rawAddN`, `rawSubN`,
  `rawMulN`, `rawDivN`, `rawRemN`, `rawShlN`,
  `rawShrN`, `rawMinN` and `rawMaxN` use unsigned lane arithmetic. Arithmetic
  wraps, shifts mask their count, and zero-divisor division/remainder returns
  zero. `raw{Add,Sub,Mul,Div,Rem,Shl,Shr}CheckedN` returns `(uint64, bool)`;
  the flag reports overflow, invalid shifts and zero divisors. The three
  `raw{Add,Sub,Mul}SaturatingN` helpers clamp instead.
- **Volatile MMIO.** Use the volatile forms for device registers and polling.
  They lower directly to LLVM volatile operations and do not make ordinary
  memory accesses atomic or ordered; use the Arm64 barriers where the device
  protocol requires them. `rawDmb`, `rawDsb` and `rawIsb` reject non-Arm64
  targets.
- **Inline assembly.** `rawAsm("instruction")` remains the operand-free form.
  Its optional literal descriptors are `asmIn("r", value)`, `asmOut("=r")`,
  `asmInOut("+r", value)` and `asmClobber("cc")` or `asmClobber("xN")`.
  Inputs are 64-bit integers; there may be one GPR output or in-out value, and
  clobbers follow register operands. `{{0}}`, `{{1}}` and so on name LLVM
  operands in descriptor order. The compiler always adds a memory clobber, so
  `asmClobber("memory")` is rejected. Templates are one non-empty statement,
  and this facility is unsafe freestanding Arm64-only. Floating-point, pointer,
  vector and multi-output operands are not supported.
- **Inline branches.** `rawAsmBranch` accepts inputs and exactly one
  `{{taken}}` placeholder. It emits a `callbr` to an internal label: its bool
  result is `true` for that branch and `false` for fall-through. It does not
  expose labels, arbitrary targets or multi-statement assembly.
- **Waiting.** `rawWaitForInterrupt()` emits `wfi`, which waits for an
  interrupt. `rawAsm("wfe")` waits for an event; a matching
  `rawAsm("sev")` sends one. They are not interchangeable.
- **Allocation pairing.** Storage from `rawAlloc` or `rawRealloc` is released
  with `rawFree` only. It is not reference counted and not visible to the
  ownership model, the leak checker or `free(obj)` for class values. The bulk
  memory helpers (`rawRealloc`, `rawMemset`, `rawMemcpy`, `rawMemcmp`,
  `rawCopyToBytes`, `rawCopyFromBytes`) require a hosted runtime (`--runtime`
  must not be `basic` or `minimal`).
- **Concurrency.** Atomic primitives are safe on addresses shared between
  coroutines. Plain loads and stores remain data races unless the surrounding
  code orders them with a channel, mutex or atomic operation.

## Examples

Allocate a word, round-trip it and release it:

```text
@unsafe
fn Word(value:int64) int64
{
	address = rawAlloc(8)
	rawStore64(address, 0, value)
	loaded = rawLoad64(address, 0)
	rawFree(address)
	ret loaded
}
```

Read a fixed-width field at a caller-supplied byte offset, the way the `os`
module reads `stat` fields out of a syscall buffer:

```text
@unsafe
fn Field(buffer:uint64, offset:int64) int64
{
	ret rawLoad64(buffer, offset)
}
```

Walk a foreign buffer one byte at a time:

```text
@unsafe
fn MarkerCount(data:uint64, size:int64, marker:int64) int64
{
	found = 0
	for i = 0; i < size; i += 1
	{
		if rawLoad8(data, i) == marker
		{
			found += 1
		}
	}
	ret found
}
```

The conformance tests under `tests/toolchain/raw_*.meh` cover the unsigned load
path, the atomic loads and the unsafe-context requirement; `tests/reject/`
holds the arity, type and unsafe-marker rejections.
