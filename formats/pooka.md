# POOKA object format

POOKA is Ennui's relocatable object format. One in-memory model holds sections,
symbols, relocations and optional metadata. The writer selects the smallest
layout needed by the complete object. It does not impose ENCL loader limits
on objects or on common CPU lowering.

The independent implementation is `stdlib/object/pooka`. `Encode` and `Decode`
convert between the model and bytes; `Apply` implements ARM64 relocations.
`DecodeReader` validates the stream header before buffering the declared
payload and checks for trailing data with a one-byte probe. `Link` resolves
objects directly into the supported ENCL executable subset. `tools/mob`
inspects and round-trips objects. `tools/mld` links them.
No compiler, ELF or Mach-O implementation is required by the module.

## Bootstrap and layouts

All integers are little-endian. Every file begins with these fixed eight bytes:

| Offset | Field |
| --- | --- |
| 0 | Identifier: ASCII `POOK` |
| 4 | Version, u16: 1 |
| 6 | Variant, u16: 0, 1 or 2 |

Version selects the vocabulary of section/chunk keywords and relocation
operations. Variant selects the binary chunk layout. Neither is an architecture
or userspace ABI version. The size of the outer POOK payload follows the fixed
prefix, encoded with the selected variant's size width. The file ends exactly
after that payload; no trailer or directory is required.

| Variant | IDs inside POOK | Size fields |
| --- | --- | --- |
| 0 — regular | Four bytes | u32 |
| 1 — expanded | Eight bytes | u64 |
| 2 — freeform | u8 byte length, then 1–255 UTF-8 bytes | u64 |

Fixed-width IDs are UTF-8 strings padded on the right with NUL bytes. NUL is
not part of the in-memory ID. Freeform IDs have no terminator. The bootstrap
`POOK` ID remains four bytes in every variant, allowing dispatch before
reading any variable-width field.

Each inner chunk contains ID, payload size and payload, followed by one zero
padding byte if its complete header plus payload has odd length. The size
excludes its own header and padding. Wrappers contain complete child chunks,
including each child's padding. Padding is relative to the chunk's start;
freeform headers need not have even length. Nothing requires page-sized file
alignment.

The output variant is computed, never stored in the object model. IDs up to
four bytes and sizes fitting u32 select variant 0. Any ID of 5–8 bytes or a
size requiring u64 selects variant 1. An ID of 9–255 bytes selects variant 2.
One choice applies to the entire object, including all nested metadata. A
reader normalises all three layouts into the same representation; rewriting
may select a smaller layout than a non-minimal input used.

## Version 1 keywords

Only needed chunks are emitted. An empty object is just the outer POOK
wrapper. The minimal linking vocabulary is:

| Keyword | Payload |
| --- | --- |
| `CODE` | Raw AArch64 instruction bytes; readable/executable, alignment 4 |
| `DATA` | Raw initialised bytes; readable/writable, alignment 8 |
| `BSS ` | Zero-fill memory size, using the selected size width; alignment 8 |
| `SECT` | One CODE/DATA/BSS payload, followed by optional META |
| `META` | Child metadata chunks, associated with its containing object or SECT |
| `SYMS` | Symbols with inline names |
| `RELO` | Relocations |

The trailing space in the `BSS ` keyword is significant. Sections needing no
metadata sit directly inside POOK. A SECT wrapper binds metadata to its one
section without positional guesses. Section indices count CODE/DATA/BSS
payloads in encounter order, whether direct or wrapped. Nested SECTs are not
sections inside sections. At most one object-level META, SYMS and RELO is
allowed. Empty symbol and relocation tables are omitted.

Section META recognises `ALGN` (one u32 memory alignment) and `NAME` (UTF-8
bytes, without a terminator). Defaults are omitted. Alignment is a power of
two from 1 to 2,147,483,648 (the largest power of two in u32); CODE needs at
least 4. Other metadata children are opaque
and retained, including nested META wrappers. Unknown linking keywords outside
META are errors; they require an appropriate vocabulary version. Metadata
contains no required linking operation in v1 and may be ignored by a linker.
CODE size is divisible by four; BSS carries no initialised payload bytes.

## Symbols

SYMS is a sequence of variable-length records, with no padding between them:
name byte length (variant size width), UTF-8 name bytes, section index u32,
value u64, binding u8. Names are nonempty and contain no NUL. Binding is local=0,
global=1 or weak=2. Section indices are zero-based; `ffffffff` means undefined
and `fffffffe` means absolute. Undefined symbols have zero value and cannot
be local. A defined value may point to the end of its section. Local names may
repeat. Duplicate strong global definitions are a link error. No symbol kind,
size, reserved fields or separate string table is required for linking.

## Relocations

RELO records contain source section u32, byte offset (variant size width),
operation u32, symbol index u32, and signed addend i64. Records are 24 bytes in
variant 0 and 28 bytes in variants 1/2. Indices are zero-based. Fields must fit
initialised section bytes. Destinations must be aligned and may not overlap.

| Operation | Number | Meaning |
| --- | --- | --- |
| ABS64 | 1 | Write S+A as a 64-bit address |
| BRANCH26 | 2 | Patch B/BL with signed `(S+A-P)/4` |
| PAGE21 | 3 | Patch ADRP with signed difference between 4 KiB pages |
| ADD12 | 4 | Patch unshifted ADD with `(S+A)&4095` |
| LDST8/16/32/64/128 | 5–9 | Patch scaled unsigned memory offset with `((S+A)&4095)/access_size` |

S is the symbol's final address and P the instruction's final address.
Address arithmetic, alignment and instruction ranges are checked. Instruction
operations validate the original opcode and preserve other bits. Failed
application does not change the field. ABS64 is eight-byte aligned; instruction
fields are four-byte aligned. Operations are independent of container layout;
no ELF or Mach-O relocation numbers are inherited.

## Bounds and executable hand-off

Each layout enforces its own field widths:

| Field | Regular (0) | Expanded (1) | Freeform (2) |
| --- | --- | --- | --- |
| Inner chunk ID | 1–4 UTF-8 bytes, NUL-padded to 4 | 1–8 UTF-8 bytes, NUL-padded to 8 | One **u8** byte length, then 1–255 UTF-8 bytes |
| Chunk payload, symbol-name length, relocation offset | u32 | u64 | u64 |
| BSS memory size | u32 | u64 | u64 |
| Section index, symbol index, alignment, relocation operation | u32 | u32 | u32 |
| Symbol value | u64 | u64 | u64 |
| Relocation addend | i64 | i64 | i64 |

Regular payload lengths may reach `ffffffff`; expanded/freeform sizes may
reach `ffffffffffffffff`. Inner sizes exclude their headers and padding; outer
and wrapper payloads include complete children. Layout selection considers
these aggregate sizes, promoting the entire object when required. In variant
2 the ID byte length and the u64 payload length are separate fields.

The largest defined symbol section index is `fffffffd`; the two higher values
are reserved. Relocation section and symbol indices may reach `ffffffff`.
Chunk and record counts have no separate encoded count field: their containing
payload length bounds them. Index bounds apply to references, without imposing
an additional count limit on unreferenced entries. No additional byte, count or
nesting policy limit is imposed by the module. Cyclic in-memory wrappers are
rejected; shared subtrees are encoded at each occurrence. Explicit work lists
handle nesting.

The in-memory `Section.size`, `Relocation.offset` and `Size` result use u64.
Physical byte buffers use Meh's signed lengths, so `Encode`, `Decode` and
`DecodeReader` still require an addressable buffer (at most `MaxBytes`,
`7fffffffffffffff` bytes) and sufficient memory. A u64 BSS size needs no backing
buffer. Writer programs own any smaller resource policies; stream consumers
can restrict their input reader before calling `DecodeReader`.

Readers reject unsupported vocabulary or layout versions before decoding
chunks, truncated wrappers, nonzero padding,
invalid UTF-8, invalid references and inconsistent section metadata.

Ennui owns ENCL and the userspace ABI; see its `docs/program-format.md` and
`abi/` contracts. A linker must resolve instruction relocations before writing
ENCL: the loader never patches text. ENCL v1/v2 permit one 4 KiB
code page and one 4 KiB data/BSS page, with separate randomised virtual bases.
Only permitted data pointers become v2 loader fixups. These executable limits
do not constrain POOKA object encoding. ENCL's reserved fields, startup ABI,
build identifiers and dependencies remain independently versioned.

The current Ennui SDK defines chunked ENCL revision 3 separately. Its canonical
`abi/definitions.json`, generated contract and source files own executable and
ABI names and values. `pooka.LinkChunked(objects, entry, minimumABI, buildIdentity)`
emits that revision; `mld --format encl3 --build-id ID` exposes it. The build
identity must be nonempty. Code and data use one page-aligned image base, so
instruction relocations can address data. Chunk lengths and segment extents
must fit u32; section alignment cannot exceed the image base's 4096 bytes.
POOKA object encoding retains its three independent layout rules.

`pooka.Link` and the default `mld --format legacy` retain v1/v2 compatibility.
Compiler Ennui builds default to revision 3 (`--format encl3`); explicit
`--format encl` preserves the legacy path. Compiler-produced POOKA objects use
the SDK's constant placement in CODE and can be linked with either writer,
subject to each executable format's relocation and size rules.

## Verification

```sh
tests/pooka/run.sh /path/to/mehc
tests/toolchain/ennui_pooka_test.sh /path/to/mehc
ENNUI_ROOT=/path/to/Ennui tests/pooka/run.sh /path/to/mehc
```

The suite checks all layouts through both compiler backends, malformed
wrappers, ID byte-length boundaries, full u64 BSS values, aggregate promotion
arithmetic, deep and shared metadata, objects above the former work caps,
relocation boundaries, symbol resolution and the inspector/linker commands.
The optional joint check builds Ennui's actual
ENCL validator and tests linked v1/v2 images against it. Kernel source is read
and copied into a temporary directory; it is not modified. Execution on the
Pi remains a manual integration check, not a release gate.
