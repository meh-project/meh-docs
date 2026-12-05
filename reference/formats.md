# formats

## Functions

### fn DefaultOptions() Options
DefaultOptions returns standard RFC 4180 comma-separated options without
headers.
### fn ParseWith(text:string, opts:Options) Table, error
ParseWith parses text according to opts and returns a Table.
### fn Parse(text:string) list:list:string, error
Parse parses a comma-separated document without headers.
### fn ParseDelimited(text:string, delimiter:string) list:list:string, error
ParseDelimited parses a document without headers using a custom delimiter.
### fn ParseHeaders(text:string) Table, error
ParseHeaders parses a comma-separated document whose first row contains
column headers.
### fn ParseHeadersWith(text:string, delimiter:string) Table, error
ParseHeadersWith parses a document with headers using a custom delimiter.
### fn Load(path:string, opts:Options) Table, error
Load reads and parses a CSV file from path using opts.
### fn Marshal(rows:list:list:string) string, error
Marshal serialises rows as comma-separated RFC 4180 CSV without headers.
### fn MarshalDelimited(rows:list:list:string, delimiter:string) string, error
MarshalDelimited serialises rows without headers using a custom delimiter.
### fn MarshalTable(table:Table) string, error
MarshalTable serialises a Table, including its Headers row when present.
### fn Save(path:string, table:Table) error
Save writes table to path.
### fn CompressResource(role:string, content:list:byte) list:byte, error
CompressResource returns CMPR content carrying the exact original resource
encoding. The caller decides whether the resource schema allows wrapping it.
### fn ReadResource(bundle:Bundle, entry:Entry, maxStored:int64, maxDecoded:int64) string, list:byte, error
ReadResource returns one resource's encoding and content with separate bounds
on stored and decoded sizes. Other entries are never decompressed.
### fn DigestResource(bundle:Bundle, entry:Entry, maxStored:int64, maxDecoded:int64) string, list:byte, error
DigestResource returns the original role and SHA-256 of the encoded resource
bytes after removing any CMPR envelope. Plain resources are hashed in blocks.
### fn RewriteCompressed(bundle:enbu.Bundle, sink:iff.Sink, name:string, limit:int64, limits:iff.Limits) int64, error
RewriteCompressed rewrites an ordinary named ENCL with its COCO transport.
The caller supplies a separate sink and verifies authentication before publication.
### fn Executable(bundle:enbu.Bundle, entry:enbu.Entry, limit:int64) list:byte, error
Executable returns bounded loader-ready bytes of an ordinary or nested ENCL object.
### fn ExecutablePayload(entry:Entry) Entry, error
ExecutablePayload selects the ordinary ENCL entry inside an executable
object, or returns the original ordinary ENCL entry.
### fn ExecutableForm(doc:iff.Document) Bundle, error
ExecutableForm opens a standalone IFF ENCL form, including its metadata.
### fn ExecutableFormPayload(doc:iff.Document) Entry, error
ExecutableFormPayload validates a standalone IFF ENCL object and selects its
ordinary executable payload.
### fn CopyObjectForm(bundle:Bundle, name:string, sink:iff.Sink, maxBytes:int64) string, int64, error
CopyObjectForm streams a named nested ENBU or ENCL form as a standalone
file, preserving its codec, metadata, index and stored payload.
The sink must be separate and empty. Verify authentication before installing.
### fn CopyObject(bundle:Bundle, name:string, sink:iff.Sink, maxBytes:int64) string, int64, error
CopyObject extracts a named immediate ENBU or ENCL object to a separate,
empty sink. A bundle retains its IFF codec and exact FORM bytes. Executables
retain their stored ENCL bytes. Verify authentication before installing.
### fn DigestEntry(bundle:Bundle, entry:Entry, maxBytes:int64) list:byte, error
DigestEntry hashes the exact entry content with bounded transient memory.
### fn BundleIdentity(manifest:list:byte) list:byte, error
BundleIdentity returns the domain-separated SHA-256 identity of a canonical manifest.
### fn VerifyHashes(bundle:Bundle, maxBytes:int64, resolver:ExecutableIdentity) list:string, error
VerifyHashes verifies named entries referenced by an unsigned HASH record.
### fn EncodeIndex(bundle:Bundle) list:byte, error
EncodeIndex builds an index for known offsets in an existing bundle.
Appending the record after these entries keeps those offsets valid.
### fn RewriteIndex(bundle:Bundle, sink:iff.Sink, limits:iff.Limits) int64, error
RewriteIndex writes a copy with an index before the other root children.
The sink must be independent of the source. Payloads are copied in blocks.
### fn EncodeManifest(records:list:Declaration) list:byte, error
EncodeManifest emits declarations, features and relationships in canonical order.
### fn DecodeManifest(data:list:byte) list:Declaration, error
DecodeManifest accepts only canonical manifest bytes.
### fn RewriteProjection(bundle:Bundle, sink:iff.Sink, keys:list:list:byte, maxBytes:int64, resolver:ExecutableIdentity, target:Target, limits:iff.Limits) int64, error
RewriteProjection authenticates the original sealed bundle and writes a
target-optimised projection to a separate sink. Verify the staged bundle
with VerifyProjection before publishing it.
### fn Parse(data:list:byte, limits:iff.Limits) Bundle, error
Parse opens a memory-backed ENBU document.
### fn Open(source:iff.Source, size:int64, limits:iff.Limits) Bundle, error
Open opens a seekable ENBU document without loading its resource payloads.
### fn FromDocument(doc:iff.Document) Bundle, error
FromDocument applies ENBU's schema to an already validated IFF document.
### fn OpenResources(source:iff.Source, size:int64, limits:iff.Limits) ResourceReader, error
OpenResources reads root headers, immediate resource names and names of
known nested objects. It skips opaque containers and unrelated payloads.
### fn RewriteMetadata(bundle:Bundle, sink:iff.Sink, name:string, data:list:byte, limits:iff.Limits) int64, error
RewriteMetadata writes a fresh bundle with changed named META, preserving
other contents, signatures, and the order of retained root chunks and
properties. Encoded byte limits are checked before writing. Use a separate destination.
### fn RewriteExecutable(bundle:Bundle, sink:iff.Sink, name:string, data:list:byte, maxBytes:int64, codec:ExecutableReconstruction, limits:iff.Limits) int64, error
RewriteExecutable writes a separate bundle with a new representation of an
ordinary named ENCL entry. The loader-ready bytes must remain identical.
Verify any authentication against accepted keys before publishing the result.
### fn RewriteResource(bundle:Bundle, sink:iff.Sink, name:string, compress:bool, maxBytes:int64, limits:iff.Limits) int64, error
RewriteResource writes a separate bundle with the named resource wrapped
or unwrapped. Check the staged output against accepted keys before publishing.
### fn VerifySeal(bundle:Bundle, keys:list:list:byte, maxBytes:int64, resolver:ExecutableIdentity) Verification, error
VerifySeal verifies the complete declared object set and its authenticated entries.
### fn VerifyProjection(bundle:Bundle, keys:list:list:byte, maxBytes:int64, resolver:ExecutableIdentity, target:Target) Verification, error
VerifyProjection verifies a filtered installation against a signed seal.
### fn SignRecord(manifest:list:byte, key:crypto.Ed25519PrivateKey, encodedPublicKey:list:byte, seal:bool) list:byte, error
SignRecord encodes a SIGN or SEAL control, using the corresponding domain.
### fn VerifySignature(bundle:Bundle, keys:list:list:byte, maxBytes:int64, resolver:ExecutableIdentity) Verification, error
VerifySignature verifies SIGN and all of its present or required references.
### fn SelectVariant(bundle:Bundle, records:list:Declaration, group:string, target:Target) Entry, error
SelectVariant picks a present compatible executable. Callers verify its manifest
and identity before installing or executing it.
### fn FindRole(address:uint64, size:int64, role:uint64, roleSize:int64, name:uint64, nameSize:int64) int64, int64
### fn FindRoleSource(source:uint64, size:int64, reader:uint64, role:uint64, roleSize:int64, name:uint64, nameSize:int64) int64, int64
### fn Find(address:uint64, size:int64, id:uint64, idSize:int64, name:uint64, nameSize:int64) int64, int64
### fn NewWriter(format:iff.Format, sink:iff.Sink, limits:iff.Limits, name:string) BundleEncoder, error
NewWriter opens an ENBU encoder on a seekable sink.
### fn NewBufferWriter(format:iff.Format, limits:iff.Limits, name:string) BundleEncoder, error
NewBufferWriter opens an in-memory ENBU encoder.
### fn FixedID(value:string, width:int64) list:byte, error
FixedID constructs an identifier padded with ASCII spaces to four or eight bytes.
### fn IdentifierUTF8(id:list:byte) string, error
IdentifierUTF8 decodes an identifier only when the application requests text.
### fn OpenCursor(source:Source, size:int64, limits:Limits) StreamCursor, error
OpenCursor detects the format and checks the root header without reading
any children. Limits apply to visited headers, including repeated visits.
### fn BufferCursor(data:list:byte, limits:Limits) StreamCursor, error
BufferCursor opens a cursor over a buffer that stays unchanged during use.
### fn Detect(prefix:list:byte) Format, error
Detect identifies the outer signature of an IFF document.
### fn OpenDirectory(source:Source, size:int64, limits:Limits, levels:int64) Directory, error
OpenDirectory reads at most levels of children beneath the root. It
validates visited headers and scopes. Use Open to validate nested bodies.
### fn OpenFilteredDirectory(source:Source, size:int64, limits:Limits, levels:int64, descend:fn:Format;Chunk>bool) Directory, error
OpenFilteredDirectory also lets callers skip the children of selected
containers. The visited headers share the same depth and chunk budgets.
### fn Open(file:os.File, limits:iff.Limits) iff.Document, error
Open indexes an open file and retains the handle through its source adapter.
### fn OpenCursor(file:os.File, limits:iff.Limits) iff.StreamCursor, error
OpenCursor opens lazy traversal over a caller-owned file.
### fn Open(source:Source, size:int64, limits:Limits) Document, error
Open validates and indexes one root within the size of a seekable input.
### fn Parse(data:list:byte, limits:Limits) Document, error
Parse indexes a byte buffer. Keep the input unchanged while using the document.
### fn LengthWidth(format:int64) int64
### fn LengthShift(format:int64, index:int64) int64
### fn ValidFormat(format:int64) bool
### fn Length(format:int64, address:uint64) uint64
### fn ReadArguments(request:uint64) uint64, int64, uint64, int64
### fn CompleteRead(request:uint64)
### fn Range(source:uint64, reader:uint64, offset:int64, count:int64, scratch:uint64) uint64
### fn Detect(address:uint64, size:int64) int64
### fn DetectSource(source:uint64, size:int64, reader:uint64) int64
### fn Header(format:int64, address:uint64, start:int64, end:int64) int64, int64, int64, int64
### fn HeaderSource(format:int64, source:uint64, reader:uint64, start:int64, end:int64, scratch:uint64) uint64, int64, int64, int64, int64
### fn Identifier(format:int64, address:uint64, start:int64, end:int64) int64, int64
### fn IdentifierSource(format:int64, source:uint64, reader:uint64, start:int64, end:int64, scratch:uint64) uint64, int64, int64
### fn DataChunkSize(format:Format, id:list:byte, payload:int64) int64, error
DataChunkSize returns the wire size of an ordinary chunk, including framing and padding.
### fn NewWriter(format:Format, sink:Sink, limits:Limits) Encoder, error
NewWriter starts a document on a seekable sink.
### fn NewBufferWriter(format:Format, limits:Limits) Encoder, error
NewBufferWriter starts an in-memory document.
### fn Parse(text:string) Config, error
Parse parses an INI document. Comments begin with # or ; after optional
leading whitespace. A non-comment property must contain an equals sign.
### fn Load(path:string) Config, error
Load reads and parses an INI file.
### fn Headings(markdown:string) list:Heading
Headings extracts ATX headings and gives duplicate anchors a numeric suffix.
### fn CheckAnchors(markdown:string) list:string
CheckAnchors reports duplicate generated heading anchors.
### fn CodeBlocks(markdown:string, language:string) list:string
CodeBlocks extracts fenced code block bodies. An empty language matches all.
### fn RewriteCodeBlocks(markdown:string, language:string, replacements:list:string) string
RewriteCodeBlocks replaces matching fenced block bodies in document order.
### fn RenameLinks(markdown:string, oldPath:string, newPath:string) string
RenameLinks renames an exact Markdown destination.
### fn CheckLinks(markdown:string, targets:list:string) list:string
CheckLinks reports unresolved relative links using the supplied known paths.
Fragment links and web URLs are intentionally left to CheckAnchors or callers.
## Methods

### RowCount(Table) int64
RowCount returns the number of data rows (excluding the header row).
### ColCount(Table) int64
ColCount returns the column count of the header row when present, or the
first data row otherwise.
### ColumnIndex(Table, name:string) int64
ColumnIndex returns the zero-based index of header name, or -1 if absent.
### Get(Table, row:int64, col:int64) string, bool
Get returns the field at (row, col), or ("", false) when out of bounds.
### GetByHeader(Table, row:int64, header:string) string, bool
GetByHeader returns the field in data row matching header name, or
("", false) when the header or row is absent.
### RowMap(Table, row:int64) map:string:string, error
RowMap returns a single data row keyed by header name.
### Records(Table) list:map:string:string, error
Records returns all data rows as maps keyed by header name.
### AddRow(Table, fields:list:string)
AddRow appends a data row to the table.
### Marshal(Table) string, error
Marshal serialises the table using its configured Delimiter, Headers and
UseCRLF settings.
### Save(Table, path:string) error
Save writes the marshalled table to path.
### Find(Bundle, name:string) Entry
Find returns the entry named name in this bundle's immediate scope.
### Control(Bundle, role:string) iff.Chunk
Control returns the raw IFF chunk for an ENBU control record.
### Read(Bundle, entry:Entry, maxBytes:int64) list:byte, error
Read returns bounded content for an entry from this bundle's document.
A nested entry's content is its IFF payload.
### Reconstruct(Codec, data:list:byte, limit:int64) list:byte, error
### Digest(Codec, bundle:enbu.Bundle, entry:enbu.Entry, limit:int64) list:byte, error
### Digest(ExecutableIdentity, bundle:Bundle, entry:Entry, limit:int64) list:byte, error
### ReserveIndex(BundleEncoder, names:list:string) error
ReserveIndex plans a front index for a subset of named root entries.
All listed names must be written before Finish.
### Read(ResourceReader, name:string, maxStored:int64, maxDecoded:int64) string, list:byte, error
### ReadRange(ResourceReader, name:string, offset:int64, count:int64) string, list:byte, error
ReadRange reads part of an uncompressed resource without loading its other bytes.
### Reconstruct(ExecutableReconstruction, data:list:byte, limit:int64) list:byte, error
### VerifiedDeclaration(Verification, name:string) Declaration
VerifiedDeclaration returns a copy of the declaration checked for the entry.
### ReadResource(Verification, name:string, maxStored:int64, maxDecoded:int64) string, list:byte, error
ReadResource captures an authenticated resource and verifies the returned
bytes against this result. Executables require their own loader.
### ReadResourceRange(Verification, name:string, offset:int64, count:int64, maxBytes:int64) string, list:byte, error
ReadResourceRange authenticates the entire uncompressed entry while
retaining only the requested bytes. maxBytes bounds the entry size.
### SelectVariant(Verification, group:string, target:Target) Declaration, error
SelectVariant chooses among the executable declarations authenticated
by this result. The returned declaration is an independent copy.
### BeginObject(BundleEncoder, role:string, name:string) error
BeginObject starts a nested bundle or executable object.
### EndObject(BundleEncoder) error
EndObject closes the current object.
### Write(BundleEncoder, role:string, name:string, data:list:byte) error
Write writes ENCL, ICON, META or another standard named resource.
### WriteFrom(BundleEncoder, role:string, name:string, source:iff.Source, offset:int64, size:int64) error
WriteFrom copies a named resource from a source range in bounded blocks.
### Control(BundleEncoder, role:string, data:list:byte) error
Control writes a schema control record. The caller supplies its encoded content.
### WriteOpaque(BundleEncoder, id:list:byte, data:list:byte) error
WriteOpaque writes an optional extension with its original identifier bytes.
### Finish(BundleEncoder) int64, error
Finish finishes writing the bundle root and reports the document size.
### Bytes(BundleEncoder) list:byte, error
Bytes returns the completed in-memory bundle.
### CopyRange(Document, sink:Sink, destination:int64, offset:int64, count:int64) error
CopyRange transfers source bytes to a separate sink in bounded blocks.
### CopyForm(Document, chunk:Chunk, sink:Sink, maxBytes:int64) int64, error
CopyForm writes a validated FORM from this document as a standalone file.
The sink is separate and empty. The original FORM bytes are retained.
### Position(Encoder) int64
Position reports the offset where the next chunk would be written.
### CopyChunk(Encoder, source:Document, chunk:Chunk) error
CopyChunk writes a validated chunk from source without loading its payloads.
Identifiers, child order and payload bytes are retained in the same codec.
Destination limits are checked before writing a group.
### ReadAt(Source, offset:int64, count:int64) list:byte, error
### WriteAt(Sink, offset:int64, data:list:byte) int64, error
### ReadAt(memorySource, offset:int64, count:int64) list:byte, error
### Format(StreamCursor) Format
### Size(StreamCursor) int64
Size includes the root framing and any pad byte.
### Current(StreamCursor) Chunk
### ReadAt(StreamCursor, offset:int64, count:int64) list:byte, error
ReadAt reads a range relative to the document start.
### Read(StreamCursor, limit:int64) list:byte, error
Read copies the current chunk's payload up to the caller's limit.
### ReadPayload(StreamCursor, offset:int64, count:int64) list:byte, error
ReadPayload copies a range relative to the start of the current payload.
### Enter(StreamCursor) bool, error
Enter moves to the first child if present.
### Next(StreamCursor) bool, error
Next moves to the next sibling without reading the current chunk's children.
### Leave(StreamCursor) bool
Leave returns to the parent, skipping any remaining children.
### ReadAt(Directory, offset:int64, count:int64) list:byte, error
### ReadAt(Seekable, offset:int64, count:int64) list:byte, error
### WriteAt(Seekable, offset:int64, data:list:byte) int64, error
### Properties(Traversal, localIDs:list:list:byte, before:int64) list:Assignment
Properties returns the assignments visible in the current object.
In classic IFF, localIDs are the application's known local property
IDs, and before is the affected child's offset or the end of the form.
A nested FORM inherits same-type local properties at its point of entry.
Modern properties apply throughout their immediate enclosing form.
### Properties(StreamCursor, localIDs:list:list:byte, before:int64) list:Assignment, error
Properties uses the same scope rules as Traversal.Properties and leaves
the cursor position intact. Replayed headers count towards MaxChunks.
Property values remain in the source and can be read via ReadAt.
### Read(Document, chunk:Chunk, limit:int64) list:byte, error
Read returns a copy of a payload from this document up to the caller's limit.
### ReadRange(Document, offset:int64, count:int64) list:byte, error
ReadRange reads a bounded range from the original input.
### ReadAt(Document, offset:int64, count:int64) list:byte, error
ReadAt supplies a bounded range when a document is used as a Source.
### Cursor(Document) Traversal
Cursor starts traversal at the root.
### Current(Traversal) Chunk
Current returns the chunk at the cursor.
### Enter(Traversal) bool
Enter moves to the first child when one exists.
### Next(Traversal) bool
Next skips any children and moves to the next sibling when one exists.
### Leave(Traversal) bool
Leave returns to the parent when one exists.
### Fill(Reservation, data:list:byte) error
Fill writes the exact-size payload once without moving the encoder.
### Reserve(Encoder, id:list:byte, size:int64) Reservation, error
Reserve writes an ordinary chunk with an exact, zero-filled payload range.
Fill the returned reservation before finishing the document.
### WriteAt(memorySink, offset:int64, data:list:byte) int64, error
### Error(Encoder) error
Error returns the source or sink failure that stopped the encoder.
### Begin(Encoder, kind:Kind, typeID:list:byte) error
Begin starts a form or one of the classic structural groups.
### BeginFormWithChunk(Encoder, typeID:list:byte, id:list:byte, data:list:byte) error
BeginFormWithChunk starts a FORM with an ordinary first child. Both
chunks must fit the writer's limits before either is written.
### End(Encoder) error
End completes the innermost open group.
### Write(Encoder, id:list:byte, data:list:byte) error
Write writes an ordinary chunk. Reserved structural IDs have their own methods.
### WriteFrom(Encoder, id:list:byte, prefix:list:byte, source:Source, offset:int64, count:int64) error
WriteFrom writes a small prefix and copies a payload range from source.
### WriteProperty(Encoder, key:list:byte, value:list:byte) error
WriteProperty puts an opaque value under a key in a modern object.
### Finish(Encoder) int64, error
Finish returns the size of a complete document. External sinks must be
empty initially or be truncated to this size by their owner.
### Bytes(Encoder) list:byte, error
Bytes returns a copy of completed in-memory output.
### GetString(Config, section:string, key:string, fallback:string) string
GetString returns the first matching value, or fallback when absent.
### GetBool(Config, section:string, key:string, fallback:bool) bool
GetBool returns a parsed boolean, or fallback for an absent or invalid
value. Accepted values are true/false, yes/no and 1/0.
### GetInt(Config, section:string, key:string, fallback:int64) int64
GetInt returns a parsed base-10 or prefixed integer, or fallback when
the value is absent or invalid.
### GetFloat(Config, section:string, key:string, fallback:float64) float64
GetFloat returns a parsed floating-point value, or fallback when the
value is absent or invalid.
### Set(Config, section:string, key:string, value:string) error
Set replaces the first matching property or appends a new property.
### Add(Config, section:string, key:string, value:string) error
Add always appends another property with the supplied key.
### SetBool(Config, section:string, key:string, value:bool) error
SetBool stores a canonical boolean value.
### SetInt(Config, section:string, key:string, value:int64) error
SetInt stores a decimal integer value.
### SetFloat(Config, section:string, key:string, value:float64) error
SetFloat stores a shortest-round-trip floating-point value.
### Marshal(Config) string
Marshal returns the document in deterministic insertion order.
### Save(Config, path:string) error
Save writes the document with normal user-file permissions.
## Constants

### const MaxNameBytes:int64
### const MaxControlBytes:int64
### const Required:int64
### const MutableMetadata:int64
### const Filterable:int64
### const NestedObject:int64
### const MutableDigest:int64
### const ExactSHA256:int64
### const ExecutableSHA256:int64
### const ResourceSHA256:int64
### const Missing:int64
### const Malformed:int64
### const RequiresManagedReader:int64
### const MaximumIdentifierBytes:int64
### const Classic:int64
### const Fixed:int64
### const Flexible:int64
### const Invalid:int64
## Types

### Options
Options configures CSV parsing and formatting.
### Table
Table holds a parsed or constructed CSV document, with optional headers.
### Entry
Entry describes an ordinary resource or an independently stored object.
### Bundle
Bundle indexes immediate children. The shared IFF document retains their source.
### Codec
Codec implements ENBU's executable-identity interface for ENCL transport.
### ExecutableIdentity
ExecutableIdentity supplies the validated logical identity defined by an ENCL schema.
### Declaration
Declaration binds an entry name and role to a digest and optional executable variant.
### Relationship
Relationship links this declaration to another named declaration.
### ResourceReader
ResourceReader provides bounded access to named ordinary root resources.
Open the full Bundle and verify authentication before executing content.
### ExecutableReconstruction
ExecutableReconstruction supplies bounded, validated loader-ready ENCL bytes.
### Verification
Verification identifies entries whose content was authenticated by an accepted key.
### Target
Target lists the architecture, ABI, available CPU features and optional
tuning preference of a loader.
### FixedIdentifier
### Scratch
### BundleEncoder
BundleEncoder writes ENBU objects through a shared IFF encoder.
### Format
### Kind
### Source
Source reads from an absolute offset. A successful short read is allowed.
### Sink
Sink writes at an absolute offset and reports any successful short write.
### Limits
Limits bounds input size and the amount of structure retained by the reader.
### StreamCursor
StreamCursor traverses a seekable document with one frame per open group.
Chunk.Children is unused. Use Open to validate the entire tree.
### Directory
Directory exposes selected header levels of an IFF document.
### Seekable
Seekable adapts an open os.File to IFF's absolute-offset I/O contracts.
The caller owns the file and serialises access to its seek position.
Writers need a file handle that can overwrite bytes at the given offset.
### Assignment
Assignment associates a property key with its value's source range.
### Chunk
Chunk records a payload range and its nested chunks, in wire order.
### Document
Document indexes structure and leaves ordinary payloads in its source.
### Traversal
### Reservation
Reservation holds the payload range of an ordinary chunk reserved by an encoder.
### ReadRequest
### ScratchWord
### Encoder
Encoder serialises one document and patches group lengths through its sink.
### Entry
Entry is one key/value pair. Repeated keys are represented by repeated
entries rather than being silently discarded.
### Section
Section is an ordered collection of properties with one section name.
### Config
Config is an ordered INI document. Properties before the first section are
held in properties; sections are held in the order they were encountered.
### Heading
Heading is a Markdown ATX heading and its generated fragment anchor.
