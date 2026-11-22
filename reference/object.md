# object

## Functions

### fn Decode(data:list:byte) Image, error
Decode validates legacy ENCL 1/2 or chunked ENCL 3 against the executable
framing, ABI, entry, reserved-field and data-pointer contracts. A HEAD marker
selects chunked decoding irrevocably, even when that encoding is malformed.
### fn DecodeMachOUnwindInfo(data:list:byte, offset:int64, size:int64) MachOUnwindInfo, error
DecodeMachOUnwindInfo reads a bounded __unwind_info section. It preserves
encodings rather than executing unwind operations or interpreting CFI.
### fn DecodeMachOUnwindInfoLimit(data:list:byte, offset:int64, size:int64, limit:int64) MachOUnwindInfo, error
DecodeMachOUnwindInfoLimit bounds decoded coverage records. All page/table
framing is checked before expanding ranges; malformed input has no result.
### fn ParseELFImage(data:list:byte) ELFImage, error
ParseELFImage reads a bounded ELF container without normalising native
fields or loading code. Malformed input returns no partial image.
### fn ParseELFImageLimit(data:list:byte, byteLimit:int64, recordLimit:int64) ELFImage, error
ParseELFImageLimit accepts separate encoded-byte and decoded-record bounds.
Extensions to fixed headers remain accessible in the original input bytes.
### fn DecodeMachORebases(data:list:byte, offset:int64, size:int64, segmentSizes:list:uint64) list:MachORebase, error
DecodeMachORebases decodes classic ARM64 rebase opcodes at checked file
offsets, using segment sizes in load-command order. Values are not patched.
### fn DecodeMachORebasesLimit(data:list:byte, offset:int64, size:int64, segmentSizes:list:uint64, limit:int64) list:MachORebase, error
DecodeMachORebasesLimit bounds the number of expanded fixup records.
### fn Link(objects:list:Object, entry:string, minimumABI:int64) list:byte, error
Link resolves POOKA objects into legacy ENCL v1/v2. MinimumABI is 1–3;
data raises it to at least 2. Code/data placement and page/fixup limits
remain unchanged. Use LinkChunked for the SDK's revision 3 image contract.
### fn DecodeReader(source:io.Reader) Object, error
DecodeReader reads an object to EOF before validating its layout. Callers
can pass a reader with their own input limit; MaxBytes is a buffer bound.
### fn Encode(o:Object) list:byte, error
Encode chooses the smallest layout that represents every ID and size,
including nested wrappers, tables and the complete outer payload.
### fn Decode(data:list:byte) Object, error
Decode dispatches from the fixed POOK/version/layout prefix into the
appropriate chunk layout. No wire-layout choice enters the returned model.
### fn Size(section:Section) uint64
Size returns the section memory size, deriving initialised sizes from data.
### fn LinkChunked(objects:list:Object, entry:string, minimumABI:int64, buildIdentity:string) list:byte, error
LinkChunked resolves POOKA objects into Ennui's chunked ENCL revision 3.
The SDK's abi/definitions.json and loader sources own this format: one
page-aligned image base, u32 chunk/segment sizes and no legacy page/fixup cap.
MinimumABI is 1–4; buildIdentity is the nonempty, opaque BUID payload.
### fn Apply(data:list:byte, offset:int64, operation:int64, target:uint64, place:uint64, addend:int64) error
Apply resolves one relocation without changing bytes on failure. Target is
the symbol address, place the field's final address, and addend is signed.
Operations validate instruction families, field alignment and exact ranges.
### fn ParseMachOImage(data:list:byte) MachOImage, error
ParseMachOImage validates and indexes the image container, native symbol
records, exports, classic dyld fixups and compact unwind. Other payloads
retain file extents.
Unsupported load commands are retained explicitly, never silently dropped.
### fn ParseMachOImageLimit(data:list:byte, limit:int64) MachOImage, error
ParseMachOImageLimit accepts an explicit bound, including for signed images
whose signature grows past the linker's unsigned output limit.
### fn DecodeInfo(sections:Sections) Info, error
DecodeInfo reads DWARF 2–5 information units, abbreviations and typed
attributes, resolving strings, indexed addresses and DIE references.
It does not open supplementary files or execute location expressions.
### fn DecodeInfoLimit(sections:Sections, recordLimit:int64) Info, error
DecodeInfoLimit bounds units, abbreviation specifications, DIEs, attributes
and indexed-table contributions together. Errors return no partial model.
### fn Decode(sections:Sections) Info, error
Decode reads information units and supported DWARF tables, resolving their
references. DecodeInfo remains available for information-only use.
### fn DecodeLimit(sections:Sections, recordLimit:int64) Info, error
DecodeLimit applies one combined budget to information and table records,
including line instructions. Errors expose no partial model.
### fn SourceFile(table:LineTable, index:uint64, compilationDirectory:string) string, error
SourceFile resolves a file index without accessing the filesystem. Encoded
dot components are preserved. Legacy file index zero denotes no source.
### fn ELFDefinitionVersions(data:list:byte, image:ELFImage, table:ELFImageSymbolTable) map:int64:string, map:int64:bool, error
ELFDefinitionVersions returns GNU version names for defined dynamic symbols.
The separate hidden map distinguishes explicit-only names from default
versions that also satisfy an unversioned reference.
### fn DecodeMachODWARF(data:list:byte, image:MachOImage) dwarf.Info, error
DecodeMachODWARF decodes stored source/type DIE payloads without opening
referenced objects or supplementary files. STABS maps are a separate view.
### fn DecodeMachODWARFLimit(data:list:byte, image:MachOImage, recordLimit:int64) dwarf.Info, error
### fn DecodeMachOExports(data:list:byte, offset:int64, size:int64, dylibCount:int64) list:MachOExport, error
DecodeMachOExports reads one checked export-trie range. Values and resolver
fields retain all 64 bits; re-export ordinals are checked against dylibCount.
A malformed trie returns no partial exports. This does not resolve providers
or require virtual values to refer to bytes in this file.
### fn DecodeMachOBindings(data:list:byte, offset:int64, size:int64, segmentSizes:list:uint64, dylibCount:int64, stream:string) MachOBindings, error
DecodeMachOBindings reads bind, weak-bind or lazy-bind opcode streams.
Segment sizes follow load-command order. Weak streams use ordinal -3 and
may contain strong-definition markers without pointer sites. Lazy DONE
records delimit entries without resetting state, as in Apple's dyld.
### fn DecodeMachOBindingsLimit(data:list:byte, offset:int64, size:int64, segmentSizes:list:uint64, dylibCount:int64, stream:string, limit:int64) MachOBindings, error
DecodeMachOBindingsLimit bounds expanded bindings plus strong markers.
Threaded opcodes require a separate chain decoder and fail explicitly.
### fn FindSection(o:Object, segment:string, name:string) Section, bool
FindSection returns the first section with the given name (and, when segment
is non-empty, the matching Mach-O segment). Fat containers are searched
slice by slice in stored order.
### fn Parse(data:list:byte) Object, error
Parse inspects an encoded object or image with the default input limit.
### fn ParseLimit(data:list:byte, limit:int64) Object, error
ParseLimit bounds encoded input. Malformed input returns no partial object.
### fn ParseReader(source:io.Reader) Object, error
ParseReader reads bounded input to EOF, then inspects it.
### fn ParseReaderLimit(source:io.Reader, limit:int64) Object, error
ParseReaderLimit rejects streams larger than limit bytes.
### fn DecodeMachODebugMap(image:MachOImage) MachODebugMap, error
DecodeMachODebugMap interprets object-backed Darwin STABS maps. Raw symbol
records, including legacy STABS outside N_OSO groups, remain in the image.
It does not load object files, link DWARF or infer missing symbol addresses.
### fn DecodeMachODebugMapLimit(image:MachOImage, recordLimit:int64) MachODebugMap, error
DecodeMachODebugMapLimit bounds the combined object and symbol count.
Malformed pairs and ranges return no partial map.
### fn DecodeMachOCodeSignature(data:list:byte, offset:int64, size:int64) MachOCodeSignature, error
DecodeMachOCodeSignature decodes big-endian SuperBlob/CodeDirectory records
using Apple's cs_blobs.h layout. Unknown blobs retain their encoded payload.
Hashes, CMS signatures and requirement expressions are not authenticated.
### fn DecodeMachOCodeSignatureLimit(data:list:byte, offset:int64, size:int64, limit:int64) MachOCodeSignature, error
DecodeMachOCodeSignatureLimit bounds total blob/scatter records before
expansion. Malformed input and exhausted limits return no partial result.
### fn ReadELFInterpreter(source:ELFSeekReader) string, error
ReadELFInterpreter reads the encoded program interpreter of an ELF image.
An image with no PT_INTERP has an empty result.
### fn DecodeELFDWARF(data:list:byte, image:ELFImage) dwarf.Info, error
DecodeELFDWARF decodes supported ELF debug tables, including zlib-compressed
sections. Absolute debug relocations are applied to private copies for
relocatable objects. Values retain their section-relative or absolute-symbol
meaning; decoding does not invent a linked layout.
### fn DecodeELFDWARFLimit(data:list:byte, image:ELFImage, recordLimit:int64) dwarf.Info, error
DecodeELFDWARFLimit bounds debug relocations and decoded DWARF records together.
Decompressed sections share the decoder's combined byte bound. Errors expose
no partial model and decoding never modifies the original container bytes.
### fn ParseMachODylib(data:list:byte) MachODylib, error
ParseMachODylib reads dyld exports even when a symbol table is present.
Images without export-trie metadata are not supported.
## Constants

### const MaxELFImageRecords:int64
MaxELFImageRecords bounds expanded program, section and payload records.
### const MaxBytes:int64
MaxBytes is the largest byte buffer addressable by Meh's signed lengths.
Wire sizes in expanded/freeform objects retain their full u64 range.
### const Version:int64
Version selects the version-1 section keyword vocabulary.
### const Regular:int64
Regular uses 32-bit IFF identifiers and lengths.
### const Expanded:int64
Expanded uses eight-byte identifiers and 64-bit lengths.
### const Freeform:int64
Freeform uses byte-length-prefixed string identifiers and 64-bit lengths.
### const Arm64:int64
Arm64 identifies AArch64 independently of version and layout.
### const MaxIndex:int64
MaxIndex is the largest u32 relocation section or symbol index.
### const MaxDefinedSectionIndex:int64
MaxDefinedSectionIndex excludes the two reserved symbol section indices.
### const Readable:int64
Readable, Writable and Executable describe final section memory permissions.
### const Writable:int64
### const Executable:int64
### const Undefined:int64
Undefined and Absolute are special symbol section indices.
### const Absolute:int64
### const Local:int64
Local, Global and Weak describe symbol binding.
### const Global:int64
### const Weak:int64
### const Abs64:int64
Abs64 writes an absolute 64-bit address.
### const Branch26:int64
Branch26 resolves a B or BL signed instruction displacement.
### const Page21:int64
Page21 resolves an ADRP signed page displacement.
### const Add12:int64
Add12 resolves an unshifted ADD immediate page offset.
### const Ldst8:int64
Ldst8, Ldst16, Ldst32, Ldst64 and Ldst128 resolve scaled memory page offsets.
### const Ldst16:int64
### const Ldst32:int64
### const Ldst64:int64
### const Ldst128:int64
### const MaxRecords:int64
### const MaxBytes:int64
### const FormatELF:int64
Format constants identify the file container. Fat containers expose slices.
### const FormatMachO:int64
### const FormatFatMachO:int64
### const FormatCOFF:int64
### const FormatPE:int64
### const KindUnknown:int64
Kind constants normalise native section and symbol classifications.
### const KindText:int64
### const KindData:int64
### const KindBSS:int64
### const KindAbsolute:int64
### const KindCommon:int64
### const KindUndefined:int64
### const KindFile:int64
### const KindSection:int64
### const MaxObjectBytes:int64
MaxObjectBytes bounds encoded input and retained symbol-name bytes by default.
### const MaxMachODebugMapRecords:int64
### const MaxMachOSignatureRecords:int64
MaxMachOSignatureRecords bounds decoded blobs and scatter-vector entries.
## Types

### MachOExport
MachOExport retains the information encoded in a dyld export terminal.
### Fixup
Fixup describes a loader-written data pointer, with segment 0 for CODE and
segment 1 for DATA+BSS. Offsets are relative to their respective segments.
### Chunk
Chunk locates an ENCL revision-3 payload in the original file. Metadata
children follow their parent in file order; depth is zero at executable level.
### Image
Image indexes a validated legacy or chunked ENCL executable without copying
CODE or DATA. Build identity bytes remain opaque in the original file.
### MachOUnwindRange
MachOUnwindRange describes coverage in image-relative offsets. Encoding is
retained verbatim, including zero-encoding gaps and ARM64 DWARF FDE hints.
Personality is a one-based index; LSDA is an image-relative offset.
### MachOUnwindPage
MachOUnwindPage retains a first-level bucket and its second-level layout.
Offsets are relative to the beginning of __unwind_info, not the whole file.
### MachOUnwindInfo
MachOUnwindInfo indexes version-one regular/compressed compact-unwind pages.
Version zero and empty arrays represent an empty input section.
### MachORebase
MachORebase records a segment-relative site and its encoded dyld type.
### MachOBinding
MachOBinding retains an ordinary, weak or lazy dyld binding. Flags preserve
weak-import/non-weak-definition bits; negative ordinals are dyld specials.
### MachOBindings
MachOBindings also retains strong overrides encoded without pointer sites.
### ELFImageProgram
ELFImageProgram retains a native program header, including physical and
virtual addresses. File extents remain unsigned even for unused records.
### ELFImageSection
ELFImageSection includes section zero and preserves native indexes.
Null and NOBITS sections do not describe stored file contents.
### ELFImage
ELFImage retains native ELF32/ELF64 container fields in either byte order.
Counts and the name-table index expose both encoded and resolved values.
### ELFImageSymbol
ELFImageSymbol retains the mandatory null entry and native table indexes.
Info and other preserve every encoded binding/type/visibility bit.
### ELFImageSymbolTable
ELFImageSymbolTable identifies its source section and linked string/index
tables. Symbols retain file order; extendedIndexes includes unused zeros.
### Chunk
Chunk is an IFF-style leaf or wrapper. SECT and META contain children;
leaves contain data. The object layout selects identifier and length encoding.
### Section
Section describes code, initialised data or zero-fill storage. Alignment is
a memory requirement; it does not create alignment gaps in the object file.
### Symbol
Symbol values are section-relative; absolute values retain 64 bits.
### Relocation
Relocation names a section-relative field, symbol and signed addend.
### Object
Object separates sections, symbols and relocation operations from encoding.
Metadata is optional opaque chunks wrapped by object-level META.
### ELFImageRelocation
ELFImageRelocation retains a native REL/RELA record. REL records leave the
addend in target bytes; hasAddend distinguishes them from an explicit zero.
### ELFImageRelrEntry
ELFImageRelrEntry preserves one packed word and its expanded record span.
### ELFImageRelocationTable
ELFImageRelocationTable identifies the relocation, symbol and target
sections by native section index. Target zero is used by dynamic tables.
### MachOImageField
MachOImageField retains a named numeric load-command operand.
### MachOImageCommand
MachOImageCommand indexes a complete load command, including unknown kinds.
Unknown payload bytes remain available through offset/size in the input.
### MachOImageData
MachOImageData locates a named stream or fixed payload in the original input.
### MachOImageSection
MachOImageSection preserves virtual extents, zero-fill storage, relocations
and all three reserved section operands. File bytes are not copied.
### MachOImageSegment
MachOImageSegment retains load-command order, which defines dyld ordinals.
### MachOImageSymbol
MachOImageSymbol retains native nlist fields, including STABS and private
visibility. Indirect targets are decoded strings; values retain all 64 bits.
### MachOImage
MachOImage indexes a thin, little-endian ARM64 or x86_64 executable, dylib or dSYM. Sections
and symbols retain file order; section numbers are one-based across segments.
### AppleAtom
### AppleEntry
### AppleName
### AppleHash
### AppleTable
AppleTable preserves a version 1 Apple name/type/namespace/ObjC index.
### Sections
Sections holds uncompressed DWARF payloads in target byte order.
### Attribute
Attribute preserves its encoded form and a decoded, explicitly typed value.
Kinds are unsigned, signed, string, flag, address, reference, signature,
supplementary-reference, supplementary-string, block, section-offset,
location-index and range-index. Blocks retain expressions without executing them.
### Entry
Entry is a DIE; parent is a unit-local index, or -1 for the root.
### Unit
Unit retains its section-relative header and complete DIE hierarchy.
### Info
### NameEncoding
### NameAbbreviation
### NameIndexEntry
NameIndexEntry is a record in the entry pool. Parent references use indexes
in NameIndex.entries, avoiding cycles in the public ownership graph.
### IndexedName
### NameIndex
NameIndex is one DWARF 5 .debug_names contribution. All stored offsets except
IndexedName.entryOffset are section-relative. That offset is pool-relative.
### LineFormat
### LineContent
### LineFile
LineFile retains the encoded path and directory reference, including MD5
and unknown version 5 content descriptors. Paths are never opened.
### LineRow
### LineOpcode
LineOpcode retains unknown opcodes with their complete original encoding.
### LineTable
### AddressRange
### AddressRangeSet
AddressRangeSet is one .debug_aranges contribution. Its unit offset identifies
a unit header, not its root DIE. Padding retains the original byte spelling.
### ListEntry
ListEntry preserves encoded operands and expression bytes. Legacy entry
kinds are 0=end, 1=base selection, 2=bounded range; version 5 uses DW_RLE/LLE.
### ListTable
ListTable indexes a legacy section or a version 5 contribution. Offsets are
section-relative. Version zero denotes the headerless legacy representation.
### ListRange
### ListView
ListView applies one unit's base-address context to a referenced list.
### Symbol
Symbol preserves the encoded name, without platform prefix normalisation.
Size is zero when the input format does not supply a size. Values retain
all 64 bits; PE exports use RVAs and COFF objects use section offsets.
Dyld trie values retain their encoded image-relative offsets. PE ordinal
imports and unnamed exports use "#<ordinal>" because the image supplies no encoded name.
External means linker-visible binding, not a dynamic-library export.
### Section
Section describes one named container region. name is the section name and
segment the Mach-O segment (empty for other formats). offset and size locate
the bytes within the parsed input. kind uses the Kind constants; BSS and
other zero-fill sections carry no file bytes.
### Object
Object holds symbols in table order, including duplicate names. A fat
container has no combined symbols: each slice is a separate Object.
### MachODebugSymbol
MachODebugSymbol joins a function's N_FUN pair or a data STABS record.
Record indices refer to MachOImage.symbols. A missing native definition
leaves an N_GSYM address explicitly unresolved; size is zero for data.
### MachODebugObject
MachODebugObject identifies an N_OSO group without opening its object path.
Source preserves the preceding N_SO directory/file spelling where present.
### MachODebugMap
### MachOSignatureBlob
MachOSignatureBlob retains a signature blob's native slot, parent index and
file extent. Fields contain decoded CodeDirectory operands. Other payloads
remain available through payloadOffset/payloadSize in the original input.
### MachOCodeSignature
MachOCodeSignature indexes an embedded signature without authenticating it.
Used is the SuperBlob length; size includes any reserved trailing storage.
### ELFSeekReader
ELFSeekReader permits reading selected file ranges without retaining the image.
### ELFImageDynamicEntry
ELFImageDynamicEntry retains the signed tag, its original bits and the
unsigned operand. String operands are resolved only for known string tags.
### ELFImageDynamicTable
ELFImageDynamicTable identifies both section and program views of the same
bytes. Entries stop after DT_NULL; padding retains the uninterpreted tail.
### MachODylibDependency
MachODylibDependency preserves the load command and its ordinal position.
### MachODylib
MachODylib describes the install name, dependencies and dyld exports of a
thin ARM64 or x86_64 dynamic library. Versions use the packed Mach-O representation.
### ELFImageRelocationView
ELFImageRelocationView maps a dynamic relocation role to a decoded table
span. Exact aliases and contained ranges reuse records, including PLT views.
