# Structured ARM64 object output

`@inc arm64obj` builds native ARM64 Mach-O and ELF64 objects from structured instructions,
labels, data and expressions. `Encode` runs no assembler or linker and parses
no assembly text. `BuildObject` exposes the resulting `macho.Object` for another
consumer. `EncodeELF` and `BuildELFObject` preserve native ELF metadata.
Layout and reference resolution live here, outside the ARM64 encoder.

## Mach-O

A `Program` contains `OutputSection` records and native symbol declarations.
Append operations with `Instruction`, `Data`, `Label`, `Align`, `Reserve` and
`Address`. Instruction operands are `arm64.Instruction`; an optional `Expression`
names its target and signed byte addend. GOT/TLVP flavours remain explicit.
Address data supports 4/8-byte references and symbol differences. Raw constant
bytes retain their exact representation.

Section-symbol declarations use zero `section`/`value`; labels supply those
values during layout. Labels without declarations are temporary and produce
no nlist entries or dead-stripping boundaries. References to such labels use
their containing atom's symbol where a relocation is needed. Debug addresses
use local section relocations and the Mach-O writer's actual section bases.
Native symbol descriptors, including alternate-entry binding, are preserved.

Branches, ADR/literal references and differences within one atom can resolve
locally. References between atoms retain relocations so dead stripping and
linker placement remain correct. Short branches or ADR/literal references that
cannot be represented return an error for the producer's relaxation policy;
this layer does not silently expand code or choose scratch registers.

Alignment pads with zeros. Code producers select explicit padding instructions
when another policy is needed. Zero-fill sections accept labels, alignment and
reserve operations without allocating their virtual extent as file bytes.
Instruction positions remain four-byte aligned. Output limits and arithmetic
overflow are checked before encoding, and inputs remain unchanged.

`Program.features` selects explicit ARM64 optional features; generic baseline
is the default. Deployment metadata defaults to macOS 11.0, unspecified SDK
and subsections via symbols, matching the native writer. The compiler supplies
its selected deployment target instead, currently defaulting to macOS 15.0.

Run the shared controls on native macOS ARM64:

```sh
sh tests/object/macho_relocations_test.sh /path/to/mehc tests/object/arm64_output.meh
```

Both compiler backends are checked against Apple/LLVM assembler records and
Apple ld/LLD execution, including archives, dylibs, GOT, TLS and signed addends.
Layout tests additionally cover local fixups, atom retention, alternate entries,
range/width/feature failures, overflow, large virtual extents and determinism.
`FormatDataSection` formats regular/debug data fragments, module-init pointer sections
and regular sections marked `no_dead_strip` for consumers still using
assembly. It uses the same typed operations, retains symbolic references and
explicit zero padding, and quotes/escapes symbol names. Section names must be
assembly identifiers of at most 16 bytes. Instructions, other section flags,
unsupported expressions and control characters in names produce errors. The
caller owns symbol declarations. This fragment formatter does not parse assembly.
It also accepts the exact coalesced `__eh_frame` attribute combination
`no_toc+strip_static_syms+live_support` (`0x6800000b`).
`FormatSectionDeclaration` formats local, external and weak section binding from
`macho.Symbol` declarations. It rejects other kinds, assigned values and special
attributes until their directives are supported, rather than losing metadata.

`FormatInstruction(item, features)` formats a typed instruction with an optional
symbolic operand for Darwin assembly consumers. It retains branch, ADR/literal,
page, GOT and TLVP references and signed byte addends, and quotes symbol names.
Symbolic immediate fields must be zero; CPU feature checks and native operand
validation still apply. GOT/TLVP references require ADRP or LDR X page forms
without addends. The result has no indentation or trailing newline. This
adapter chooses no layout, relaxation or scratch registers; object construction
continues to diagnose unrepresentable references and relocation addends.

`FormatCodeItem(item, features)` accepts the same instructions and quoted label
definitions. It rejects data and layout operations, and also returns no
indentation or trailing newline.

```sh
sh tests/object/arm64_data_format_test.sh /path/to/mehc
sh tests/object/arm64_instruction_format_test.sh /path/to/mehc
sh tests/object/arm64_metadata_test.sh /path/to/mehc
```

The controls compare native bytes and relocation records with both assemblers,
including every byte value, escaped symbols, alignment, reserve, signed addends,
subtractor pairs and GOT data. Metadata controls additionally check section flags,
constructor execution before `main` and descriptor retention under dead stripping
with Apple ld and LLD. The compiler's constants, mutable globals, dispatch tables,
embedded assets, startup/ABI metadata and DWARF compile-unit/subprogram records
use typed data in native primary objects. Global declarations retain typed
`macho.Symbol` binding too. These formatters provide optional assembly views;
ordinary compiler object output consumes the structured model directly.
The compiler's DWARF 4 line tables also use typed data and symbolic row/end
addresses, including separate function sequences. Native compact-unwind and
EH-frame data retain the prologue's CFA transitions through symbolic addresses.
Instruction producers and machine passes retain structured instructions and
symbolic expressions through object encoding. Typed constant, stack/frame,
global-address and library ABI startup helpers use the same representation.
Optional assembly sidecars format those instructions separately. Focused
byte/relocation controls are:

```sh
sh tests/toolchain/arm64_global_addresses_test.sh /path/to/mehc
sh tests/toolchain/arm64_library_identity_test.sh /path/to/mehc stdlib
sh tests/toolchain/arm64_unwind_test.sh /path/to/mehc stdlib
```

## ELF64 output

`ELFProgram` contains native `ELFOutputSection` records and
`ELFDeclaration(elfobj.Symbol, defined)` declarations. The shared `Item` operations
retain typed ARM64 instructions and expressions. `EncodeELF` emits ELF64 directly;
`BuildELFObject` returns validated native records without allocating encoded file
bytes. Compiler routing and platform/provider selection remain separate work.

Sections retain native ELF type, flags, entry size and alignment. Instructions
raise ELF section alignment to at least four bytes. NOBITS reserves virtual
space without allocating file data. Long ELF section names are supported.
`osABI` and `abiVersion` preserve target identity; both default to zero. No Mach-O
section flags, symbol descriptors or relocation records are translated into ELF.

Defined declarations bind their names to labels and require zero input
section/value; layout fills these in while preserving binding, visibility, type
and size. Other declarations retain undefined, absolute, common or explicit
local section-symbol fields. Temporary references use native local section
symbols and signed RELA addends. The native ELF symbol-reference and binding
helpers are shared with the amd64 producer.

Direct branch, ADR and literal references resolve within one section only when
the target is non-interposable. Default-visible globals and all weak definitions
retain relocations, including hidden weak definitions. Page addresses and low
12-bit offsets always retain relocations because final section placement can
change their values. Branches use their architectural instruction PC as origin;
no amd64-style instruction-end bias applies. Out-of-range local references fail
without choosing scratch registers, expanding code or creating veneers.

The direct instruction forms cover B/BL, conditional/compare/test branches,
ADR/ADRP, literal loads, unshifted ADD and unsigned-offset loads/stores of byte,
halfword, word, doubleword and 128-bit data. Relocation selection follows the
architecture's fixup descriptors and access scales. Relocated fields stay zero;
signed addends are explicit RELA records.

`GOT` uses ADRP and 64-bit GP LDR references. `GOTTPREL` supports the corresponding
initial-exec TLS offset pair. `TLSDESC` supports the canonical X0 descriptor
address, X1 resolver load, X0 low-offset ADD and BLR X1 annotation; the call marker
is retained without modifying instruction bits. These modified forms require
named declarations and zero addends; TLS references require TLS symbols. Darwin's
TLVP, shifted TLS local-exec ADD and other unimplemented forms fail explicitly.
The producer does not infer or repair missing TLS sequence operations.

Four/eight-byte data references use ABS32/ABS64. Non-interposable differences
inside one section resolve locally; references subtracting a non-interposable
label in the field's section use PREL32/PREL64 with the appropriate addend.
General two-symbol differences and modified data references are explicit errors.
Debug/unwind bytes and their symbolic references retain native ELF representation.

The producer owns `$x`/`$d` mapping names and emits local NOTYPE symbols at typed
instruction/data transitions. Alignment padding retains the preceding mapping
class. Labels and declarations cannot reserve mapping names, and relocations
cannot target them. All native mappings are checked against AAELF64 metadata;
mandatory intervals in sections containing instructions are compared with both
assemblers. Pure-data mapping symbols are optional under AAELF64; Clang's
optional TLS-data mapping uses STT_TLS while the native producer uses NOTYPE.
No code or data bytes are normalised for these comparisons.

Run from the compiler checkout with explicitly selected independent tools:

```sh
ELF_TEST_LLVM_MC=/path/to/llvm-mc \
ELF_TEST_READOBJ=/path/to/llvm-readobj \
ELF_TEST_LLD=/path/to/ld.lld \
ELF_TEST_AR=/path/to/llvm-ar \
  sh tests/object/arm64_elf_output_test.sh /path/to/mehc
```

The controls compare sections, symbols, 25 relocation kinds, signed addends,
local fixups and code/data mappings against Apple Clang and LLVM MC. LLD
partial/final/shared links and archives check static weak replacement, dynamic
interposition and section garbage collection through linked-record and code
assertions. The standalone producer emits identical objects with an empty tool
path. Both host backends, existing Mach-O output and a freshly rebuilt compiler
are checked. Matching Linux/BSD execution, full TLS/runtime acceptance and the
LLVM-free compiler cold-build gate remain outstanding.
