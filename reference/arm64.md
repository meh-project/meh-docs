# arm64

## Functions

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
## Constants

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
### const BarrierISHST:int64
### const BarrierISH:int64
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
## Types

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
