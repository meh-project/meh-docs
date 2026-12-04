# link

## Functions

### fn DeveloperDirectory() string, error
DeveloperDirectory honours DEVELOPER_DIR, the system xcode-select symlink,
then the standard Xcode/Command Line Tools locations. Explicit errors never
select another installation. No developer utility is executed.
### fn ToolchainDirectories(developer:string) list:string, error
ToolchainDirectories resolves TOOLCHAINS as an ordered comma-separated list.
A missing explicit selection is an error, including within a selection list.
### fn StringProperty(data:list:byte, key:string) string, bool, error
StringProperty reads a root dictionary string from binary/XML Apple plist
metadata. Input and decoded key work are bounded to 1 MiB. Other dictionary
values are not deserialised; a present non-string field is an error.
### fn SDKDirectory(developer:string, selector:string) string, error
SDKDirectory resolves a macOS SDK name/version, or an explicit directory.
macosx selects the developer installation's MacOSX.sdk alias. Unknown named
versions never select another SDK. Paths and aliases are resolved natively.
### fn Tool(name:string) string, error
Tool resolves an Apple developer utility inside the selected toolchains,
with developer-level tools afterwards. It never launches xcrun or searches
PATH, and reports a selected configuration's errors without substitution.
### fn ToolWithSDK(name:string, selector:string) string, error
ToolWithSDK gives an explicit SDK selector precedence over SDKROOT. An empty
selector requests developer/toolchain tools without an SDK-specific override.
### fn VersionNumber(value:string) int64, error
VersionNumber validates a Mach-O major[.minor[.patch]] version and returns
its ordered packed value. Components fit the native 16/8/8-bit fields.
### fn Arguments(description:Description) list:string, error
Arguments renders the native macOS linker dialect for an executable
or dylib. Input/library/framework/rpath order belongs to the producer.
### fn OptionOperands(option:string) int64
OptionOperands reports the following operands consumed by a raw Darwin linker
option, allowing consumers to preserve metadata when it resembles an input.
### fn DirectFlags(values:list:string) list:string, error
DirectFlags translates compiler-driver forwarding into Apple linker argv.
Order and operand boundaries are retained; unknown native options pass to the
selected linker. Unsupported compiler-only options fail instead of vanishing.
### fn SplitFlags(value:string) list:string, error
SplitFlags splits declarative linker flags into argv, retaining quoted spaces
and empty arguments. Backslash escapes the next byte outside single quotes.
No shell expansion, substitution or comment processing takes place.
### fn AddressInputs(units:list:Unit, sections:SectionPlan, segments:SegmentPlan) AddressedInputs, error
AddressInputs connects section contributions to their final segment
placements, retaining original input bases for local pointer relocations.
It rejects missing, duplicated or inconsistent placements.
### fn ObjectSymbolAddress(inputs:AddressedInputs, resolution:Resolution, unitIndex:int64, symbolIndex:int64, commons:map:string:uint64) uint64, bool, error
ObjectSymbolAddress resolves an input symbol through selected definitions.
Local symbols remain scoped to their object. Common symbols require a
caller-provided allocation in commons; unresolved external symbols return
false for later dynamic-provider handling.
### fn SignAdHocImage(data:list:byte, identifier:string) list:byte, error
SignAdHocImage adds or replaces a terminal signature on a Mach-O linker
image. It emits a bare SHA-256 linker CodeDirectory without entitlements,
requirements or a signing identity. Input bytes are never modified.
### fn ObjectInput(unit:Unit) Input
### fn LibraryInput(archive:ArchiveInput) Input
### fn SelectArchives(units:list:Unit, archives:list:ArchiveInput, required:list:string) ArchiveSelection, error
SelectArchives treats explicit units as preceding the archives. Use
SelectInputs when force-loaded archives are interleaved with explicit units.
### fn SelectInputs(inputs:list:Input, required:list:string) ArchiveSelection, error
SelectInputs retains explicit and force-loaded input order, then repeatedly
searches archives until no new members are needed. Undefined weak imports
participate; commons request non-common archive definitions. Unresolved
names remain for later dylib/SDK lookup or diagnostics.
### fn CollectLivePointerFixups(units:list:Unit, addresses:LiveAtomAddresses, layout:SegmentPlan, resolution:Resolution, dynamic:DynamicResolution, ordinals:map:string:int64, imageKind:int64) LivePointerFixups, error
CollectLivePointerFixups uses final atom addresses and load-command
ordinals. Discarded sites and relocation pairs do not produce pointer
fixups. It does not modify input sections or emit dyld opcodes.
### fn PlanLiveAtoms(units:list:Unit, partition:InputAtoms, reachability:AtomReachability) LiveAtomPlan, error
PlanLiveAtoms places retained atoms in input order. Each atom keeps its
input section offset modulo that section's alignment, preserving alignment
constraints even when earlier atoms are removed. No input data is changed.
### fn LiveAtomBytes(units:list:Unit, plan:LiveAtomPlan) list:list:byte, error
LiveAtomBytes copies retained file-backed bytes into the planned sections.
Zero-fill sections return empty byte lists. Relocation patching is separate.
### fn AddressLiveAtoms(plan:LiveAtomPlan, layout:SegmentPlan) LiveAtomAddresses, error
### fn LiveInputAddress(addresses:LiveAtomAddresses, unit:int64, section:int64, offset:int64) uint64, bool, error
LiveInputAddress maps a section-relative input offset to a retained atom.
It returns false for discarded atoms; callers must not patch their bytes.
### fn TraceAtoms(units:list:Unit, partition:InputAtoms, resolution:Resolution, roots:list:string) AtomReachability, error
TraceAtoms follows relocations from named roots and explicit retention marks.
Callers choose exported roots for dylibs. Addended section references retain
all atoms conservatively; atom layout and symbol resolution are separate.
### fn ResolutionForLiveReferences(resolution:Resolution, reachability:AtomReachability) Resolution, error
ResolutionForLiveReferences retains selected definitions while replacing
unresolved names with those reached by live atoms. Apple ld's default
weak-reference mismatch policy considers all selected object references,
including references later stripped, so weak status is not strengthened
or weakened by this filter. Definition pruning remains the caller's job.
### fn LiveObjectSymbolAddress(units:list:Unit, addresses:LiveAtomAddresses, resolution:Resolution, unitIndex:int64, symbolIndex:int64, commons:map:string:uint64) uint64, bool, error
LiveObjectSymbolAddress resolves selected definitions and aliases using the
retained atom layout. Discarded symbols and unresolved imports return false.
### fn ApplyLiveAtomRelocations(units:list:Unit, addresses:LiveAtomAddresses, resolution:Resolution, commons:map:string:uint64, allocations:RelocationAllocations) list:list:byte, error
ApplyLiveAtomRelocations copies retained bytes and patches relocation fields
using their final atom addresses. Discarded atoms and their relocations are
ignored. Runtime bind and rebase metadata remains the caller's responsibility.
### fn PartitionAtoms(units:list:Unit) InputAtoms, error
PartitionAtoms identifies symbol boundaries in ordinary sections of objects
using MH_SUBSECTIONS_VIA_SYMBOLS. Other section kinds remain whole until
their individual atom rules are implemented. Input records are not changed.
### fn DarwinCommand(arguments:list:string) list:byte, string, error
DarwinCommand links the supported macOS command-line operands and
returns an unsigned image and its output path. Apply DarwinAdHocSigning
after final image processing. Unsupported options fail.
### fn DarwinCommandWithWarnings(arguments:list:string, warnings:list:string) list:byte, string, error
DarwinCommandWithWarnings appends recoverable provider warnings to warnings.
Existing errors and output handling follow DarwinCommand.
### fn DarwinCommandWithInputs(arguments:list:string, warnings:list:string, files:DarwinInputFiles) list:byte, string, error
DarwinCommandWithInputs links from caller-owned provider acquisitions.
### fn DarwinCommandImage(arguments:list:string, warnings:list:string) list:byte, string, error
DarwinCommandImage links a standalone output with the command-line signing policy.
### fn DarwinCommandStrippedImageWithInputs(arguments:list:string, warnings:list:string, files:DarwinInputFiles, identifier:string) list:byte, string, error
DarwinCommandStrippedImageWithInputs emits the final image without native
symbol tables. The caller supplies a stable signing identifier and the
ordered command flags select signed or unsigned output.
### fn DarwinDebugCommandWithInputs(arguments:list:string, warnings:list:string, files:DarwinInputFiles) list:byte, list:byte, string, error
DarwinDebugCommandWithInputs links an image and its native dSYM payload.
### fn DarwinAdHocSigning(arguments:list:string) bool, error
DarwinAdHocSigning selects the Apple ARM64 signing default and ordered
-adhoc_codesign/-no_adhoc_codesign overrides. DarwinCommand still returns
unsigned bytes; consumers apply this policy after their final byte changes.
### fn EncodeDyldInfo(segmentSizes:list:uint64, dylibCount:int64, rebases:list:DyldRebase, binds:list:DyldBind) DyldInfo, error
EncodeDyldInfo encodes ordinary 64-bit pointer fixups. segmentSizes follows
final Mach-O segment command order and dylibCount bounds positive ordinals.
Entries retain caller order; sites must not overlap across either stream.
Empty input produces empty streams. Runtime lazy/weak-bind policies and
LC_DYLD_INFO_ONLY placement remain the image writer's responsibility.
### fn StubLibrary(provider:tapi.Provider) DynamicLibrary, error
StubLibrary converts selected SDK stub metadata into a dynamic provider.
Client and umbrella restrictions remain in the source stub's metadata.
### fn BinaryLibrary(dylib:object.MachODylib) DynamicLibrary, error
BinaryLibrary converts dyld export-trie and dependency metadata into a
dynamic provider. Per-symbol re-exports retain their dependency and name.
### fn IndexDynamic(libraries:list:DynamicLibrary) DynamicIndex, error
IndexDynamic checks and indexes dynamic libraries by install name.
### fn ResolveDynamic(index:DynamicIndex, roots:list:string, resolution:Resolution) DynamicResolution, error
ResolveDynamic searches dylibs for names left unresolved by object and
archive selection, retaining unresolved names and their weak-only subset.
### fn EHFrameFunctionAddress(record:EHFrameRecord, sectionAddress:uint64) uint64, error
EHFrameFunctionAddress resolves an FDE's encoded function pointer using the
virtual address of its __eh_frame section. Signed fixed-width fields are
extended before PC-relative addition; the resulting address retains 64 bits.
Relocations must already have been applied. CIEs have no function pointer.
### fn DecodeEHFrame(data:list:byte) list:EHFrameRecord, error
DecodeEHFrame indexes Darwin CIE/FDE records without interpreting CFI or
changing input bytes. It accepts version-one/three CIEs with empty, z, zR or zPLR
augmentation and fixed-width absolute/PC-relative addresses. Extended record
lengths retain the Darwin four-byte CIE identifier. Unsupported augmentation
and address forms fail explicitly. A zero terminator permits only zero padding.
### fn EncodeExportTrie(exports:list:object.MachOExport, dylibCount:int64) list:byte, error
EncodeExportTrie encodes sorted, path-compressed dyld export metadata.
Export values are image-relative offsets except for absolute exports.
Re-export ordinals refer to the final dylib load-command order. The caller
places the result in __LINKEDIT and sets the corresponding load command.
### fn ImageHeaderSize(plan:SectionPlan, segments:list:string, options:ImageOptions) int64, error
ImageHeaderSize returns the Mach header and load-command size. The caller
may reserve additional space for a later code-signature load command.
### fn EncodeImage(plan:SectionPlan, layout:SegmentPlan, data:list:list:byte, options:ImageOptions, pageSize:uint64, dyld:DyldInfo, exports:list:byte) list:byte, error
EncodeImage serialises a placed ARM64 Mach-O executable or dylib. Section
data is indexed like SectionPlan.sections. Dyld streams and exports must
already be encoded; output is unsigned. An optional prepared symbol table
is placed in __LINKEDIT with LC_SYMTAB/LC_DYSYMTAB commands. The
caller must supply any required runtime fixups, unwind data and dependencies.
### fn EncodeImageSymbols(symbols:list:ImageSymbol, sectionAddresses:list:uint64, sectionSizes:list:uint64, dylibCount:int64) ImageSymbolTable, error
EncodeImageSymbols writes bounded ARM64 nlist/string tables without changing
the input. Section arrays describe final image ordinals and inclusive symbol
endpoints. Undefined symbols must be external, have value zero and carry a
valid two-level library ordinal (including self/dynamic/executable ordinals).
It does not generate debug maps or decide which input symbols remain live.
### fn ResolveInstructionRelocation(relocation:macho.Relocation, word:uint32, address:uint64, target:uint64, addend:int64) uint32, error
ResolveInstructionRelocation patches an ARM64 Mach-O instruction using its
final instruction address and resolved target address. For GOT and TLVP
relocations, target is the address of the allocated pointer slot. addend is
the signed value from a preceding ARM64_RELOC_ADDEND, or zero. Layout and
branch-island allocation remain the caller's responsibility.
### fn LinkImage(inputs:list:Input, options:LinkImageOptions) list:byte, error
LinkImage links selected Mach-O objects and archives into an unsigned Mach-O
image. It resolves in-image symbols, commons, dynamic imports including
weak exports, pointer rebases, GOT entries and non-lazy call stubs. Public
weak section definitions support external calls and pointer coalescing.
Strong thread-local descriptors, templates and TLVP imports are supported.
On ARM64, compact and PC-relative DWARF unwind records follow retained code into runtime tables.
Optional STABS maps leave DWARF in the named input objects for dsymutil.
Weak TLS, TLS initialisers and branch islands are not yet implemented
and fail rather than being dropped. The optional dead-strip path rejects
section forms whose liveness or layout is not yet supported.
### fn MachOUnwindFDEOffset(image:object.MachOImage, encoding:int64) int64
MachOUnwindFDEOffset returns the section-relative offset of a DWARF entry,
or -1 for a compact encoding.
### fn DecodeMachOFrames(data:list:byte, image:object.MachOImage) MachOFrames, error
DecodeMachOFrames validates frame sections and compact-unwind FDE references.
### fn ResolveRelocation(first:macho.Relocation, second:macho.Relocation, inPlace:uint64, address:uint64, firstTarget:uint64, secondTarget:uint64) uint64, error
ResolveRelocation resolves one relocation or a native relocation pair.
inPlace is the original little-endian field interpreted as an unsigned
integer. firstTarget and secondTarget are resolved symbol addresses; for a
local UNSIGNED relocation its target argument is the output-section base
minus the original input-section base, using unsigned address arithmetic.
GOT and TLVP targets identify their allocated pointer slots. The result is
the complete field to write; section mutation and runtime rebasing remain
the caller's responsibility.
### fn ApplySectionRelocations(section:macho.Section, address:uint64, targets:list:uint64) list:byte, error
ApplySectionRelocations returns a patched copy of a file-backed section.
targets is indexed like the section's relocation records; ADDEND entries do
not use their target slot. Local UNSIGNED targets carry section-base deltas,
and GOT/TLVP targets carry pointer-slot addresses. On failure no section data
is changed. The caller emits any required runtime rebase or bind metadata.
### fn RelocationSymbolKey(unit:int64, symbol:int64) string
RelocationSymbolKey identifies a symbol by zero-based input and symbol index.
### fn ResolveSectionTargets(inputs:AddressedInputs, resolution:Resolution, unitIndex:int64, sectionIndex:int64, commons:map:string:uint64, allocations:RelocationAllocations) list:uint64, error
ResolveSectionTargets maps each relocation to an address or, for a local
UNSIGNED relocation, its section-base delta. ADDEND records have a zero
target slot. Callers allocate GOT/TLVP entries and external stubs first;
runtime rebase and bind records remain a separate responsibility.
### fn PlanSections(units:list:Unit) SectionPlan, error
PlanSections groups like-named Mach-O sections and aligns each input's
contribution. It preserves input and section order, and does not discard
atoms, assign virtual addresses or create file bytes.
### fn PlaceSegments(plan:SectionPlan, segments:list:string, order:list:int64, imageBase:uint64, pageSize:uint64, headerBytes:uint64) SegmentPlan, error
PlaceSegments places selected sections in caller-specified segment and
section order. The first segment is __TEXT and reserves headerBytes at file
offset zero. File-backed sections precede zero-fill sections within each
segment. imageBase is the __TEXT virtual address; pageSize is a power of two.
This does not select atoms, compute load-command sizes or place __LINKEDIT.
### fn StripImageSymbols(data:list:byte) list:byte, error
StripImageSymbols removes the terminal nlist/string tables produced by this
linker. Dyld binding/export streams, UUIDs and section addresses are retained.
Generate debug companions first and sign afterwards. Other linker layouts
requiring symbol-index rewriting are rejected without changing input bytes.
### fn DecodeUnit(name:string, data:list:byte) Unit, error
DecodeUnit retains the input section bases needed by local relocations.
### fn ResolveSymbols(units:list:Unit, required:list:string) Resolution, error
ResolveSymbols resolves external definitions in input order, reporting
duplicate non-coalescible definitions and retaining unresolved references.
It does not load archives, discard dead sections or assign image addresses.
### fn SelectDarwinARM64Slice(data:list:byte) list:byte, error
SelectDarwinARM64Slice selects a compatible thin slice from a universal
Mach-O container, including universal archives. Thin inputs pass through.
It validates every extent, alignment and overlap before returning a slice.
### fn SelectDarwinAMD64Slice(data:list:byte) list:byte, error
SelectDarwinAMD64Slice selects the x86_64 slice using the linker's checks.
### fn EncodeUnwindInfo(ranges:list:UnwindRange, personalities:list:uint64) list:byte, error
EncodeUnwindInfo writes ARM64 Darwin version-one __TEXT,__unwind_info
using regular second-level pages. It preserves each range and explicitly
terminates coverage over gaps. Inputs are not changed. Personality offsets
identify GOT pointer slots, not personality function bodies. Empty input
produces no section. Object/FDE decoding and layout remain with the caller.
### fn EncodeWeakBindings(segmentSizes:list:uint64, bindings:list:DyldWeakBind, strongDefinitions:list:string) DyldWeakInfo, error
EncodeWeakBindings groups entries alphabetically by symbol. Sites retain
caller order within each symbol and must not overlap within this stream.
strongDefinitions names exported strong definitions which override weak
definitions in other images; they need no pointer site in this image.
### fn CoalescedAtoms(units:list:Unit, partition:InputAtoms, resolution:Resolution) list:bool, error
CoalescedAtoms identifies losing weak definitions after symbol selection.
Aliases can still require the original body; reachability handles those
references separately from retention of the coalesced weak name itself.
### fn ValidDefaultLibraryReference(name:string) bool
ValidDefaultLibraryReference accepts names and ordinary Windows paths.
### fn DLLImportName(inputs:list:Input, outputName:string) string, error
DLLImportName returns the module name used for imports.
### fn ImageImportName(inputs:list:Input, outputName:string, dll:bool) string, error
ImageImportName returns the module name encoded in the image's import library.
### fn SplitArguments(data:list:byte) list:string, error
SplitArguments tokenises a Windows linker argument string or COFF directive section.
### fn LibraryPaths(paths:list:string) list:string
LibraryPaths appends directories selected by the Windows toolchain.
### fn FindDefaultLibrary(name:string, paths:list:string) pelink.Input, error
FindDefaultLibrary resolves a COFF library reference using the configured directories.
### fn ReplayDefaultLibrary(name:string, paths:list:string) pelink.Input, error
ReplayDefaultLibrary confines path-qualified cache lookups to their search roots.
### fn LocateDefaultLibrary(name:string, paths:list:string) string, error
LocateDefaultLibrary finds the canonical archive path without reading its contents.
### fn ReplayDefaultLibraryPath(name:string, paths:list:string) string, error
### fn ImportLibrary(dll:string, names:list:string) list:byte, error
ImportLibrary builds a COFF archive of short, named code import objects.
### fn Link(inputs:list:Input, options:Options) list:byte, error
Link builds a PE32+ executable or DLL from AMD64 COFF objects, archives and resource files.
### fn LinkWithImportLibrary(inputs:list:Input, options:Options) list:byte, list:byte, error
LinkWithImportLibrary builds an image and its matching COFF import library.
## Methods

### Lookup(DynamicIndex, roots:list:string, name:string) DynamicMatch, bool, error
### IsArchive(Input) bool
## Constants

### const Executable:int64
### const Dylib:int64
### const DynamicWarningMissingIndirect:int64
### const ImageExecutable:int64
### const ImageDylib:int64
### const SymbolsNone:int64
### const SymbolsExternal:int64
### const SymbolsAll:int64
### const DefinitionStrong:int64
### const DefinitionWeak:int64
### const DefinitionCommon:int64
### const MaxInputBytes:int64
## Types

### Description
Description holds common native Darwin link metadata and ordered arguments.
Arguments are already direct-linker operands; translate user driver forms
separately with DirectFlags. No tool, filesystem or environment is consulted.
### InputSectionBases
InputSectionBases retains input and output addresses in section order.
### AddressedInputs
AddressedInputs maps the selected input objects to their placed sections.
### ArchiveInput
ArchiveInput names a parsed archive. forceLoad selects every member before
normal symbol-driven extraction, matching Darwin's explicit force-load mode.
### Input
Input preserves the ordering of explicit objects and archives. Exactly one
field must be set; force-loaded members enter at the archive's position.
### SelectedMember
SelectedMember identifies a loaded member by archive encounter and member index.
### ArchiveSelection
ArchiveSelection contains explicit and force-loaded units in input order,
then lazily extracted units, their extraction order and final resolution.
### LivePointerFixups
LivePointerFixups collects rebase, bind and weak-coalescing records for
retained pointer relocations.
GOT slots and linker-generated pointers are handled separately by the caller.
### AtomPlacement
AtomPlacement locates one retained atom within a merged output section.
A section index of -1 means the input atom was discarded.
### LiveAtomPlan
LiveAtomPlan preserves input atom order while packing retained atoms into
merged sections. InputAtoms indices remain stable for later address mapping.
### LiveAtomAddresses
LiveAtomAddresses associates retained input atoms with placed virtual
addresses. Discarded atoms remain absent rather than acquiring address zero.
### AtomReachability
AtomReachability records live input atoms and names needed by live atoms.
Commons, absolute definitions and unresolved names are sorted and unique.
Absolute definitions include the names of live indirect aliases to them.
weakUnresolved is the subset referenced only weakly by live atoms.
### Atom
Atom identifies a contiguous part of an input section. Retain records
native no-dead-strip marks, initializer tables and unsplittable objects.
### InputAtoms
InputAtoms maps section symbols to atoms. Non-section symbols map to -1.
Zero-sized symbols at a section's end map to a zero-sized terminal atom.
### DarwinInputFiles
DarwinInputFiles owns one command's file bytes and lookup observations.
A caller may acquire providers before lookup, seal that input set, then
permit explicitly derived compiler objects before linking. Unmodelled reads
remain usable, but make the set incomplete for cache publication.
### DyldRebase
DyldRebase identifies a pointer to adjust when dyld slides the image.
Segment indices refer to the final load-command order, including __PAGEZERO.
### DyldBind
DyldBind identifies an imported pointer. A positive ordinal selects a
dylib load command; 0, -1, -2 and -3 are dyld's special ordinals.
### DyldInfo
DyldInfo contains pointer rebase, ordinary bind and weak-binding streams.
Lazy binding is not generated by this interface.
### DynamicSymbol
DynamicSymbol carries the information needed to bind a dylib export.
### DynamicLibrary
DynamicLibrary contains one dylib's exports and ordered re-exports.
### DynamicMatch
DynamicMatch identifies the dependency encoded in the output and the
provider which supplied the symbol. They differ for re-exported symbols.
### DynamicWarning
DynamicWarning distinguishes recoverable missing indirect providers from errors.
### DynamicIndex
DynamicIndex indexes library identities for repeated symbol lookup.
### DynamicResolution
DynamicResolution contains matched imports and unresolved references after
searching dylibs. Weak-only unresolved references remain identified.
### EHFrameRecord
EHFrameRecord indexes one CIE or FDE in an encoded __eh_frame section.
Offsets and sizes refer to the unchanged input bytes. Function addresses
retain their encoded bits: resolving relocations and PC-relative values is
the consumer's job. Instructions locate the uninterpreted CFI bytecode.
### ImageDependency
ImageDependency describes one LC_LOAD_DYLIB-family command.
### ImageOptions
ImageOptions describes load commands independent of section placement.
entryAddress is a virtual address for executables; dylibs use installName.
### ImageSymbol
ImageSymbol describes a native nlist_64 record. Section values are final
virtual addresses; section ordinals follow the image's load-command order.
STABS retain their native type and value, including empty terminator names.
Indirect symbols use target instead of value.
### ImageSymbolTable
ImageSymbolTable contains encoded nlist records, a shared string table and
LC_DYSYMTAB group counts. Indices map original input positions to encoded
positions. Locals/STABS retain input order; external groups sort by name.
### LinkImageOptions
LinkImageOptions selects image policy for the reusable Mach-O link path.
The caller supplies the UUID, system dependencies and any code signing.
### MachOFrames
MachOFrames aggregates frame records and resolved addresses from a Mach-O image.
### RelocationAllocations
RelocationAllocations provides final addresses for linker-created branch
stubs, GOT slots, TLVP slots and other external targets. Keys identify an
input symbol, so local symbols with equal names remain distinct.
### SectionContribution
SectionContribution identifies one input section within a merged section.
unit and section are zero-based indices into the input units and their
sections. Offset is relative to the beginning of the merged section.
### MergedSection
MergedSection retains the first input's flags and the greatest requested
alignment. Contributions remain in input order, including zero-fill extents.
### SectionPlan
SectionPlan describes merged section extents without assigning segment or
file addresses. Diagnostics retain incompatible section-type observations.
### PlacedSection
PlacedSection maps one merged section to its output virtual address and,
for file-backed sections, its file offset. index refers to SectionPlan.
### SegmentPlacement
SegmentPlacement retains page-rounded file and virtual extents separately.
### SegmentPlan
SegmentPlan describes the selected segments and the next available
addresses for later segments such as __LINKEDIT.
### Unit
Unit identifies a relocatable object and its diagnostic input name.
### Definition
Definition identifies the selected input symbol. Common definitions also
retain the largest requested size and alignment exponent across all inputs.
### Resolution
Resolution contains linker-visible definitions and sorted unresolved
references. weakUnresolved identifies names referenced only weakly.
### UnwindRange
UnwindRange describes an instruction range after final layout. All
offsets are relative to the image header. Encoding excludes personality and
LSDA flags; personality is a one-based index into the caller's GOT offsets,
or zero. DWARF encodings already contain the section-relative FDE offset.
### DyldWeakBind
DyldWeakBind identifies a pointer which dyld must coalesce by symbol name.
Its site may also appear in the ordinary rebase or bind stream.
### DyldWeakInfo
DyldWeakInfo contains weak-binding opcodes and strong-override metadata.
### Input
### Options
