# AMD64 architecture support

`@inc amd64` owns long-mode instruction rules only. Compiler lowering, frame
allocation, symbolic layout, branch relaxation and object relocation records
belong to consumers. It does not import the compiler or an object container.

Supported integer families include NOP, RET, INT3, UD2, SYSCALL, direct JMP/CALL
and all sixteen Jcc conditions; register PUSH/POP; register and immediate MOV;
and register ADD/OR/ADC/SBB/AND/SUB/XOR/CMP/TEST. Register-immediate forms
of those arithmetic/logical operations and TEST are also supported. MOV
loads/stores and LEA use typed memory operands. Register SHL/SHR/SAR and
ROL/ROR/RCL/RCR support immediate and CL counts.

The 64-bit integer product family supports two-register `IMULReg`, unsigned
`MULReg` and `DIVReg`, signed `IDIVReg` and implicit-operand `CQO`. MUL reads
RAX and its register operand, writes RDX:RAX and defines CF/OF from the high
half; other arithmetic flags are undefined. Division reads RDX:RAX
and writes the quotient to RAX and remainder to RDX. `IMULReg` defines CF/OF;
division leaves arithmetic flags undefined and `CQO` preserves them.

Scalar SSE2 supports `MOVSDReg`, `MOVSDLoad`, `MOVSDStore`, `ADDSD`, `SUBSD`,
`MULSD`, `DIVSD`, `UCOMISD`, `XORPD`, `CVTSI2SD`, `CVTTSD2SI`, `MOVQToXMM`,
`MOVQFromXMM`, `CVTSD2SS` and `CVTSS2SD`. Use `XMM(0..15)` for SIMD registers;
integer transfers and conversions use 64-bit GPRs. Arithmetic, comparison and
integer conversion forms accept the supported memory operands where validated;
MOVQ transfers and scalar precision conversions require registers. No AVX forms
are implemented. Register-only `MOVAPD` copies all 128 XMM bits; its memory forms
remain unsupported. `ScalarXMMWrite` reports upper-half preservation, clearing or
full 128-bit writes for legacy SSE encodings. Unsupported forms are errors.

This module owns instruction encoding and decoding. The compiler's bounded
native amd64 lowering consumes it; full native amd64 programmes remain outside
the supported backend boundary at the pinned revision.

[`amd64obj`](../amd64obj/README.md) consumes these instructions for structured
Mach-O/ELF output, symbolic reference resolution and branch relaxation.

`Instruction` uses explicit destination/source registers. `GPR(0..15, width)`
selects an 8/16/32/64-bit view of RAX..R15. `HighByte(0..3)` selects AH..BH;
REX combinations that cannot name those registers are errors. `RegisterName`,
`Aliases` and `WriteMask` expose names, physical aliases and partial-write rules,
including zero extension on 32-bit writes. Constructors retain invalid inputs
so encoding and formatting diagnose them consistently.

Direct branches carry a signed byte `immediate` from the **end** of the
instruction and an explicit `displacementWidth` of 8 or 32. CALL requires 32.
Jcc uses architectural conditions 0..15. MOV immediates use signed bit patterns
of the selected destination width; 64-bit MOV always emits the full immediate.
Unused operands are rejected.

ADDImm/ORImm/ADCImm/SBBImm/ANDImm/SUBImm/XORImm/CMPImm and TESTImm use
`destination`, a signed `immediate` and explicit `immediateWidth`. The encoded
width is 8, 16 or 32 bits; there is no arithmetic imm64 form. For arithmetic
operations on 16/32/64-bit registers, imm8 sign-extends to the register width.
A 64-bit destination otherwise requires imm32, which also sign-extends. TEST
uses the full field width: imm8 for byte registers, imm16 for word registers
and imm32 for 32/64-bit registers. Out-of-range operands are errors.
MOVImm keeps its existing register-width field and leaves immediateWidth zero.
The encoder chooses accumulator opcodes where applicable; the decoder also
accepts the generic ModRM accumulator forms and retains their immediate width.

Shift/rotate `*Imm` forms use an unsigned `immediate` count of 0..255 with
`immediateWidth = 8`. A count of one can instead use `immediateWidth = 0` for
the implicit-one encoding. The `*CL` forms require `source = GPR(1, 8)` and
zero immediate fields. Both forms name the data register in `destination`.
Encoding preserves counts exactly; it does not pre-mask or remove operations.
Decoding retains explicit versus implicit count-one forms. Memory forms are
currently unsupported.

`MemoryOperand` uses 64-bit base/index registers, scale 1/2/4/8 with an index,
and signed byte displacements. Missing base/index supports sign-extended absolute
disp32; RIP-relative operands require both absent. RSP cannot be an index; R12
can. Encoding chooses disp8 where possible, retains mandatory displacements for
RBP/R13, and emits SIB for RSP/R12 or absent bases. MOVLoad/MOVStore use
`destination` for the data register, including stores; LEA uses it as the result.

`Encode` produces bytes without assembly text. `Decode` returns an instruction,
consumed byte count and error. Unsupported, truncated or overlength inputs
return no instruction and a zero count. Redundant prefixes outside the supported
subset are rejected. Trailing bytes belong to the caller's instruction stream.
`Format` provides Intel assembly, requiring `.intel_syntax noprefix`; branches
use a repeated numeric local label and explicit `{disp8}`/`{disp32}` to preserve
width with compatible assemblers. Explicit immediates are a semantic view:
assemblers may shorten a full-width small immediate or explicit count one. Native emission preserves
its explicit immediateWidth. This optional spelling is not an emission path.

`DescribeFixup`, `PatchDisplacement`, `ResolvePC` and `ResolveFixup` describe or
patch direct branch and RIP-relative memory fields. They retain opcode bytes and check signed
ranges, instruction-end overflow and target/addend arithmetic. They return only
the first instruction and never mutate the input. No branch is silently widened.
All feature-aware entry points currently require zero; only the `generic` CPU
profile is implemented.

On macOS, run the independent Apple Clang and LLVM MC controls explicitly:

```sh
AMD64_TEST_LLVM_MC=/path/to/llvm-mc \
  sh tests/amd64/families_test.sh /path/to/mehc
```

The corpus covers 86,498 instructions and 534,413 emitted bytes with native and
LLVM host compilers. Both assemblers independently reproduce the entire byte
stream. Another 30 independently assembled wide-form instructions check
full-width small operands and generic accumulator decoding; assembler relaxation
explicitly selects those wide forms. Another 42 controls verify explicit
count-one fields, including high-byte and REX byte registers. Tests check decoded operands, consumed lengths, every
truncation point,
branch/immediate boundaries, all supported register combinations, REX/high-byte
rejection, alias/write masks, feature policy, malformed inputs and fixup overflow.
Addressing fields are exhausted independently of the data-register matrix,
including displacement boundaries, R12 indexing and absent bases.
This does not establish compiler ABI or physical Intel runtime acceptance.

The corpus includes register BSF/BSR scans and 32/64-bit BSWAP, with invalid
operands and prefixes rejected. BSF/BSR have undefined destinations for zero
inputs; callers must guard zero. Compiler semantic coverage lives in the compiler's
`tests/toolchain/amd64_operations_test.sh` and
`tests/toolchain/amd64_scalar_calls_test.sh`, with architecture-level vectors in
`tests/amd64/families.meh`. Unary and binary lane semantics are covered by `tests/toolchain/amd64_bits_test.sh`.
