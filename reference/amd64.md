# amd64

## Functions

### fn FeaturesForCPU(cpu:string) int64, error
FeaturesForCPU returns the implemented optional features of a CPU profile.
The current baseline includes no optional instruction families.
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
