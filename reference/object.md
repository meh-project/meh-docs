# object

## Functions

### fn DecodeCOFF(data:list:byte) COFFObject, error
DecodeCOFF reads an AMD64 COFF or BigObj with its original symbol slots.
### fn EncodeCOFFSymbolTable(symbols:list:COFFSymbol, sectionCount:int64) list:byte, error
EncodeCOFFSymbolTable writes standard COFF symbol records and their string table.
### fn EncodeCOFF(input:COFFObject) list:byte, error
EncodeCOFF writes a deterministic AMD64 relocatable object.
### fn COFFRelocationWidth(kind:int64) int64
### fn NewEmitter(version:int64, addressSize:int64, bigEndian:bool) Emitter, error
NewEmitter creates a DWARF v4 or v5 section emitter with the given target
address size (4 or 8) and byte order.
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
### fn RebaseInfoOffsets(sections:Sections, bases:map:string:uint64) error
RebaseInfoOffsets updates cross-section offsets in an owned DWARF 2–5
contribution before its payloads are concatenated with other objects.
### fn ELFDWARFContents(data:list:byte, image:ELFImage, section:ELFImageSection, limit:int64) list:byte, error
ELFDWARFContents returns the bytes of a DWARF section, expanding zlib compression within limit.
### fn DecodeELFDWARF(data:list:byte, image:ELFImage) dwarf.Info, error
DecodeELFDWARF decodes supported ELF debug tables, including zlib-compressed
sections. Absolute debug relocations are applied to private copies for
relocatable objects. Values retain their section-relative or absolute-symbol
meaning; decoding does not invent a linked layout.
### fn DecodeELFDWARFLimit(data:list:byte, image:ELFImage, recordLimit:int64) dwarf.Info, error
DecodeELFDWARFLimit bounds debug relocations and decoded DWARF records together.
Decompressed sections share the decoder's combined byte bound. Errors expose
no partial model and decoding never modifies the original container bytes.
### fn ParseELFImage(data:list:byte) ELFImage, error
ParseELFImage reads a bounded ELF container without normalising native
fields or loading code. Malformed input returns no partial image.
### fn ParseELFImageLimit(data:list:byte, byteLimit:int64, recordLimit:int64) ELFImage, error
ParseELFImageLimit accepts separate encoded-byte and decoded-record bounds.
Extensions to fixed headers remain accessible in the original input bytes.
### fn InspectELFExecutable(data:list:byte) ELFExecutableInfo, error
InspectELFExecutable validates a little-endian 64-bit ELF executable or PIE
in memory and returns its architecture ("amd64" or "arm64") and linkage info.
### fn InspectELFExecutableFile(path:string) ELFExecutableInfo, error
InspectELFExecutableFile reads path from disk and inspects its ELF64 header.
### fn ReadELFInterpreter(source:ELFSeekReader) string, error
ReadELFInterpreter reads the encoded program interpreter of an ELF image.
An image with no PT_INTERP has an empty result.
### fn ELFRawImage(data:list:byte, limit:int64) list:byte, error
ELFRawImage copies stored, allocated sections to their physical load
addresses, filling gaps with zeroes and omitting trailing zero-fill.
### fn ELFDefinitionVersions(data:list:byte, image:ELFImage, table:ELFImageSymbolTable) map:int64:string, map:int64:bool, error
ELFDefinitionVersions returns GNU version names for defined dynamic symbols.
The separate hidden map distinguishes explicit-only names from default
versions that also satisfy an unversioned reference.
### fn DiscoverHostedELFEnv(machine:int64, osABI:int64, sysroot:string, isStatic:bool, isPIE:bool) LinuxEnv
DiscoverHostedELFEnv locates the interpreter, library search directories,
and CRT objects for a Linux (osABI 0) or FreeBSD (osABI 9) sysroot.
### fn DiscoverLinuxEnv(machine:int64, sysroot:string, isStatic:bool, isPIE:bool) LinuxEnv
DiscoverLinuxEnv locates the Linux dynamic linker, search directories, and
CRT objects for the given machine and sysroot (empty defaults to "/").
### fn ResolveLinuxLibrary(name:string, searchDirs:list:string, env:LinuxEnv, isStatic:bool) string, error
ResolveLinuxLibrary resolves a -l<name> library (or -l:<filename>) against
user searchDirs followed by env.searchDirs. Shared objects are preferred
over static archives unless isStatic is true.
### fn LoadLinuxInput(path:string, searchDirs:list:string, env:LinuxEnv, isStatic:bool, asNeeded:bool, wholeArchive:bool) LinuxLinkInput, error
LoadLinuxInput loads an ELF object, archive, shared object, or GNU ld
library script from disk into a LinuxLinkInput tree.
### fn EncodeLinuxExecutable(input:Object, machine:int64, entry:string) list:byte, error
EncodeLinuxExecutable places a closed, runtime-free ELF object at a fixed
address. It resolves references within that object and never modifies it.
The entry symbol must identify a file-backed executable byte.
### fn LinkLinuxHosted(request:LinuxLinkRequest) LinuxLinkResult, error
LinkLinuxHosted links ordered native inputs into an ELF64 executable or shared image.
### fn ParseLibraryScript(path:string, text:string, expectedFormat:string) list:LibraryScriptOperand, error
ParseLibraryScript parses a GNU ld ASCII library script (OUTPUT_FORMAT,
GROUP, INPUT, AS_NEEDED). When expectedFormat is non-empty, OUTPUT_FORMAT
must match it.
### fn LinkLinuxExecutable(inputs:list:Object, machine:int64, entry:string) list:byte, error
LinkLinuxExecutable resolves ordered relocatable inputs for a closed Linux
executable. The input objects and all of their records remain unchanged.
### fn LinkRelocatable(machine:int64, inputs:list:LinuxLinkInput) list:byte, error
LinkRelocatable performs a partial link (-r), combining relocatable ELF64
objects and archives into a single relocatable (ET_REL) object.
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
### fn PutLE(data:list:byte, at:int64, width:int64, value:uint64)
PutLE stores the low bytes of value in a validated output range.
### fn CheckedAdd(backend:string, a:int64, b:int64) int64, error
CheckedAdd keeps signed symbol and addend arithmetic within range.
### fn MachOSymbols(declared:list:macho.Symbol, labels:map:string:Label, backend:string) list:macho.Symbol, error
MachOSymbols copies declarations and resolves their section labels.
### fn MachOReference(backend:string, labels:map:string:Label, symbols:map:string:int64, name:string, addend:int64) int64, int64, error
MachOReference resolves an external relocation's symbol index and addend.
### fn MachORelocation(offset:int64, kind:int64, width:int64, pc:bool, external:bool, target:int64) macho.Relocation
MachORelocation builds a native 4- or 8-byte relocation record.
### fn Decode(data:list:byte) Image, error
Decode validates legacy ENCL 1/2 or chunked ENCL 3 against the executable
framing, ABI, entry, reserved-field and data-pointer contracts. A HEAD marker
selects chunked decoding irrevocably, even when that encoding is malformed.
### fn ReconstructCode(data:list:byte, limit:int64) list:byte, error
ReconstructCode returns a loader-ready ENCL with CODE in place of a
compressed COCO transport chunk. Pass the maximum reconstructed file size.
### fn CompressCode(data:list:byte, limit:int64) list:byte, error
CompressCode explicitly creates a COCO transfer representation of ENCL 3.
A loader that only supports CODE must receive ReconstructCode's result.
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
### fn DecodeMachODebugMap(image:MachOImage) MachODebugMap, error
DecodeMachODebugMap interprets object-backed Darwin STABS maps. Raw symbol
records, including legacy STABS outside N_OSO groups, remain in the image.
It does not load object files, link DWARF or infer missing symbol addresses.
### fn DecodeMachODebugMapLimit(image:MachOImage, recordLimit:int64) MachODebugMap, error
DecodeMachODebugMapLimit bounds the combined object and symbol count.
Malformed pairs and ranges return no partial map.
### fn DecodeMachODWARF(data:list:byte, image:MachOImage) dwarf.Info, error
DecodeMachODWARF decodes stored source/type DIE payloads without opening
referenced objects or supplementary files. STABS maps are a separate view.
### fn DecodeMachODWARFLimit(data:list:byte, image:MachOImage, recordLimit:int64) dwarf.Info, error
### fn DecodeMachOBindings(data:list:byte, offset:int64, size:int64, segmentSizes:list:uint64, dylibCount:int64, stream:string) MachOBindings, error
DecodeMachOBindings reads bind, weak-bind or lazy-bind opcode streams.
Segment sizes follow load-command order. Weak streams use ordinal -3 and
may contain strong-definition markers without pointer sites. Lazy DONE
records delimit entries without resetting state, as in Apple's dyld.
### fn DecodeMachOBindingsLimit(data:list:byte, offset:int64, size:int64, segmentSizes:list:uint64, dylibCount:int64, stream:string, limit:int64) MachOBindings, error
DecodeMachOBindingsLimit bounds expanded bindings plus strong markers.
Threaded opcodes require a separate chain decoder and fail explicitly.
### fn DecodeMachORebases(data:list:byte, offset:int64, size:int64, segmentSizes:list:uint64) list:MachORebase, error
DecodeMachORebases decodes classic ARM64 rebase opcodes at checked file
offsets, using segment sizes in load-command order. Values are not patched.
### fn DecodeMachORebasesLimit(data:list:byte, offset:int64, size:int64, segmentSizes:list:uint64, limit:int64) list:MachORebase, error
DecodeMachORebasesLimit bounds the number of expanded fixup records.
### fn ParseMachODylib(data:list:byte) MachODylib, error
ParseMachODylib reads dyld exports even when a symbol table is present.
Images without export-trie metadata are not supported.
### fn ParseMachOImage(data:list:byte) MachOImage, error
ParseMachOImage validates and indexes the image container, native symbol
records, exports, classic dyld fixups and compact unwind. Other payloads
retain file extents.
Unsupported load commands are retained explicitly, never silently dropped.
### fn ParseMachOImageLimit(data:list:byte, limit:int64) MachOImage, error
ParseMachOImageLimit accepts an explicit bound, including for signed images
whose signature grows past the linker's unsigned output limit.
### fn DecodeMachOExports(data:list:byte, offset:int64, size:int64, dylibCount:int64) list:MachOExport, error
DecodeMachOExports reads one checked export-trie range. Values and resolver
fields retain all 64 bits; re-export ordinals are checked against dylibCount.
A malformed trie returns no partial exports. This does not resolve providers
or require virtual values to refer to bytes in this file.
### fn DecodeMachOCodeSignature(data:list:byte, offset:int64, size:int64) MachOCodeSignature, error
DecodeMachOCodeSignature decodes big-endian SuperBlob/CodeDirectory records
using Apple's cs_blobs.h layout. Unknown blobs retain their encoded payload.
Hashes, CMS signatures and requirement expressions are not authenticated.
### fn DecodeMachOCodeSignatureLimit(data:list:byte, offset:int64, size:int64, limit:int64) MachOCodeSignature, error
DecodeMachOCodeSignatureLimit bounds total blob/scatter records before
expansion. Malformed input and exhausted limits return no partial result.
### fn OpenUniversalMachO(data:list:byte) UniversalMachOTable, error
OpenUniversalMachO reads a table for linking, permitting archive-sized
slices and requiring zero reserved fields. It returns nil for a thin input.
### fn DecodeMachOUnwindInfo(data:list:byte, offset:int64, size:int64) MachOUnwindInfo, error
DecodeMachOUnwindInfo reads a bounded __unwind_info section. It preserves
encodings rather than executing unwind operations or interpreting CFI.
### fn DecodeMachOUnwindInfoLimit(data:list:byte, offset:int64, size:int64, limit:int64) MachOUnwindInfo, error
DecodeMachOUnwindInfoLimit bounds decoded coverage records. All page/table
framing is checked before expanding ranges; malformed input has no result.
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
### fn InspectPE(data:list:byte) Object, error
InspectPE also decodes the AMD64 exception table, debug directory and image
base relocation records. Symbol-only readers can use Parse independently.
### fn LinkChunked(objects:list:Object, entry:string, minimumABI:int64, buildIdentity:string) list:byte, error
LinkChunked resolves POOKA objects into Ennui's chunked ENCL revision 3.
The SDK's abi/definitions.json and loader sources own this format: one
page-aligned image base, u32 chunk/segment sizes and no legacy page/fixup cap.
MinimumABI is 1–4; buildIdentity is the nonempty, opaque BUID payload.
### fn DecodeReader(source:io.Reader) Object, error
DecodeReader validates the header before buffering the declared payload
and checks for trailing data. Callers can impose a smaller input limit.
### fn Encode(o:Object) list:byte, error
Encode chooses the smallest layout that represents every ID and size,
including nested wrappers, tables and the complete outer payload.
### fn Decode(data:list:byte) Object, error
Decode dispatches from the fixed POOK/version/layout prefix into the
appropriate chunk layout. No wire-layout choice enters the returned model.
### fn SetKernelScript(o:Object, data:list:byte) error
SetKernelScript embeds the kernel's linker script as a SCRP leaf.
### fn AddELFLayout(section:Section, flags:uint64, size:uint64, alignment:uint64, entrySize:uint64)
AddELFLayout records the original ELF section attributes before POOKA
classifies read-only data and rounds it up to the CODE alignment.
### fn SetELFSymbolLayout(o:Object) error
SetELFSymbolLayout records original ELF symbol attributes in POOKA order.
### fn LinkKernel(objects:list:Object, entry:string) list:byte, error
LinkKernel links ARM64 POOKA inputs with their single embedded SCRP script.
### fn Link(objects:list:Object, entry:string, minimumABI:int64) list:byte, error
Link resolves POOKA objects into legacy ENCL v1/v2. MinimumABI is 1–3;
data raises it to at least 2. Code/data placement and page/fixup limits
remain unchanged. Use LinkChunked for the SDK's revision 3 image contract.
### fn Size(section:Section) uint64
Size returns the section memory size, deriving initialised sizes from data.
### fn Apply(data:list:byte, offset:int64, operation:int64, target:uint64, place:uint64, addend:int64) error
Apply resolves one relocation without changing bytes on failure. Target is
the symbol address, place the field's final address, and addend is signed.
Operations validate instruction families, field alignment and exact ranges.
### fn ParseDirective(name:string) Directive, bool, error
ParseDirective decodes supported $ld$ metadata without applying it. It
returns false for ordinary symbols and an error for malformed or unsupported
directives, so callers cannot mistake one for a normal export.
### fn MatchesMacOS(directive:Directive, deployment:int64) bool
MatchesMacOS compares the directive's condition with a packed macOS
deployment version. Previous directives use an inclusive start and an
exclusive end; the other supported conditions match exactly. This does not
determine whether the action is supported or change a library or symbol.
### fn Parse(text:string) list:Document, error
Parse reads the structured subset of TAPI v4 text stubs used by Apple SDKs.
It retains unknown fields for later policy decisions and rejects unsupported
YAML syntax instead of silently interpreting it. No target filtering occurs.
### fn BuildProvider(selected:TargetDocument, deployment:int64) Provider, error
BuildProvider applies supported deployment directives to a selected stub.
It retains re-export markers and previous-library redirects for the linker's
provider lookup, but does not traverse libraries or enforce client policy.
### fn BuildProviderDependencies(selected:TargetDocument, deployment:int64) Provider, error
BuildProviderDependencies validates a provider and retains only metadata
needed to traverse its re-exported and previous libraries.
### fn SelectMacOSARM64(source:Document) TargetDocument, bool, error
SelectMacOSARM64 selects one architecture from a TAPI v4 document and
filters each target-scoped group. The exact ARM64 target takes precedence;
Apple ld accepts ARM64e and then ARM64e.x1 when an exact target is absent.
A false result means the document does not contain a compatible target.
No symbol, version or linker-directive policy is applied here.
### fn SelectMacOSAMD64(source:Document) TargetDocument, bool, error
SelectMacOSAMD64 filters TAPI groups for the general macOS x86_64 target.
## Methods

### SetWide(Emitter, wide:bool)
SetWide selects 64-bit DWARF (offsetSize = 8) when true, or 32-bit DWARF
(offsetSize = 4) when false.
### AddString(Emitter, text:string) uint64
### AddLineString(Emitter, text:string) uint64
### BeginUnit(Emitter, unitType:int64) UnitBuilder, error
BeginUnit starts a new compilation (or other) unit in .debug_info and
returns a UnitBuilder for emitting its DIE tree.
### AddLineTable(Emitter, lt:LineTableBuilder) uint64, error
AddLineTable encodes a DWARF v4 or v5 line-number program into
.debug_line and returns its section-relative offset for DW_AT_stmt_list.
### AddAddressRangeSet(Emitter, unitOffset:uint64, ranges:list:AddressRange) error
AddAddressRangeSet encodes one .debug_aranges contribution for unitOffset.
### Build(Emitter) Sections, error
Build returns the assembled Sections payload ready for object emission
or round-trip decoding via DecodeInfo.
### Offset(UnitBuilder) uint64
### BeginDIE(UnitBuilder, tag:uint64, hasChildren:bool)
### AttrAddr(UnitBuilder, name:uint64, addr:uint64)
### AttrData1(UnitBuilder, name:uint64, value:uint64)
### AttrData2(UnitBuilder, name:uint64, value:uint64)
### AttrData4(UnitBuilder, name:uint64, value:uint64)
### AttrData8(UnitBuilder, name:uint64, value:uint64)
### AttrUData(UnitBuilder, name:uint64, value:uint64)
### AttrSData(UnitBuilder, name:uint64, value:int64)
### AttrString(UnitBuilder, name:uint64, text:string)
### AttrStrp(UnitBuilder, name:uint64, text:string)
### AttrLineStrp(UnitBuilder, name:uint64, text:string)
### AttrSecOffset(UnitBuilder, name:uint64, offset:uint64)
### AttrFlag(UnitBuilder, name:uint64, value:bool)
### AttrFlagPresent(UnitBuilder, name:uint64)
### AttrRef4(UnitBuilder, name:uint64, unitRelativeOffset:uint64)
### AttrRefUData(UnitBuilder, name:uint64, unitRelativeOffset:uint64)
### AttrExprloc(UnitBuilder, name:uint64, expr:list:byte)
### AttrBlock(UnitBuilder, name:uint64, data:list:byte)
### AttrImplicitConst(UnitBuilder, name:uint64, value:int64)
### EndDIE(UnitBuilder) uint64
EndDIE flushes the open DIE into the unit body and returns its
unit-relative byte offset (suitable for DW_FORM_ref4 / DW_FORM_ref_udata).
### EndChildren(UnitBuilder)
### Finish(UnitBuilder) error
Finish writes the unit's abbreviation table to .debug_abbrev and the
complete unit header + DIE tree to .debug_info.
### AddDirectory(LineTableBuilder, path:string) uint64
AddDirectory appends a directory path and returns its 0-based index
(v5) or 1-based index (v4 callers should use the returned index with
AddFile; v4 emitter maps 0-based index i to DWARF v4 directory i+1
when a compilation directory is not omitted).
### AddFile(LineTableBuilder, path:string, directoryIndex:uint64, timestamp:uint64, size:uint64) uint64
AddFile appends a source file entry and returns its 0-based index.
### AddFileMD5(LineTableBuilder, path:string, directoryIndex:uint64, md5:list:byte) uint64
AddFileMD5 appends a source file entry with a 16-byte MD5 digest (v5).
### AddRow(LineTableBuilder, row:LineRow)
### Error(SymbolReferences) error
Error returns an error encountered while indexing the supplied symbols.
### Lookup(SymbolReferences, name:string) int64, bool
Lookup returns the original index of a named symbol.
### Section(SymbolReferences, section:int64, offset:int64, addend:int64, bias:int64) int64, int64, error
Section resolves an offset within a section to a local section symbol and
explicit signed addend. Sections must exist before resolving references.
### Next(UniversalMachOTable) UniversalMachOSlice, error
Next returns the next slice, or nil with no error at the end of the table.
## Constants

### const COFFAMD64:int64
### const COFFCode:int64
### const COFFInitialised:int64
### const COFFUninitialised:int64
### const COFFLinkRemove:int64
### const COFFLinkCOMDAT:int64
### const COFFExecute:int64
### const COFFRead:int64
### const COFFWrite:int64
### const COFFExternal:int64
### const COFFStatic:int64
### const COFFWeakExternal:int64
### const COFFAddr64:int64
### const COFFAddr32:int64
### const COFFAddr32NB:int64
### const COFFRel32:int64
### const COFFSectionIndex:int64
### const COFFSecRel:int64
### const COFFMaxBytes:int64
### const TagArrayType:uint64
Standard DWARF v4/v5 tags (DW_TAG_*).
### const TagClassType:uint64
### const TagEntryPoint:uint64
### const TagEnumerationType:uint64
### const TagFormalParameter:uint64
### const TagLabel:uint64
### const TagLexicalBlock:uint64
### const TagMember:uint64
### const TagPointerType:uint64
### const TagReferenceType:uint64
### const TagCompileUnit:uint64
### const TagStringType:uint64
### const TagStructureType:uint64
### const TagSubroutineType:uint64
### const TagTypedef:uint64
### const TagUnionType:uint64
### const TagUnspecifiedParameters:uint64
### const TagInlinedSubroutine:uint64
### const TagModule:uint64
### const TagSubrangeType:uint64
### const TagBaseType:uint64
### const TagConstType:uint64
### const TagEnumerator:uint64
### const TagSubprogram:uint64
### const TagVariable:uint64
### const TagNamespace:uint64
### const TagPartialUnit:uint64
### const TagTypeUnit:uint64
### const AttrLocation:uint64
Standard DWARF v4/v5 attributes (DW_AT_*).
### const AttrName:uint64
### const AttrByteSize:uint64
### const AttrStmtList:uint64
### const AttrLowPC:uint64
### const AttrHighPC:uint64
### const AttrLanguage:uint64
### const AttrCompDir:uint64
### const AttrConstValue:uint64
### const AttrProducer:uint64
### const AttrPrototyped:uint64
### const AttrUpperBound:uint64
### const AttrCount:uint64
### const AttrDataMemberLocation:uint64
### const AttrDeclColumn:uint64
### const AttrDeclFile:uint64
### const AttrDeclLine:uint64
### const AttrDeclaration:uint64
### const AttrEncoding:uint64
### const AttrExternal:uint64
### const AttrFrameBase:uint64
### const AttrType:uint64
### const AttrRanges:uint64
### const AttrLinkageName:uint64
### const AttrAddrBase:uint64
### const AttrRnglistsBase:uint64
### const AttrStrOffsetsBase:uint64
### const AttrLoclistsBase:uint64
### const FormAddr:uint64
Standard DWARF v4/v5 attribute forms (DW_FORM_*).
### const FormBlock2:uint64
### const FormBlock4:uint64
### const FormData2:uint64
### const FormData4:uint64
### const FormData8:uint64
### const FormString:uint64
### const FormBlock:uint64
### const FormBlock1:uint64
### const FormData1:uint64
### const FormFlag:uint64
### const FormSData:uint64
### const FormStrp:uint64
### const FormUData:uint64
### const FormRefAddr:uint64
### const FormRef1:uint64
### const FormRef2:uint64
### const FormRef4:uint64
### const FormRef8:uint64
### const FormRefUData:uint64
### const FormIndirect:uint64
### const FormSecOffset:uint64
### const FormExprloc:uint64
### const FormFlagPresent:uint64
### const FormData16:uint64
### const FormLineStrp:uint64
### const FormRefSig8:uint64
### const FormImplicitConst:uint64
### const UnitCompile:int64
DWARF v5 unit header types (DW_UT_*).
### const UnitType:int64
### const UnitPartial:int64
### const UnitSkeleton:int64
### const UnitSplitCompile:int64
### const UnitSplitType:int64
### const LNCTPath:uint64
DWARF v5 line-header content types (DW_LNCT_*).
### const LNCTDirectoryIndex:uint64
### const LNCTTimestamp:uint64
### const LNCTSize:uint64
### const LNCTMD5:uint64
### const LNSCopy:int64
Standard DWARF line-number opcodes (DW_LNS_* and DW_LNE_*).
### const LNSAdvancePC:int64
### const LNSAdvanceLine:int64
### const LNSSetFile:int64
### const LNSSetColumn:int64
### const LNSNegateStmt:int64
### const LNSSetBasicBlock:int64
### const LNSConstAddPC:int64
### const LNSFixedAdvancePC:int64
### const LNSSetPrologueEnd:int64
### const LNSSetEpilogueBegin:int64
### const LNSSetISA:int64
### const LNEEndSequence:int64
### const LNESetAddress:int64
### const LNEDefineFile:int64
### const LNESetDiscriminator:int64
### const MaxRecords:int64
### const MaxBytes:int64
### const MaxELFImageRecords:int64
MaxELFImageRecords bounds expanded program, section and payload records.
### const SectionGroup:int64
### const GroupMember:uint64
### const MachineAMD64:int64
### const MachineARM64:int64
### const Progbits:int64
### const Note:int64
### const Nobits:int64
### const InitArray:int64
### const FiniArray:int64
### const PreinitArray:int64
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
### const MaxMachODebugMapRecords:int64
### const MaxMachOSignatureRecords:int64
MaxMachOSignatureRecords bounds decoded blobs and scatter-vector entries.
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
### const MaxBytes:int64
MaxBytes is the largest byte buffer addressable by Meh's signed lengths.
Wire sizes in expanded/freeform objects retain their full u64 range.
### const MaxScriptBytes:int64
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
### const CondBranch19:int64
CondBranch19 resolves a B.cond, CBZ or CBNZ signed displacement.
### const Adr21:int64
Adr21 resolves an ADR signed byte displacement.
### const MaxStubBytes:int64
## Types

### COFFRelocation
COFFRelocation indexes COFFObject.symbols, including any auxiliary slots.
### COFFSection
### COFFSymbol
### COFFObject
### AppleAtom
### AppleEntry
### AppleName
### AppleHash
### AppleTable
AppleTable preserves a version 1 Apple name/type/namespace/ObjC index.
### AddressRange
### AddressRangeSet
AddressRangeSet is one .debug_aranges contribution. Its unit offset identifies
a unit header, not its root DIE. Padding retains the original byte spelling.
### Emitter
Emitter builds uncompressed DWARF v4 or v5 sections (.debug_info,
.debug_abbrev, .debug_str, .debug_line_str, .debug_line, .debug_aranges)
in target byte order.
### UnitBuilder
UnitBuilder builds one DWARF v4 or v5 compilation unit, automatically
deduplicating its abbreviation table entries.
### LineTableBuilder
LineTableBuilder constructs one DWARF v4 or v5 .debug_line program.
### LineFormat
### LineContent
### LineFile
LineFile retains the encoded path and directory reference, including MD5
and unknown version 5 content descriptors. Paths are never opened.
### LineRow
### LineOpcode
LineOpcode retains unknown opcodes with their complete original encoding.
### LineTable
### ListEntry
ListEntry preserves encoded operands and expression bytes. Legacy entry
kinds are 0=end, 1=base selection, 2=bounded range; version 5 uses DW_RLE/LLE.
### ListTable
ListTable indexes a legacy section or a version 5 contribution. Offsets are
section-relative. Version zero denotes the headerless legacy representation.
### ListRange
### ListView
ListView applies one unit's base-address context to a referenced list.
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
### StringTable
StringTable deduplicates NUL-terminated strings for .debug_str and .debug_line_str.
### ELFImageProgram
ELFImageProgram retains a native program header, including physical and
virtual addresses. File extents remain unsigned even for unused records.
### ELFImageSection
ELFImageSection includes section zero and preserves native indexes.
Null and NOBITS sections do not describe stored file contents.
### ELFImage
ELFImage retains native ELF32/ELF64 container fields in either byte order.
Counts and the name-table index expose both encoded and resolved values.
### ELFImageDynamicEntry
ELFImageDynamicEntry retains the signed tag, its original bits and the
unsigned operand. String operands are resolved only for known string tags.
### ELFImageDynamicTable
ELFImageDynamicTable identifies both section and program views of the same
bytes. Entries stop after DT_NULL; padding retains the uninterpreted tail.
### ELFImageRelocationView
ELFImageRelocationView maps a dynamic relocation role to a decoded table
span. Exact aliases and contained ranges reuse records, including PLT views.
### ELFImageRelocation
ELFImageRelocation retains a native REL/RELA record. REL records leave the
addend in target bytes; hasAddend distinguishes them from an explicit zero.
### ELFImageRelrEntry
ELFImageRelrEntry preserves one packed word and its expanded record span.
### ELFImageRelocationTable
ELFImageRelocationTable identifies the relocation, symbol and target
sections by native section index. Target zero is used by dynamic tables.
### ELFImageSymbol
ELFImageSymbol retains the mandatory null entry and native table indexes.
Info and other preserve every encoded binding/type/visibility bit.
### ELFImageSymbolTable
ELFImageSymbolTable identifies its source section and linked string/index
tables. Symbols retain file order; extendedIndexes includes unused zeros.
### ELFExecutableInfo
ELFExecutableInfo summarises the target architecture and linkage of a
little-endian 64-bit ELF executable or PIE.
### ELFSeekReader
ELFSeekReader permits reading selected file ranges without retaining the image.
### LinuxEnv
LinuxEnv describes discovered target directories, dynamic linker path, and
CRT objects for a hosted Linux or FreeBSD ELF link.
### LinuxLinkInput
LinuxLinkInput is one ordered input to a hosted link. A group is searched
repeatedly for archive members. AsNeeded applies to shared objects.
### LinuxLinkRequest
LinuxLinkRequest describes a hosted ELF executable or shared library. Interpreter
is the target's runtime path. Its presence selects a PIE with entry
at the named symbol, defaulting to _start.
### LinuxLinkResult
LinuxLinkResult returns the image and the inputs that entered the link.
### LibraryScriptOperand
LibraryScriptOperand represents one entry or nested group parsed from a GNU
ld ASCII linker script (such as Debian/Ubuntu/Fedora libc.so or libm.so).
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
### Label
Label records the layout position and enclosing atom of a source label.
### Fixup
Fixup describes a loader-written data pointer, with segment 0 for CODE and
segment 1 for DATA+BSS. Offsets are relative to their respective segments.
### Chunk
Chunk locates an ENCL revision-3 payload in the original file. Metadata
children follow their parent in file order; depth is zero at executable level.
### Image
Image indexes a validated legacy or chunked ENCL executable without copying
CODE or DATA. Build identity bytes remain opaque in the original file.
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
### MachODebugSymbol
MachODebugSymbol joins a function's N_FUN pair or a data STABS record.
Record indices refer to MachOImage.symbols. A missing native definition
leaves an N_GSYM address explicitly unresolved; size is zero for data.
### MachODebugObject
MachODebugObject identifies an N_OSO group without opening its object path.
Source preserves the preceding N_SO directory/file spelling where present.
### MachODebugMap
### MachORebase
MachORebase records a segment-relative site and its encoded dyld type.
### MachOBinding
MachOBinding retains an ordinary, weak or lazy dyld binding. Flags preserve
weak-import/non-weak-definition bits; negative ordinals are dyld specials.
### MachOBindings
MachOBindings also retains strong overrides encoded without pointer sites.
### MachODylibDependency
MachODylibDependency preserves the load command and its ordinal position.
### MachODylib
MachODylib describes the install name, dependencies and dyld exports of a
thin ARM64 or x86_64 dynamic library. Versions use the packed Mach-O representation.
### MachOExport
MachOExport retains the information encoded in a dyld export terminal.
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
### MachOSignatureBlob
MachOSignatureBlob retains a signature blob's native slot, parent index and
file extent. Fields contain decoded CodeDirectory operands. Other payloads
remain available through payloadOffset/payloadSize in the original input.
### MachOCodeSignature
MachOCodeSignature indexes an embedded signature without authenticating it.
Used is the SuperBlob length; size includes any reserved trailing storage.
### UniversalMachOSlice
UniversalMachOSlice holds one bounded member of a universal Mach-O file.
### UniversalMachOTable
UniversalMachOTable reads and checks slices in table order.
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
### PEUnwindRange
### PEDebugRecord
### PEBaseRelocation
### PEInspection
### Chunk
Chunk is an IFF-style leaf or wrapper. SECT and META contain children;
leaves contain data. The object layout selects identifier and length encoding.
### ELFSymbolLayout
ELFSymbolLayout records the attributes absent from a POOKA symbol record.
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
### Directive
Directive is linker metadata embedded in a text-stub symbol list. Versions
use the Mach-O packed major.minor.patch representation.
### Field
Field retains a text-stub field and its scalar or flow-list values.
### Group
Group is one target-scoped mapping within a text-stub section.
### Section
Section retains its name and ordered target-scoped mappings.
### Document
Document retains all fields, including linker directives, without applying
architecture or deployment-target policy.
### Export
Export describes one symbol exposed by a target-selected text stub.
### PreviousExport
PreviousExport redirects a symbol to its former library for the selected
deployment target. Versions are packed as in Mach-O dylib commands.
### Provider
Provider retains a target-selected stub's exported names and re-exported
libraries. metadata retains target-scoped attributes for later policy.
### TargetDocument
TargetDocument contains the target-scoped portions of a text stub. Fields
and groups remain in source order, including unprocessed linker directives.
