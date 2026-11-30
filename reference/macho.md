# macho

## Functions

### fn EncodeAMD64(o:Object) list:byte, error
EncodeAMD64 serialises a generic x86_64 macOS MH_OBJECT. Relocation kinds
use AMD64Reloc constants; all addends are in the section bytes.
### fn EncodeAMD64Limit(o:Object, limit:int64) list:byte, error
EncodeAMD64Limit additionally bounds file bytes before output allocation.
### fn SectionAddressesAMD64(o:Object) list:uint64, error
SectionAddressesAMD64 returns validated virtual section bases for AMD64 output.
### fn DecodeAMD64(data:list:byte) Object, error
DecodeAMD64 reads a generic x86_64 macOS relocatable Mach-O object.
### fn DecodeAMD64WithAddresses(data:list:byte) Object, list:uint64, error
DecodeAMD64WithAddresses also retains original bases for local relocations.
### fn DecodeARM64(data:list:byte) Object, error
DecodeARM64 reads a 64-bit macOS ARM64 relocatable object, retaining native
section, symbol and relocation records for a linker. Unsupported symbol or
load-command forms fail rather than silently losing their link semantics.
### fn DecodeARM64WithAddresses(data:list:byte) Object, list:uint64, error
DecodeARM64WithAddresses also returns the original section addresses in
section order. They are needed to relocate local section-relative pointers
after placing input sections at their final addresses.
### fn DecodeARM64ForLink(data:list:byte, addresses:list:uint64, instructionRows:list:list:uint64) Object, error
DecodeARM64ForLink retains ordered instruction relocations as packed words
in the corresponding section row. All other rows use Section.relocations.
### fn EncodeARM64(o:Object) list:byte, error
EncodeARM64 serialises an MH_OBJECT using native ARM64/macOS load commands.
### fn SectionAddresses(o:Object) list:uint64, error
SectionAddresses returns the writer's virtual section bases without encoding
file bytes. Consumers use these for local section-relative data relocations.
It applies the same validation and layout as EncodeARM64, without mutation.
### fn EncodeARM64Limit(o:Object, limit:int64) list:byte, error
EncodeARM64Limit additionally bounds file bytes before allocating the output.
Virtual zero-fill extents do not consume file bytes.
## Constants

### const AMD64RelocUnsigned:int64
### const AMD64RelocSigned:int64
### const AMD64RelocBranch:int64
### const AMD64RelocGOTLoad:int64
### const AMD64RelocGOT:int64
### const AMD64RelocSubtractor:int64
### const AMD64RelocSigned1:int64
### const AMD64RelocSigned2:int64
### const AMD64RelocSigned4:int64
### const AMD64RelocTLV:int64
### const SymbolUndefined:int64
### const SymbolAbsolute:int64
### const SymbolIndirect:int64
### const SymbolSection:int64
### const SymbolWeakReference:int64
### const SymbolWeakDefinition:int64
### const SymbolNoDeadStrip:int64
### const SymbolAlternateEntry:int64
### const SubsectionsViaSymbols:int64
### const MaxObjectBytes:int64
### const RelocUnsigned:int64
### const RelocSubtractor:int64
### const RelocBranch26:int64
### const RelocPage21:int64
### const RelocPageOff12:int64
### const RelocGOTPage21:int64
### const RelocGOTPageOff12:int64
### const RelocPointerToGOT:int64
### const RelocTLVPPage21:int64
### const RelocTLVPPageOff12:int64
### const RelocAddend:int64
## Types

### Section
Section holds file bytes or a zero-fill extent. Alignment is a power-of-two
exponent. Flags retain native section type/attributes, including TLS/debug.
Size is required for zero-fill; other sections derive it from data.
### Symbol
Symbol uses a one-based section ordinal and a section-relative value for
SymbolSection. Absolute/common values retain all 64 bits. Indirect aliases
use target instead of value. Descriptor retains native n_desc flags.
### Object
Object describes a native relocatable Mach-O object. Section and symbol
input order is retained, except for the required local/defined/undefined
symbol-table grouping. The writer never modifies input records or byte lists.
### Relocation
Relocation retains an architecture-specific relocation field; use Reloc
constants for ARM64 and AMD64Reloc constants for amd64. Offset is section-relative;
length is log2(bytes). External targets index Object.symbols from zero before
symbol-table grouping; local targets are one-based section ordinals (or zero
for absolute). ADDEND instead uses target as a signed 24-bit byte addend.
Section contents already contain any in-place data addends.
