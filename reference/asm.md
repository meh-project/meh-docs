# asm

## Functions

### fn FeaturesForCPU(cpu:string) int64, error
FeaturesForCPU returns the implemented optional features of a CPU profile.
### fn Encode(i:Instruction) list:byte, error
Encode validates operands and emits one instruction, never assembly text.
### fn EncodeWithFeatures(i:Instruction, features:int64) list:byte, error
EncodeWithFeatures rejects unsupported feature bits independently of operands.
### fn EncodeModRM(prefix:list:byte, opcode:list:byte, width:int64, register:Register, group:int64, rm:Register, memory:MemoryOperand, immediate:int64, immediateBytes:int64) list:byte, int64, error
EncodeModRM encodes an assembly form described by its legacy prefixes,
opcode, operand width and ModRM fields. A nil register selects the supplied
opcode extension. It returns the offset of a RIP displacement, or -1.
### fn EncodeVEXModRM(prefix:list:byte, opcode:int64, mapSelect:int64, mandatory:int64, wide:bool, dst:Register, source:Register, rm:Register, memory:MemoryOperand, immediate:int64, count:int64) list:byte, int64, error
EncodeVEXModRM encodes a VEX opcode with vector registers or memory.
A nil source reserves the VEX vvvv field.
### fn Decode(data:list:byte) Instruction, int64, error
Decode reports the consumed length. Unsupported, reserved or truncated forms
return nil, zero and an error; callers retain original bytes for inspection.
Redundant prefixes outside the supported canonical subset are rejected.
### fn DecodeWithFeatures(data:list:byte, features:int64) Instruction, int64, error
DecodeWithFeatures validates the feature mask before reading input.
### fn DescribeFixup(data:list:byte) Fixup, error
DescribeFixup reports a direct branch or RIP-relative memory field.
### fn PatchDisplacement(data:list:byte, displacement:int64) list:byte, error
PatchDisplacement returns one patched instruction, preserving all other bytes.
Trailing input is not part of the instruction and is excluded from the result.
### fn ResolvePC(data:list:byte, address:uint64, target:uint64) list:byte, error
ResolvePC resolves a target against the END of the instruction without wrap.
### fn ResolveFixup(data:list:byte, address:uint64, target:uint64, addend:int64) list:byte, error
ResolveFixup applies a signed addend before resolving a PC-relative field.
### fn Format(i:Instruction) string, error
Format emits Intel-syntax assembly. Relative operands use a numeric local label
plus instruction length and byte displacement. Explicit disp8/disp32 directives
preserve the requested branch width with compatible assemblers.
Assemblers may shorten explicit immediates; their encoded width remains
explicit in Instruction and is preserved by native emission.
### fn FormatWithFeatures(i:Instruction, features:int64) string, error
FormatWithFeatures never enables optional CPU features implicitly.
### fn FormatATT(i:Instruction) string, error
FormatATT emits GNU/LLVM-compatible AT&T-syntax assembly for a decoded or
constructed instruction.
### fn FormatATTWithFeatures(i:Instruction, features:int64) string, error
FormatATTWithFeatures validates CPU features and emits AT&T-syntax assembly.
### fn GPR(number:int64, width:int64) Register
GPR retains input for validation by instruction consumers.
### fn HighByte(number:int64) Register
HighByte constructs an AH/CH/DH/BH view, numbered 0..3.
### fn XMM(number:int64) Register
XMM selects a legacy SSE register; scalar operations name its low 64 bits.
### fn X87(number:int64) Register
X87 selects an x87 floating-point stack register ST(0)..ST(7).
### fn YMM(number:int64) Register
YMM selects a 256-bit AVX register.
### fn RegisterName(r:Register) string, error
RegisterName returns the Intel spelling of a validated register view.
### fn Aliases(a:Register, b:Register) bool
Aliases reports whether valid views share the same physical register.
### fn WriteMask(r:Register) uint64, error
WriteMask describes bits defined by a register write, including zero extension.
### fn ScalarXMMWrite(i:Instruction) int64, error
ScalarXMMWrite reports the legacy destination's upper-half behaviour.
UCOMISD and stores have no XMM write; GPR destinations use WriteMask instead.
### fn EncodeCOFF(program:ELFProgram) list:byte, error
EncodeCOFF lays out shared AMD64 items and emits native COFF records.
### fn NopPadRange(data:list:byte, start:int64, count:int64)
NopPadRange writes standard multi-byte NOP instructions into data[start..start+count).
### fn EncodeELF(p:ELFProgram) list:byte, error
EncodeELF emits an AMD64 ELF64 relocatable object directly from typed output.
It consumes p and may release section items before returning an error.
### fn BuildELFObject(p:ELFProgram) elfobj.Object, error
BuildELFObject returns validated native ELF records and preserves p.
### fn BuildObject(p:Program) macho.Object, error
BuildObject relaxes branches, resolves references inside one atom and retains
relocations between independently movable atoms. Inputs remain unchanged.
### fn Instruction(value:amd64.Instruction, reference:Expression) Item
### fn EncodedPC(data:list:byte, offset:int64, reference:Expression) Item
EncodedPC retains a validated encoder's RIP-relative displacement field.
### fn Data(value:list:byte) Item
### fn Label(name:string) Item
### fn Align(exponent:int64) Item
### fn Reserve(size:int64) Item
### fn Address(width:int64, reference:Expression) Item
### fn Encode(p:Program) list:byte, error
Encode generates a native object directly from structured output.
### fn EncodeConsuming(p:Program) list:byte, error
EncodeConsuming generates a native object while releasing p's sections and
symbols as soon as they have been lowered, reducing peak memory during
Mach-O serialisation.
### fn Encode(i:Instruction) uint32, error
Encode validates every operand before returning one instruction word.
It selects baseline ARMv8-A, with no optional features.
### fn EncodeWithFeatures(i:Instruction, features:int64) uint32, error
EncodeWithFeatures additionally permits explicitly selected optional features.
### fn Decode(encoded:uint32) Instruction, error
Decode returns a supported instruction in architectural form. Semantic
aliases use their underlying opcode; redundant logical-immediate rotation
bits are retained for byte-exact decode/encode. Unknown and reserved words
return no partial instruction.
### fn DecodeWithFeatures(encoded:uint32, features:int64) Instruction, error
DecodeWithFeatures rejects unsupported optional encodings for the selected
feature set. The caller retains the original word when decoding fails.
### fn FeaturesForCPU(cpu:string) int64, error
FeaturesForCPU returns the implemented optional features of an explicit CPU
profile. Profiles do not enable unimplemented instructions or imply an
assembly dialect. The generic baseline has no optional features.
### fn DescribeFixup(word:uint32) FixupDescriptor, error
DescribeFixup recognises supported instruction fields, including the access
scale of unsigned-offset memory forms. Unknown/incompatible words fail.
### fn EncodeWithFixup(i:Instruction, features:int64) uint32, FixupDescriptor, error
EncodeWithFixup encodes a typed instruction and derives its symbolic field
from the validated operands. The issuer must check the immediate as needed.
### fn ResolveFixup(word:uint32, address:uint64, target:uint64, addend:int64) uint32, error
ResolveFixup applies a resolved symbol plus signed addend. PC-relative forms
use their architectural PC basis; page-offset forms take the low 12 bits.
No symbol lookup, layout, relaxation or relocation numbering occurs here.
### fn PatchDisplacement(word:uint32, displacement:int64) uint32, error
PatchDisplacement patches a supported PC-relative instruction, preserving
all other fields. Values are bytes, including page multiples for ADRP.
Layout, relocation records and branch relaxation remain with the consumer.
### fn PatchEncodedDisplacement(word:uint32, f:FixupDescriptor, displacement:int64) uint32, error
PatchEncodedDisplacement applies the PC-relative field returned by
EncodeWithFixup. The instruction and descriptor must have been validated
together. The displacement is checked before changing the encoded word.
### fn ResolvePC(word:uint32, address:uint64, target:uint64) uint32, error
ResolvePC resolves a target against the instruction address. ADRP uses
4 KiB architectural pages regardless of the host's virtual-memory page size.
Arithmetic never wraps across the uint64 address space.
### fn PatchPageOffset(word:uint32, byteOffset:int64) uint32, error
PatchPageOffset patches the low 12 address bits into ADD-immediate or an
unsigned-offset load/store. Values are byte offsets within a 4 KiB page;
memory access alignment is checked before scaling the instruction field.
Symbol/addend arithmetic and relocation pairing remain with the consumer.
### fn FloatImmediateBits(immediate:int64, width:int64) uint64, error
FloatImmediateBits expands an architectural imm8 into IEEE 754 S/D bits.
The 256 values are non-zero finite numbers, with four fraction bits and
unbiased exponents -3..4. This conversion performs no host floating arithmetic.
### fn FloatImmediate(bits:uint64, width:int64) int64, error
FloatImmediate returns the imm8 for exact IEEE 754 S/D bits, rejecting values
outside the architectural set, including zero, infinities and NaNs.
### fn ParseFloatImmediate(text:string) int64, error
ParseFloatImmediate parses an exactly representable AArch64 FP immediate,
including the scientific notation used by compiler-generated assembly.
### fn Format(i:Instruction) string, error
Format emits deterministic Apple/GNU-compatible baseline assembly spelling.
Displacements are numeric bytes; symbol expressions belong to the consumer.
RET always prints its register, and condition aliases use cs/cc.
### fn FormatWithFeatures(i:Instruction, features:int64) string, error
FormatWithFeatures validates CPU features independently of assembly spelling.
### fn LogicalMaskValue(mask:LogicalImmediate, width:int64) uint64, error
LogicalMaskValue evaluates a validated logical-immediate operand as bits.
### fn LogicalMask(value:uint64, width:int64) LogicalImmediate, error
LogicalMask returns a canonical architectural operand for value. Zero,
all-one masks, values exceeding width and non-encodable patterns fail.
### fn ParseLSE(name:string) int64, int64, bool, bool
ParseLSE recognises LSE mnemonics and their explicit byte/halfword forms.
The flags identify register-pair comparisons and store aliases.
### fn GPR(number:int64, width:int64) Register
GPR constructs a general-purpose register, excluding SP and ZR.
### fn ZR(width:int64) Register
ZR constructs the zero register of the requested width.
### fn SP(width:int64) Register
SP constructs the stack pointer of the requested width.
### fn SIMD(number:int64, width:int64) Register
SIMD constructs a B/H/S/D/Q view of an SIMD/FP register, including register 31.
### fn SystemRegister(op0:int64, op1:int64, crn:int64, crm:int64, op2:int64) int64, error
SystemRegister packs the architectural op0/op1/CRn/CRm/op2 fields for a raw
MRS/MSR operand. It validates encoding, not register availability, access
permission or execution privilege; those depend on the execution environment.
### fn ParseSystemRegister(name:string) int64, error
ParseSystemRegister resolves a canonical architectural system register name
(case-insensitive) or a raw S<op0>_<op1>_C<crn>_C<crm>_<op2> spelling.
### fn EncodeELF(p:ELFProgram) list:byte, error
EncodeELF emits an ARM64 ELF64 relocatable object directly from typed output.
It consumes p and may release section items before returning an error.
### fn BuildELFObject(p:ELFProgram) elfobj.Object, error
BuildELFObject returns validated native ELF records and preserves p.
### fn BuildObject(p:Program) macho.Object, error
BuildObject resolves local references and constructs native relocations. It
never reparses assembly, expands instructions or chooses scratch registers.
Out-of-range branches are reported for the producer's relaxation policy.
### fn FormatSectionDeclaration(symbol:macho.Symbol) string, error
FormatSectionDeclaration formats local, external and weak section binding.
Labels belong to the section formatter. Other native symbol attributes need
their own directives and are rejected by this deliberately limited adapter.
### fn FormatDataSection(section:OutputSection) string, error
FormatDataSection formats regular/debug data, no-dead-strip data or module-init
pointers for an assembly consumer. Symbol declarations remain with the caller.
Instructions, other attributes and control characters are rejected.
### fn FormatELFAssembly(program:ELFProgram) string, error
FormatELFAssembly renders native ELF sections and relocations for an
AArch64 assembler. The typed program remains the object producer.
### fn FormatCodeItem(item:Item, features:int64) string, error
FormatCodeItem formats one instruction or label for a Darwin assembly
consumer. The result has no indentation or trailing newline.
### fn FormatInstruction(item:Item, features:int64) string, error
FormatInstruction formats one typed instruction for a Darwin assembly
consumer. References remain symbolic; layout and relaxation stay with the
consumer. The result has no indentation or trailing newline.
### fn EncodePOOKA(p:ELFProgram) list:byte, error
EncodePOOKA resolves an AArch64 program directly into a POOKA relocatable
object without an intermediate ELF file serialisation step.
### fn Instruction(value:arm64.Instruction, reference:Expression) Item
### fn Data(value:list:byte) Item
### fn Label(name:string) Item
### fn Align(exponent:int64) Item
### fn Reserve(size:int64) Item
### fn Address(width:int64, reference:Expression) Item
### fn PackELFInstructions(items:list:Item, features:int64) list:Item, error
PackELFInstructions encodes non-symbolic runs in ELF code.
### fn PackInstructions(items:list:Item, features:int64) list:Item, error
PackInstructions encodes consecutive instructions without symbolic
operands, retaining section operations and relocation sites in order.
### fn PackFunctionInstructions(items:list:Item, features:int64, expandableCalls:map:string:bool, packSymbolic:bool) list:Item, error
PackFunctionInstructions resolves intra-function PC-relative branches whose
targets are defined in the same function without any intervening expandable
direct BL (named in expandableCalls), drops unreferenced private
Lmeh<digits> labels, and packs consecutive resolved/non-symbolic
instructions into contiguous encoded runs. When packSymbolic is true,
non-expandable symbolic instructions are also encoded inline with compact
EncodedReloc entries so the 160-byte arm64.Instruction objects are freed.
### fn Encode(p:Program) list:byte, error
Encode generates a native object directly from structured output.
### fn EncodeConsuming(p:Program) list:byte, error
EncodeConsuming generates a native object while releasing p's sections and
symbols as soon as they have been lowered, reducing peak memory during
Mach-O serialisation.
### fn AssembleAMD64(path:string, text:string, apple:bool, minOS:int64) list:byte, error
AssembleAMD64 assembles hosted AT&T AMD64 source into an ELF64 or Mach-O relocatable
object. It reports unsupported source constructs at their original line.
### fn AssembleAMD64WithDefines(path:string, text:string, apple:bool, minOS:int64, defines:list:string) list:byte, error
AssembleAMD64WithDefines assembles hosted AT&T AMD64 source with preprocessor defines.
### fn AssembleAMD64COFF(path:string, text:string, defines:list:string) list:byte, error
AssembleAMD64COFF assembles AMD64 source into a Windows COFF object.
### fn AssembleAMD64Inputs(path:string, text:string, apple:bool, coff:bool, minOS:int64, defines:list:string, includes:AssemblyInputs) list:byte, error
### fn AssembleAMD64ForCPUInputs(path:string, text:string, apple:bool, coff:bool, minOS:int64, cpu:string, defines:list:string, includes:AssemblyInputs) list:byte, error
AssembleAMD64ForCPUInputs validates the selected AMD64 CPU profile before assembling.
### fn AssembleARM64(path:string, text:string, apple:bool, minOS:int64) list:byte, error
AssembleARM64 assembles AArch64 source into an ELF64 or Mach-O relocatable
object. It reports unsupported source constructs at their original line.
### fn AssembleARM64ForCPU(path:string, text:string, apple:bool, minOS:int64, cpu:string) list:byte, error
AssembleARM64ForCPU applies the selected CPU profile while parsing source.
### fn AssembleARM64ForCPUWithDefines(path:string, text:string, apple:bool, minOS:int64, cpu:string, defines:list:string) list:byte, error
AssembleARM64ForCPUWithDefines applies the selected CPU profile and preprocessor defines.
### fn AssembleARM64ForCPUWithIncludes(path:string, text:string, apple:bool, minOS:int64, cpu:string, defines:list:string, directories:list:string) list:byte, error
AssembleARM64ForCPUWithIncludes also searches the given directories for
preprocessor headers in .S files.
### fn AssembleARM64Inputs(path:string, text:string, apple:bool, minOS:int64, cpu:string, defines:list:string, includes:AssemblyInputs) list:byte, error
### fn AssembleARM64StrictInputs(path:string, text:string, apple:bool, minOS:int64, cpu:string, defines:list:string, includes:AssemblyInputs) list:byte, error
AssembleARM64StrictInputs enforces that source .arch directives cannot exceed
the selected CPU profile's capabilities.
### fn AssembleARM64POOKAStrictInputs(path:string, text:string, cpu:string, defines:list:string, includes:AssemblyInputs) list:byte, error
AssembleARM64POOKAStrictInputs assembles AArch64 source directly into a POOKA
relocatable object while enforcing strict CPU feature gating.
### fn StandaloneSource(path:string, text:string, amd64:bool, apple:bool) bool
StandaloneSource checks expanded directives without opening any include.
Callers use this for lowercase .s input to the built-in assembler.
### fn AppendULEB(out:list:byte, value:uint64)
AppendULEB encodes an unsigned 64-bit integer as LEB128.
### fn AppendSLEB(out:list:byte, value:int64)
AppendSLEB encodes a signed 64-bit integer as LEB128.
### fn AppendF32(out:list:byte, value:float32)
AppendF32 encodes an IEEE 754 binary32 in little-endian byte order.
### fn AppendF64(out:list:byte, value:float64)
AppendF64 encodes an IEEE 754 binary64 in little-endian byte order.
### fn AppendBytes(dst:list:byte, src:list:byte)
AppendBytes appends all bytes from src onto dst.
### fn AppendName(out:list:byte, name:string)
AppendName encodes a UTF-8 name vector (ULEB128 byte length + bytes).
### fn AppendSection(out:list:byte, id:byte, payload:list:byte)
AppendSection appends a length-prefixed WebAssembly section.
## Methods

### AddLocal(FuncBuilder, valType:byte) int64
AddLocal allocates a new local variable and returns its Wasm local index.
### Op(FuncBuilder, opcode:byte)
### Block(FuncBuilder, blockType:byte)
### Loop(FuncBuilder, blockType:byte)
### If(FuncBuilder, blockType:byte)
### Else(FuncBuilder)
### End(FuncBuilder)
### Br(FuncBuilder, depth:int64)
### BrIf(FuncBuilder, depth:int64)
### BrTable(FuncBuilder, targets:list:int64, defaultTarget:int64)
### Return(FuncBuilder)
### Unreachable(FuncBuilder)
### Drop(FuncBuilder)
### Select(FuncBuilder)
### Call(FuncBuilder, funcIndex:int64)
### CallIndirect(FuncBuilder, typeIndex:int64)
### LocalGet(FuncBuilder, index:int64)
### LocalSet(FuncBuilder, index:int64)
### LocalTee(FuncBuilder, index:int64)
### GlobalGet(FuncBuilder, index:int64)
### GlobalSet(FuncBuilder, index:int64)
### I32Const(FuncBuilder, value:int64)
### I64Const(FuncBuilder, value:int64)
### F32Const(FuncBuilder, value:float32)
### F64Const(FuncBuilder, value:float64)
### MemOp(FuncBuilder, opcode:byte, alignLog2:uint64, offset:uint64)
### MemorySize(FuncBuilder)
### MemoryGrow(FuncBuilder)
### MemoryCopy(FuncBuilder)
### MemoryFill(FuncBuilder)
### TruncSat(FuncBuilder, subOpcode:uint64)
### InternType(Module, params:list:byte, results:list:byte) int64
InternType returns the deduplicated type section index for a signature.
### AddImport(Module, module:string, name:string, params:list:byte, results:list:byte) int64
AddImport registers an imported function. Must be called before AddFunc
so imported function indices remain contiguous from 0.
### AddFunc(Module, name:string, params:list:byte, results:list:byte) int64, FuncBuilder
AddFunc registers a defined function and returns its global function index
and FuncBuilder.
### AddGlobalI32(Module, name:string, mutable:bool, initial:int64) int64
AddGlobalI32 registers an i32 global and returns its global index.
### AddGlobalI64(Module, name:string, mutable:bool, initial:int64) int64
AddGlobalI64 registers an i64 global and returns its global index.
### AddGlobalF64(Module, name:string, mutable:bool, initial:float64) int64
AddGlobalF64 registers an f64 global and returns its global index.
### SetGlobalI32(Module, index:int64, initial:int64)
SetGlobalI32 updates the initialiser expression of an i32 global.
### SetMinPages(Module, pages:int64)
SetMinPages sets the minimum linear memory page count (64 KiB pages).
### AddTableFunc(Module, funcIndex:int64) int64
AddTableFunc appends funcIndex to the funcref table (slot 0 is reserved
as a nil trap sentinel) and returns its 1-based table slot index.
### AddExport(Module, name:string, kind:byte, index:int64)
### AddData(Module, offset:int64, data:list:byte)
### Encode(Module) list:byte
Encode serialises the module into a valid WebAssembly binary.
## Constants

### const NOP:int64
### const RET:int64
### const INT3:int64
### const UD2:int64
### const SYSCALL:int64
### const JMP:int64
### const CALL:int64
### const Jcc:int64
### const PUSH:int64
### const POP:int64
### const MOVReg:int64
### const MOVImm:int64
### const ADDReg:int64
### const ORReg:int64
### const ADCReg:int64
### const SBBReg:int64
### const ANDReg:int64
### const SUBReg:int64
### const XORReg:int64
### const CMPReg:int64
### const TESTReg:int64
### const SETcc:int64
SETcc writes one byte and preserves arithmetic flags.
### const LEAVE:int64
### const FeatureSSE42:int64
### const FeaturePOPCNT:int64
### const FeatureAVX:int64
### const FeatureAVX2:int64
### const FeatureBMI:int64
### const FeatureFMA:int64
### const AllFeatures:int64
### const LockXADD:int64
Locked memory forms needed by the raw runtime primitives. The register in
destination occupies ModRM.reg; CMPXCHG additionally uses implicit EAX/RAX.
### const LockCMPXCHG:int64
### const PAUSE:int64
### const BSFReg:int64
BSFReg and BSRReg accept 64-bit register operands. A zero source sets ZF
and leaves the destination undefined; callers must guard that case.
### const BSRReg:int64
### const BSWAPReg:int64
BSWAPReg reverses a 32/64-bit register and preserves flags.
### const POPCNTReg:int64
POPCNTReg counts set bits in a 32/64-bit GPR (requires FeaturePOPCNT).
### const TZCNTReg:int64
TZCNTReg counts trailing zero bits in a 32/64-bit GPR (requires FeatureBMI).
### const LZCNTReg:int64
LZCNTReg counts leading zero bits in a 32/64-bit GPR (requires FeatureBMI).
### const CRC32Reg:int64
CRC32Reg accumulates a 32/64-bit CRC32C step (requires FeatureSSE42).
### const ADDImm:int64
### const ORImm:int64
### const ADCImm:int64
### const SBBImm:int64
### const ANDImm:int64
### const SUBImm:int64
### const XORImm:int64
### const CMPImm:int64
### const TESTImm:int64
### const CALLReg:int64
CALLReg calls the 64-bit address in destination. Long mode gives this form
an implicit 64-bit operand size; only REX.B is needed for extended registers.
### const BaseIndex:int64
### const RIPRelative:int64
### const MOVLoad:int64
### const MOVStore:int64
### const LEA:int64
### const IMULReg:int64
### const DIVReg:int64
### const IDIVReg:int64
### const CQO:int64
### const MULReg:int64
MULReg multiplies RAX by destination into RDX:RAX. CF/OF indicate a nonzero
high half; the remaining arithmetic flags are undefined. Only GPR64 is valid.
### const PUSHMem:int64
### const PUSHImm:int64
### const RegisterGPR:int64
### const RegisterHighByte:int64
### const RegisterXMM:int64
### const RegisterYMM:int64
### const RegisterX87:int64
### const MOVSDReg:int64
Scalar SSE2 is mandatory in long mode. These legacy encodings deliberately
expose no AVX forms or implicit CPU-feature selection.
### const MOVSDLoad:int64
### const MOVSDStore:int64
### const ADDSD:int64
### const SUBSD:int64
### const MULSD:int64
### const DIVSD:int64
### const UCOMISD:int64
### const XORPD:int64
### const CVTSI2SD:int64
### const CVTTSD2SI:int64
### const MOVQToXMM:int64
### const MOVQFromXMM:int64
### const CVTSD2SS:int64
### const CVTSS2SD:int64
### const MOVAPD:int64
Register-only full-width SSE2 move; existing opcode values remain stable.
### const PreserveHigh64:int64
### const ClearHigh64:int64
### const Write128:int64
### const ROLImm:int64
### const RORImm:int64
### const RCLImm:int64
### const RCRImm:int64
### const SHLImm:int64
### const SHRImm:int64
### const SARImm:int64
### const ROLCL:int64
### const RORCL:int64
### const RCLCL:int64
### const RCRCL:int64
### const SHLCL:int64
### const SHRCL:int64
### const SARCL:int64
### const PLT:int64
### const GOTTPOFF:int64
### const TPOFF:int64
### const DTPOFF:int64
### const GOTRelaxed:int64
### const MaxOutputBytes:int64
### const ItemInstruction:int64
### const ItemData:int64
### const ItemLabel:int64
### const ItemAlign:int64
### const ItemReserve:int64
### const ItemAddress:int64
### const Direct:int64
### const GOT:int64
### const TLVP:int64
### const ADDImm:int64
### const ADDSImm:int64
### const SUBImm:int64
### const SUBSImm:int64
### const ADDReg:int64
### const ADDSReg:int64
### const SUBReg:int64
### const SUBSReg:int64
### const ADDExt:int64
### const ADDSExt:int64
### const SUBExt:int64
### const SUBSExt:int64
### const LSL:int64
### const LSR:int64
### const ASR:int64
### const UXTB:int64
### const UXTH:int64
### const UXTW:int64
### const UXTX:int64
### const SXTB:int64
### const SXTH:int64
### const SXTW:int64
### const SXTX:int64
### const B:int64
Opcode values describe supported architectural instructions, not aliases.
### const BL:int64
### const BCond:int64
### const CBZ:int64
### const CBNZ:int64
### const TBZ:int64
### const TBNZ:int64
### const BR:int64
### const BLR:int64
### const RET:int64
### const ADR:int64
### const ADRP:int64
### const LDAXR:int64
### const STLXR:int64
### const STXR:int64
### const STLR:int64
### const CLREX:int64
### const LDXR:int64
### const LDAR:int64
### const CAS:int64
### const LDADD:int64
### const LDADDL:int64
### const LDADDA:int64
### const LDADDAL:int64
### const BaseOnly:int64
### const SDOT:int64
### const UDOT:int64
### const LDAPR:int64
### const LDAPRB:int64
### const LDAPRH:int64
### const FADDH:int64
### const FSUBH:int64
### const FMULH:int64
### const FDIVH:int64
### const CRC32B:int64
### const CRC32H:int64
### const CRC32W:int64
### const CRC32X:int64
### const CRC32CB:int64
### const CRC32CH:int64
### const CRC32CW:int64
### const CRC32CX:int64
### const FeatureCRC:int64
### const FeatureCrypto:int64
### const FeatureLSE:int64
### const FeatureDotProd:int64
### const FeatureRCPC:int64
### const FeatureFP16:int64
### const AllFeatures:int64
### const FixupBranch26:int64
### const FixupBranch19:int64
### const FixupBranch14:int64
### const FixupADR21:int64
### const FixupADRP21:int64
### const FixupPageAdd12:int64
### const FixupPageMemory12:int64
### const FixupLiteral19:int64
### const PCNone:int64
### const PCInstruction:int64
### const PCPage:int64
### const MADD:int64
### const MSUB:int64
### const SMADDL:int64
### const SMSUBL:int64
### const UMADDL:int64
### const UMSUBL:int64
### const SMULH:int64
### const UMULH:int64
### const CSEL:int64
### const CSINC:int64
### const CSINV:int64
### const CSNEG:int64
### const CCMN:int64
### const CCMP:int64
### const ADC:int64
### const ADCS:int64
### const SBC:int64
### const SBCS:int64
### const SBFM:int64
### const BFM:int64
### const UBFM:int64
### const EXTR:int64
### const LSLV:int64
### const LSRV:int64
### const ASRV:int64
### const RORV:int64
### const UDIV:int64
### const SDIV:int64
### const RBIT:int64
### const REV16:int64
### const REV32:int64
### const REV:int64
### const CLZ:int64
### const CLS:int64
### const ANDReg:int64
### const ORRReg:int64
### const EORReg:int64
### const ANDSReg:int64
### const BICReg:int64
### const ORNReg:int64
### const EONReg:int64
### const BICSReg:int64
### const MOVN:int64
### const MOVZ:int64
### const MOVK:int64
### const ROR:int64
### const ANDImm:int64
### const ORRImm:int64
### const EORImm:int64
### const ANDSImm:int64
### const CASL:int64
### const CASA:int64
### const CASAL:int64
### const CASP:int64
### const CASPL:int64
### const CASPA:int64
### const CASPAL:int64
### const LDRLiteral:int64
### const LDRSWLiteral:int64
### const LDP:int64
### const STP:int64
### const LDPSW:int64
### const SignedOffset:int64
### const LDR:int64
### const STR:int64
### const LDRB:int64
### const STRB:int64
### const LDRH:int64
### const STRH:int64
### const LDRSB:int64
### const LDRSH:int64
### const LDRSW:int64
### const LDUR:int64
### const STUR:int64
### const LDURB:int64
### const STURB:int64
### const LDURH:int64
### const STURH:int64
### const LDURSB:int64
### const LDURSH:int64
### const LDURSW:int64
### const UnsignedOffset:int64
### const UnscaledOffset:int64
### const PreIndex:int64
### const PostIndex:int64
### const RegisterOffset:int64
### const RegisterGPR:int64
### const RegisterZero:int64
### const RegisterSP:int64
### const RegisterSIMD:int64
### const FMOVReg:int64
### const FCVT:int64
### const FADD:int64
### const FSUB:int64
### const FMUL:int64
### const FDIV:int64
### const FNEG:int64
### const FCMP:int64
### const FCMPZero:int64
### const FMOVImm:int64
### const SCVTF:int64
### const UCVTF:int64
### const FCVTZS:int64
### const FCVTZU:int64
### const FMADD:int64
### const FMSUB:int64
### const FNMADD:int64
### const FNMSUB:int64
### const UQXTNScalar:int64
### const MRS:int64
### const MSR:int64
### const SVC:int64
### const YIELD:int64
### const DMB:int64
### const DSB:int64
### const ISB:int64
### const SEV:int64
### const WFE:int64
### const SYS:int64
### const SMC:int64
### const BRK:int64
### const WFI:int64
### const HLT:int64
### const ERET:int64
### const HVC:int64
### const DAIFSet:int64
### const DAIFClear:int64
### const BarrierOSHLD:int64
### const BarrierOSHST:int64
### const BarrierOSH:int64
### const BarrierNSHLD:int64
### const BarrierNSHST:int64
### const BarrierNSH:int64
### const BarrierISHLD:int64
### const BarrierISHST:int64
### const BarrierISH:int64
### const BarrierLD:int64
### const BarrierST:int64
### const BarrierSY:int64
### const NZCV:int64
### const FPCR:int64
### const FPSR:int64
### const TPIDR_EL0:int64
### const TPIDRRO_EL0:int64
### const CNTVCT_EL0:int64
### const CNTFRQ_EL0:int64
### const CTR_EL0:int64
### const VDUPGP:int64
### const VDUPLane:int64
### const VADD:int64
### const VSUB:int64
### const VAND:int64
### const VORR:int64
### const VEOR:int64
### const VFADD:int64
### const VFSUB:int64
### const VFMUL:int64
### const VFDIV:int64
### const AESE:int64
### const AESMC:int64
### const PMULL:int64
### const VMOVIByte:int64
### const VUMOVByte:int64
### const VMOVIDouble:int64
### const VBIC:int64
### const VORN:int64
### const VMVN:int64
### const VCMEQ:int64
### const VCMEQZero:int64
### const VCMTST:int64
### const VADDP:int64
### const VREV64:int64
### const VZIP1:int64
### const VZIP2:int64
### const VEXT:int64
### const VTBL:int64
### const VINSRegister:int64
### const VINSLane:int64
### const VUMOV:int64
### const VUADDW:int64
### const VUSHLL:int64
### const VXTN:int64
### const VUSHR:int64
### const VUSRA:int64
### const VMOVIShift:int64
### const VScalarLane:int64
### const VADDV:int64
### const VLD1Lane:int64
### const VST1Lane:int64
### const VADDPScalar:int64
### const VUZP1:int64
### const VUZP2:int64
### const VTRN1:int64
### const VTRN2:int64
### const VSADDW:int64
### const VSADDL:int64
### const VSSUBW:int64
### const VSSUBL:int64
### const VSSHLL:int64
### const VLD2:int64
### const VLD3:int64
### const VLD4:int64
### const GOTTPREL:int64
### const TLSDESC:int64
### const MaxOutputBytes:int64
### const ItemInstruction:int64
### const ItemData:int64
### const ItemLabel:int64
### const ItemAlign:int64
### const ItemReserve:int64
### const ItemAddress:int64
### const Direct:int64
### const GOT:int64
### const TLVP:int64
### const OpUnreachable:byte
Control instructions.
### const OpNop:byte
### const OpBlock:byte
### const OpLoop:byte
### const OpIf:byte
### const OpElse:byte
### const OpEnd:byte
### const OpBr:byte
### const OpBrIf:byte
### const OpBrTable:byte
### const OpReturn:byte
### const OpCall:byte
### const OpCallIndirect:byte
### const OpDrop:byte
Parametric instructions.
### const OpSelect:byte
### const OpLocalGet:byte
Variable instructions.
### const OpLocalSet:byte
### const OpLocalTee:byte
### const OpGlobalGet:byte
### const OpGlobalSet:byte
### const OpI32Load:byte
Memory instructions.
### const OpI64Load:byte
### const OpF32Load:byte
### const OpF64Load:byte
### const OpI32Load8S:byte
### const OpI32Load8U:byte
### const OpI32Load16S:byte
### const OpI32Load16U:byte
### const OpI64Load8S:byte
### const OpI64Load8U:byte
### const OpI64Load16S:byte
### const OpI64Load16U:byte
### const OpI64Load32S:byte
### const OpI64Load32U:byte
### const OpI32Store:byte
### const OpI64Store:byte
### const OpF32Store:byte
### const OpF64Store:byte
### const OpI32Store8:byte
### const OpI32Store16:byte
### const OpI64Store8:byte
### const OpI64Store16:byte
### const OpI64Store32:byte
### const OpMemorySize:byte
### const OpMemoryGrow:byte
### const OpI32Const:byte
Constants.
### const OpI64Const:byte
### const OpF32Const:byte
### const OpF64Const:byte
### const OpI32Eqz:byte
i32 comparisons.
### const OpI32Eq:byte
### const OpI32Ne:byte
### const OpI32LtS:byte
### const OpI32LtU:byte
### const OpI32GtS:byte
### const OpI32GtU:byte
### const OpI32LeS:byte
### const OpI32LeU:byte
### const OpI32GeS:byte
### const OpI32GeU:byte
### const OpI64Eqz:byte
i64 comparisons.
### const OpI64Eq:byte
### const OpI64Ne:byte
### const OpI64LtS:byte
### const OpI64LtU:byte
### const OpI64GtS:byte
### const OpI64GtU:byte
### const OpI64LeS:byte
### const OpI64LeU:byte
### const OpI64GeS:byte
### const OpI64GeU:byte
### const OpF32Eq:byte
f32 comparisons.
### const OpF32Ne:byte
### const OpF32Lt:byte
### const OpF32Gt:byte
### const OpF32Le:byte
### const OpF32Ge:byte
### const OpF64Eq:byte
f64 comparisons.
### const OpF64Ne:byte
### const OpF64Lt:byte
### const OpF64Gt:byte
### const OpF64Le:byte
### const OpF64Ge:byte
### const OpI32Clz:byte
i32 numeric.
### const OpI32Ctz:byte
### const OpI32Popcnt:byte
### const OpI32Add:byte
### const OpI32Sub:byte
### const OpI32Mul:byte
### const OpI32DivS:byte
### const OpI32DivU:byte
### const OpI32RemS:byte
### const OpI32RemU:byte
### const OpI32And:byte
### const OpI32Or:byte
### const OpI32Xor:byte
### const OpI32Shl:byte
### const OpI32ShrS:byte
### const OpI32ShrU:byte
### const OpI32Rotl:byte
### const OpI32Rotr:byte
### const OpI64Clz:byte
i64 numeric.
### const OpI64Ctz:byte
### const OpI64Popcnt:byte
### const OpI64Add:byte
### const OpI64Sub:byte
### const OpI64Mul:byte
### const OpI64DivS:byte
### const OpI64DivU:byte
### const OpI64RemS:byte
### const OpI64RemU:byte
### const OpI64And:byte
### const OpI64Or:byte
### const OpI64Xor:byte
### const OpI64Shl:byte
### const OpI64ShrS:byte
### const OpI64ShrU:byte
### const OpI64Rotl:byte
### const OpI64Rotr:byte
### const OpF32Abs:byte
f32 numeric.
### const OpF32Neg:byte
### const OpF32Ceil:byte
### const OpF32Floor:byte
### const OpF32Trunc:byte
### const OpF32Nearest:byte
### const OpF32Sqrt:byte
### const OpF32Add:byte
### const OpF32Sub:byte
### const OpF32Mul:byte
### const OpF32Div:byte
### const OpF32Min:byte
### const OpF32Max:byte
### const OpF32Copysign:byte
### const OpF64Abs:byte
f64 numeric.
### const OpF64Neg:byte
### const OpF64Ceil:byte
### const OpF64Floor:byte
### const OpF64Trunc:byte
### const OpF64Nearest:byte
### const OpF64Sqrt:byte
### const OpF64Add:byte
### const OpF64Sub:byte
### const OpF64Mul:byte
### const OpF64Div:byte
### const OpF64Min:byte
### const OpF64Max:byte
### const OpF64Copysign:byte
### const OpI32WrapI64:byte
Conversions.
### const OpI32TruncF32S:byte
### const OpI32TruncF32U:byte
### const OpI32TruncF64S:byte
### const OpI32TruncF64U:byte
### const OpI64ExtendI32S:byte
### const OpI64ExtendI32U:byte
### const OpI64TruncF32S:byte
### const OpI64TruncF32U:byte
### const OpI64TruncF64S:byte
### const OpI64TruncF64U:byte
### const OpF32ConvertI32S:byte
### const OpF32ConvertI32U:byte
### const OpF32ConvertI64S:byte
### const OpF32ConvertI64U:byte
### const OpF32DemoteF64:byte
### const OpF64ConvertI32S:byte
### const OpF64ConvertI32U:byte
### const OpF64ConvertI64S:byte
### const OpF64ConvertI64U:byte
### const OpF64PromoteF32:byte
### const OpI32ReinterpretF32:byte
### const OpI64ReinterpretF64:byte
### const OpF32ReinterpretI32:byte
### const OpF64ReinterpretI64:byte
### const OpI32Extend8S:byte
Sign-extension instructions (standard in all Wasm engines).
### const OpI32Extend16S:byte
### const OpI64Extend8S:byte
### const OpI64Extend16S:byte
### const OpI64Extend32S:byte
### const OpPrefixFC:byte
0xFC prefix instructions (saturating truncations + bulk memory).
### const SubI32TruncSatF32S:uint64
### const SubI32TruncSatF32U:uint64
### const SubI32TruncSatF64S:uint64
### const SubI32TruncSatF64U:uint64
### const SubI64TruncSatF32S:uint64
### const SubI64TruncSatF32U:uint64
### const SubI64TruncSatF64S:uint64
### const SubI64TruncSatF64U:uint64
### const SubMemoryCopy:uint64
### const SubMemoryFill:uint64
### const ValI32:byte
### const ValI64:byte
### const ValF32:byte
### const ValF64:byte
### const ValFuncRef:byte
### const BlockEmpty:byte
### const SectionCustom:byte
### const SectionType:byte
### const SectionImport:byte
### const SectionFunction:byte
### const SectionTable:byte
### const SectionMemory:byte
### const SectionGlobal:byte
### const SectionExport:byte
### const SectionStart:byte
### const SectionElement:byte
### const SectionCode:byte
### const SectionData:byte
### const ImportFunc:byte
### const ImportTable:byte
### const ImportMemory:byte
### const ImportGlobal:byte
### const ExportFunc:byte
### const ExportTable:byte
### const ExportMemory:byte
### const ExportGlobal:byte
### const MutConst:byte
### const MutVar:byte
## Types

### Instruction
Instruction represents supported long-mode forms, without compiler or object
policy. Register binary operations use destination/source; MOVImm uses destination and
immediate (a signed bit pattern for the selected width). Direct branches use
immediate as a signed byte displacement from the END of the instruction,
and displacementWidth is explicitly 8 or 32. CALL requires 32. Jcc conditions
use the architectural 0..15 numbering. Unused operands must be absent/zero.
Integer arithmetic/test immediates require immediateWidth: 8/16/32 encoded
bits. An imm8 arithmetic operand and every imm32 on a 64-bit register are
sign-extended to the destination width. MOVImm uses the register width when
immediateWidth is zero, or sign-extends an explicit imm32 into a 64-bit GPR.
Immediate shifts use an unsigned byte count with immediateWidth 8, or an
implicit count of one with immediateWidth zero. CL forms explicitly name
GPR(1, 8) as source and leave both immediate fields zero. Counts are encoded
unchanged; architectural masking is performed by the CPU.
### Fixup
Fixup describes a signed byte-displacement field relative to instruction end.
Symbol expressions, relaxation and container relocations belong to consumers.
### MemoryOperand
MemoryOperand describes 64-bit addressing. BaseIndex permits absent base or
index, including a sign-extended absolute disp32. Index scales are 1/2/4/8;
without an index, scale must be zero. RSP is not an index; R12 is valid.
RIPRelative requires absent base/index/scale and uses instruction-end PC.
### Register
Register selects an architectural register view. GPR numbers 0..15 name
RAX..R15; HighByte numbers 0..3 name AH..BH and cannot coexist with REX.
A 32-bit destination clears its upper half; 8/16-bit writes preserve it.
### ELFDeclaration
ELFDeclaration preserves native ELF symbol metadata. Defined declarations
bind their names to labels, with zero input section/value. Other declarations
retain undefined, absolute/common or explicit local section-symbol fields.
### ELFOutputSection
ELFOutputSection carries native ELF attributes with the shared typed items.
### ELFProgram
ELFProgram selects native ELF policy without converting Mach-O metadata.
Sections form independent layout units; interposable symbols keep relocations.
### Expression
Expression names a target plus a signed byte addend, optionally subtracting
a second symbol. Flavour selects explicit target-format reference rules
independently of instruction spelling. Instructions cannot subtract symbols.
### Item
Item is one structured output operation. Instructions carry validated AMD64
operands; address data carries a symbolic expression. Labels/alignment/reserve
are layout operations. No assembly text is parsed or retained.
### OutputSection
OutputSection retains native attributes and an ordered list of operations.
Alignment pads with zero bytes; code producers choose explicit instructions
when another padding policy is required. Zero-fill sections contain only
labels, alignment and reserve operations.
### Program
Program is typed AMD64 output. Section symbols must have zero section/value:
their names bind labels and layout supplies the final values. Other native
symbol kinds and descriptors retain their Mach-O meaning. Undeclared labels
are temporary; they do not create dead-stripping boundaries or nlist entries.
### Instruction
Instruction represents one architectural instruction, with explicit register
roles and widths. Branch tests and address generation use rd; register
branches use rn. Arithmetic uses rd, rn and (for register forms) rm.
For PC-relative forms, immediate is a signed byte displacement from the
instruction (or its 4 KiB page for ADRP). ADD/SUB immediates are unshifted
12-bit values, with shift 0 or 12. Condition uses encodings 0..15.
SBFM/BFM/UBFM use shift for immr and bit for imms. EXTR uses shift for
its extraction amount and rm for its second source.
CCMN/CCMP use bit for the four-bit NZCV fallback and either rm or immediate.
Accumulating multiplies use ra; high-half multiplies have no accumulator.
Addressed loads/stores use rd as the data register and memory for the full
address, leaving the arithmetic rn/rm/immediate fields empty.
Paired transfers additionally use rt2 for their second data register.
Scalar FP uses SIMD S/D registers. FCMP uses rn/rm and FCMPZero only rn;
neither has rd. FMOVImm uses immediate for the raw eight-bit constant field.
Vector compute uses elementWidth for its arrangement and bit for DUP's lane.
Exclusive stores additionally use rs for the W status result.
MRS/MSR use a packed systemRegister operand; MRS uses rd and MSR uses rn.
SYS packs op1/CRn/CRm/op2 into immediate and uses rn for Xt.
Unused fields must be zero, avoiding silently ignored operands.
### FixupDescriptor
FixupDescriptor describes an architectural field independently of object
formats. Consumers attach their target expression/addend and source position.
Bits and scale describe the encoded immediate; mask identifies changed bits.
### LogicalImmediate
LogicalImmediate represents a repeated, rotated run of one bits. Element
width is 2/4/8/16/32/64; ones is 1..elementWidth-1. Rotation retains the raw
architectural 6-bit immr field, including redundant high bits on small
elements. LogicalMask constructs its canonical form from an integer value.
### MemoryOperand
MemoryOperand keeps byte offsets and index extension separate from data
width. Base is always Xn/SP. RegisterOffset uses index and extension;
scaled retains the architectural S bit, even for byte accesses where both
choices shift by zero. Other modes require no index/extension/scaled fields.
### Register
Register preserves the architectural role of encoded register number 31.
GPR numbers are 0..30; Zero and SP require number 31. SIMD numbers are 0..31.
Width is in bits and selects B/H/S/D/Q for memory. Vector computation uses
total widths 64/128 and an explicit elementWidth on its Instruction.
Constructors retain invalid input so Encode can diagnose it consistently.
### ELFDeclaration
ELFDeclaration preserves native ELF symbol metadata. Defined declarations
bind their names to labels, with zero input section/value. Other declarations
retain undefined, absolute/common or explicit local section-symbol fields.
### ELFOutputSection
ELFOutputSection carries native ELF attributes with the shared typed items.
### ELFProgram
ELFProgram selects native ELF policy without converting Mach-O metadata.
Sections form independent layout units; interposable symbols keep relocations.
### Expression
Expression names a target plus a signed byte addend, optionally subtracting
a second symbol. Flavour selects direct, GOT or TLVP references independently
of instruction spelling. Instruction expressions cannot contain subtraction.
### EncodedReloc
EncodedReloc records one symbolic instruction fixup inside a packed
itemEncodedInstructions byte block.
### Item
Item is one structured output operation. Instructions carry validated ARM64
operands; address data carries a symbolic expression. Labels/alignment/reserve
are layout operations. No assembly text is parsed or retained.
### OutputSection
OutputSection retains native attributes and an ordered list of operations.
Alignment pads with zero bytes; code producers choose explicit instructions
when another padding policy is required. Zero-fill sections contain only
labels, alignment and reserve operations.
### Program
Program is typed ARM64 output. Section symbols must have zero section/value:
their names bind labels and layout supplies the final values. Other native
symbol kinds and descriptors retain their Mach-O meaning. Undeclared labels
are temporary; they do not create dead-stripping boundaries or nlist entries.
### AssemblyInputs
AssemblyInputs holds the exact include contents consumed by one assembly.
### FuncBuilder
FuncBuilder accumulates locals and WebAssembly bytecode for one defined function.
### Module
Module builds and encodes a complete WebAssembly binary module.
### FuncType
FuncType describes a WebAssembly function signature.
### ImportFuncDef
ImportFuncDef describes an imported host/WASI function.
### ExportDef
ExportDef describes a module export.
### GlobalDef
GlobalDef describes a module global variable.
### DataSegment
DataSegment describes an active linear memory data segment.
