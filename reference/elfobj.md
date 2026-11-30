# elfobj

## Functions

### fn EncodeLinuxExecutable(input:Object, machine:int64, entry:string) list:byte, error
EncodeLinuxExecutable places a closed, runtime-free ELF object at a fixed
address. It resolves references within that object and never modifies it.
The entry symbol must identify a file-backed executable byte.
### fn LinkLinuxHosted(request:LinuxLinkRequest) LinuxLinkResult, error
LinkLinuxHosted links ordered native inputs into an ELF64 executable or shared image.
### fn LinkLinuxExecutable(inputs:list:Object, machine:int64, entry:string) list:byte, error
LinkLinuxExecutable resolves ordered relocatable inputs for a closed Linux
executable. The input objects and all of their records remain unchanged.
### fn EncodeAMD64(o:Object) list:byte, error
EncodeAMD64 emits a little-endian ELF64 x86_64 ET_REL object.
### fn ValidateAMD64(o:Object) error
ValidateAMD64 checks records and layout without allocating encoded file bytes.
### fn EncodeARM64(o:Object) list:byte, error
EncodeARM64 emits a little-endian ELF64 AArch64 ET_REL object.
### fn ValidateARM64(o:Object) error
ValidateARM64 checks records and layout without allocating encoded file bytes.
### fn EncodeAMD64Limit(o:Object, limit:int64) list:byte, error
EncodeAMD64Limit bounds output allocation before emitting an x86_64 object.
### fn EncodeARM64Limit(o:Object, limit:int64) list:byte, error
EncodeARM64Limit bounds output allocation before emitting an AArch64 object.
### fn BindsLocally(s:Symbol) bool
BindsLocally reports binding policy for a defined symbol. Weak definitions
may be replaced even with hidden visibility; default-visible globals may be
interposed. Record validity remains the object's validator's responsibility.
### fn ReferenceAddend(addend:int64, bias:int64, offset:int64) int64, error
ReferenceAddend combines a signed source constant, PC bias and label offset
without rejecting representable sums because an intermediate term overflows.
### fn DecodeRelocatable(data:list:byte) Object, int64, error
DecodeRelocatable reads an ELF64 AMD64 or ARM64 RELA object into the
writer model, preserving section and symbol references.
### fn StripRelocatableDebug(data:list:byte) list:byte, error
StripRelocatableDebug rewrites an ELF64 RELA object without DWARF sections,
their relocation tables, or symbols defined in those sections.
### fn LinkScriptELF(inputs:list:Object, machine:int64, source:string, entry:string, omitLocals:bool) list:byte, string, error
LinkScriptELF links closed ARM64 or AMD64 objects using the freestanding ELF
script subset. An explicit entry overrides ENTRY; absent both, use _start.
### fn LinkScriptELFFile(inputs:list:Object, machine:int64, path:string, entry:string, omitLocals:bool) list:byte, string, error
LinkScriptELFFile reads the script and its INCLUDE directives from disk.
### fn LinkKernelARM64(inputs:list:Object, source:string, entry:string) list:byte, string, error
LinkKernelARM64 links an ARM64 kernel using its four KiB mapping granule.
### fn EncodeTextExecutable(text:list:byte, machine:int64) list:byte, error
EncodeTextExecutable wraps resolved text with a Linux entry point at its
first instruction. The image has one read-execute load and a non-executable
stack. Its caller resolves all symbols before passing the text.
## Methods

### Error(SymbolReferences) error
Error returns an error encountered while indexing the supplied symbols.
### Lookup(SymbolReferences, name:string) int64, bool
Lookup returns the original index of a named symbol.
### Section(SymbolReferences, section:int64, offset:int64, addend:int64, bias:int64) int64, int64, error
Section resolves an offset within a section to a local section symbol and
explicit signed addend. Sections must exist before resolving references.
## Constants

### const SectionGroup:int64
### const GroupMember:uint64
### const MachineAMD64:int64
### const MachineARM64:int64
### const Progbits:int64
### const Nobits:int64
### const InitArray:int64
### const AMD64Unwind:int64
### const Write:uint64
### const Alloc:uint64
### const Exec:uint64
### const Merge:uint64
### const Strings:uint64
### const TLS:uint64
### const Local:int64
### const Global:int64
### const Weak:int64
### const NoType:int64
### const ObjectType:int64
### const Function:int64
### const SectionType:int64
### const File:int64
### const TLSType:int64
### const GNUIndirectFunction:int64
### const Undefined:int64
### const Absolute:int64
### const Common:int64
### const MaxObjectBytes:int64
### const AMD64Abs64:int64
### const AMD64PC32:int64
### const AMD64PLT32:int64
### const AMD64GOTPCREL:int64
### const AMD64Abs32:int64
### const AMD64Abs32S:int64
### const AMD64DTPOFF64:int64
### const AMD64TPOFF64:int64
### const AMD64TLSGD:int64
### const AMD64TLSLD:int64
### const AMD64DTPOFF32:int64
### const AMD64GOTTPOFF:int64
### const AMD64TPOFF32:int64
### const AMD64PC64:int64
### const AMD64GOTPC32TLSDesc:int64
### const AMD64TLSDescCall:int64
### const AMD64GOTPCRELX:int64
### const AMD64REXGOTPCRELX:int64
### const ARM64Abs64:int64
### const ARM64Abs32:int64
### const ARM64Abs16:int64
### const ARM64Prel64:int64
### const ARM64Prel32:int64
### const ARM64Prel16:int64
### const ARM64Literal19:int64
### const ARM64ADRPrelLo21:int64
### const ARM64ADRPrelPageHi21:int64
### const ARM64AddAbsLo12:int64
### const ARM64LDST8AbsLo12:int64
### const ARM64TestBranch14:int64
### const ARM64CondBranch19:int64
### const ARM64Jump26:int64
### const ARM64Call26:int64
### const ARM64LDST16AbsLo12:int64
### const ARM64LDST32AbsLo12:int64
### const ARM64LDST64AbsLo12:int64
### const ARM64LDST128AbsLo12:int64
### const ARM64ADRGOTPage:int64
### const ARM64LD64GOTLo12:int64
### const ARM64LD64GOTPageLo15:int64
### const ARM64TLSGDADRLo21:int64
### const ARM64TLSGDADRPage:int64
### const ARM64TLSGDAddLo12:int64
### const ARM64TLSLDADRLo21:int64
### const ARM64TLSLDADRPage:int64
### const ARM64TLSLDAddLo12:int64
### const ARM64TLSLDAddDTPRELHi12:int64
### const ARM64TLSLDAddDTPRELLo12:int64
### const ARM64TLSLDAddDTPRELLo12NC:int64
### const ARM64TLSIEADRGOTTPRELPage:int64
### const ARM64TLSIELD64GOTTPRELLo12:int64
### const ARM64TLSLEAddTPRELHi12:int64
### const ARM64TLSLEAddTPRELLo12Checked:int64
### const ARM64TLSLEAddTPRELLo12:int64
### const ARM64TLSDESCADRPage:int64
### const ARM64TLSDESCLD64Lo12:int64
### const ARM64TLSDESCAddLo12:int64
### const ARM64TLSDESCCall:int64
## Types

### LinuxLinkInput
LinuxLinkInput is one ordered input to a hosted link. A group is searched
repeatedly for archive members. AsNeeded applies to shared objects.
### LinuxLinkRequest
LinuxLinkRequest describes a hosted ELF executable or shared library. Interpreter
is the target's runtime path. Its presence selects a PIE with entry
at the named symbol, defaulting to _start.
### LinuxLinkResult
LinuxLinkResult returns the image and the inputs that entered the link.
### Relocation
Relocation is an ELF64 RELA record. Symbol indexes the original Object.symbols
list from zero; the writer remaps it after stable local/global grouping.
Signed addends are explicit, never inferred from section contents.
### Section
Section contains native flags and file bytes or a NOBITS virtual extent.
Alignment is a power-of-two exponent. Entry size retains merge/string policy.
Generated symbol/string/relocation tables are owned by the writer.
### Symbol
Symbol retains ELF binding, type, visibility, extent and section-relative
value. Section ordinals start at one; Undefined/Absolute/Common are explicit.
Common values represent alignment. Empty names are permitted for section symbols.
### Object
Object holds relocatable sections and symbols without compiler dependencies.
OS ABI and ABI version retain target policy; machine selection is explicit
in EncodeAMD64/EncodeARM64. e_flags is zero for both supported architectures.
### SymbolReferences
SymbolReferences indexes a producer's named symbols and synthesises local
section symbols for temporary references. Named symbols must be unique; the
caller owns byte layout. Do not modify the symbol list after construction
except through Section, which appends symbols without changing old indexes.
