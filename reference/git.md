# git

## Functions

### fn ParseConfig(data:list:byte) Config, error
ParseConfig parses bounded Git configuration bytes without accessing files
or executing includes. BOM, CRLF, quoted subsections, repeated settings,
bare booleans, comments, escapes and continued values are supported.
Embedded NUL bytes are rejected, and errors return no partial Config.
### fn ObjectID(kind:string, data:list:byte, hashBytes:int64) string, error
ObjectID computes a SHA-1/SHA-256 Git object identifier. hashBytes is 20 or
32; the type is blob, tree, commit or tag. This does not write an object.
### fn DecodeIndex(data:list:byte, hashBytes:int64) Index, error
DecodeIndex decodes an independent index. Split indexes with a shared base
require DecodeIndexWithShared. Sparse entries remain explicit directories.
### fn DecodeIndexWithShared(data:list:byte, shared:list:byte, hashBytes:int64) Index, error
DecodeIndexWithShared reconstructs a split index using caller-supplied bytes.
It never reads files; both images and the link checksum are validated.
### fn EncodeIndex(index:Index, hashBytes:int64) list:byte, error
EncodeIndex serialises index into a checksummed Git v2 or v3 index image.
Entries are sorted in canonical (path, stage) order before encoding.
### fn UnpackPackfile(pack:list:byte, hashBytes:int64) map:string:Object, error
UnpackPackfile parses a complete Git v2 packfile in memory, validates its
trailer checksum, resolves OFS_DELTA and REF_DELTA objects, and returns a
map of hex object ID -> Object.
### fn WriteLooseObject(objectsDir:string, kind:string, data:list:byte, hashBytes:int64) string, error
WriteLooseObject writes a Git loose object into objectsDir and returns its OID.
### fn EncodePktLine(payload:string) list:byte
EncodePktLine prefixes payload with its 4-digit hex total length.
### fn PktFlush() list:byte
PktFlush returns the 4-byte pkt-line flush packet ("0000").
### fn DecodePktLines(data:list:byte) list:PktLine, error
DecodePktLines decodes all pkt-line frames from data.
### fn ParseRefAdvertisement(lines:list:PktLine) RefAdvertisement, error
ParseRefAdvertisement parses a git-upload-pack v1 ref advertisement.
### fn DemuxUploadPack(data:list:byte) list:byte, error
DemuxUploadPack extracts the raw PACK stream from a git-upload-pack response,
handling both side-band-64k/side-band framing and raw unframed PACK responses.
### fn Clone(rawURL:string, destination:string, opts:CloneOptions) Repository, error
Clone performs a pure-Meh clone of a remote Git repository over HTTP/HTTPS
or SSH into destination (creating destination/.git, loose objects, HEAD,
working tree files, and .git/index) without executing git.
### fn Open(path:string) Repository, error
Open discovers worktrees, bare repositories and explicit Git directories.
Linked worktrees retain their private metadata; no Git commands run.
### fn DecodeTree(data:list:byte, hashBytes:int64) list:TreeEntry, error
DecodeTree reads an uncompressed tree body, checking modes, names, object
widths and Git's directory-aware order. Errors never return partial lists.
### fn CompareVersions(a:string, b:string, suffixes:list:string) int64
CompareVersions compares tag names using Git-style version ordering.
Suffixes is the ordered effective versionsort.suffix list; nil uses natural
version order. Empty suffixes place the main release within that list.
As with Git, arbitrary suffix policies need not define a transitive order.
## Methods

### Last(Config, key:string) ConfigEntry
### All(Config, key:string) list:ConfigEntry
### Bool(Config, key:string, fallback:bool) bool, error
Bool resolves Git's textual and signed numeric boolean spellings.
### ReadConfig(Repository) Config, error
ReadConfig resolves ordered system, global, local and worktree files,
includes and GIT_CONFIG_COUNT settings without executing Git.
### TrackedDirty(Repository) bool, error
TrackedDirty uses effective configuration and attributes for built-in
text/EOL and ident cleaning. External conversions return explicit errors.
### Parse(IgnoreMatcher, data:list:byte, base:string) error
Parse appends gitignore rules from data scoped to base ("" for repo root
or a slash-terminated relative directory such as "sub/dir/").
### LoadFile(IgnoreMatcher, path:string, base:string) error
LoadFile reads a gitignore/exclude file if it exists as a regular file.
### Match(IgnoreMatcher, relPath:string, isDir:bool) bool
Match reports whether relPath (repo-relative, forward slashes, no leading
or trailing slash) is ignored according to the loaded rules, including
when any ancestor directory is ignored.
### LoadBaseIgnores(Repository) IgnoreMatcher, error
LoadBaseIgnores loads global excludes (core.excludesFile or default XDG
ignore file) and repository-local info/exclude rules.
### WalkWorktreeStatus(Repository, subpath:string) WorktreeStatus, error
WalkWorktreeStatus inspects the index and working tree under subpath
("" for the whole repository) without executing Git. Returned paths are
relative to subpath (or repository root when subpath is "").
### ReadIndex(Repository) Index, error
ReadIndex reads this worktree's index without using or updating Git's
caches. An absent index represents an empty staged tree.
### WriteIndex(Repository, index:Index) error
WriteIndex atomically writes index to the active index file using an
O_CREAT|O_EXCL lockfile and fsync before rename.
### RemoveFromIndex(Repository, paths:list:string) int64, error
RemoveFromIndex removes all index entries matching paths (like
`git rm --cached`) without touching files in the working tree.
Acquires index.lock BEFORE reading the index to prevent read-modify-write
races with concurrent Git processes, and fails closed on sparse/split indexes.
### ReadObject(Repository, id:string) Object, error
ReadObject reads and verifies a complete object ID, including loose,
packed and delta-compressed objects. Returned bytes are caller-owned.
### ResolveReference(Repository, name:string) string, error
ResolveReference resolves HEAD or a full refs/... name, including
symbolic refs, loose-over-packed precedence and worktree-local HEAD.
### References(Repository, prefix:string) list:Reference, error
References returns full refs in bytewise name order. Prefix is a string
filter, not a path or revision expression. HEAD is resolved separately.
### Peel(Repository, id:string) string, string, error
Peel follows annotated tags to their final object, returning its ID and
type. Tag headers must agree with the actual target object type.
### RemoteURL(Repository, name:string) string, error
RemoteURL returns the configured URL for remote name (e.g. "origin"),
applying any url.<base>.insteadOf rewrite rules.
### Entries(Snapshot) list:TreeEntry, error
Entries returns fresh recursive, sorted non-directory records.
### ReadFile(Snapshot, path:string) list:byte, error
ReadFile returns caller-owned committed bytes, including stored symlink targets.
### SaveFile(Snapshot, path:string, destination:string) error
SaveFile creates an ordinary file exclusively; symlinks become target bytes.
### Extract(Snapshot, destination:string) error
Extract restores committed bytes and safe relative symlinks into a new directory.
### OpenTag(Repository, name:string) Snapshot, error
OpenTag accepts a basename or refs/tags/... and peels to a commit or tree.
### RawTrackedDirty(Repository, policy:StatusPolicy) bool, error
RawTrackedDirty compares HEAD, the index and tracked worktree files.
Untracked files are ignored. Callers supply effective filesystem policy;
this operation does not interpret config or apply content conversions.
Initialised submodules return an explicit unsupported-status error.
### ExactTag(Repository, commitID:string) TagChoice, error
ExactTag selects a tag pointing at commitID. Annotated tags precede
lightweight tags; newer outer tagger dates win, then bytewise ref order.
No exact tag returns nil without error. This selects metadata rather than
formatting Git's optional abbreviated object-ID description suffix.
### Abbreviate(Repository, id:string, minimum:int64) string, error
Abbreviate returns a collision-free object ID prefix across local and
alternate stores. minimum=0 uses core.abbrev (or Git's automatic default).
### ExactDescription(Repository, commitID:string) string, error
ExactDescription formats an exact tag, including the zero-distance long
suffix required for aliased annotated tags. It never searches ancestors.
### Tags(Repository) list:TagEntry, error
Tags lists all refs/tags/* entries with peeled target IDs and tagger dates.
### CommitTree(Repository, id:string) string, error
CommitTree returns the root tree ID from a commit's first header. The
referenced tree is checked when ReadTree opens it.
### ReadTree(Repository, id:string) list:TreeEntry, error
ReadTree recursively lists non-directory entries in bytewise full-path
order, with bounded depth, decoded data and path storage. Blob contents
and gitlink repositories are not read.
## Constants

### const MaxObjectBytes:int64
## Types

### ConfigEntry
ConfigEntry preserves an ordered setting. A bare boolean has hasValue=false;
an explicitly empty value has hasValue=true and value="". Keys fold section
and variable case, while quoted subsection case is retained.
### Config
Config retains repeated settings in source order. It describes file syntax;
includes and system/global/repository precedence are resolved separately.
### IgnoreRule
IgnoreRule represents one compiled gitignore pattern scoped to base.
### IgnoreMatcher
IgnoreMatcher evaluates Git ignore rules in precedence order (lowest to highest).
### WorktreeStatus
WorktreeStatus summarises tracked, ignored, and untracked paths in a worktree
(or a subdirectory of it).
### IndexEntry
IndexEntry describes one tracked path and merge stage. Stat fields retain
the index's unsigned 32-bit values, including truncated device/inode/size.
### Index
Index contains entries in path/stage order. Optional extension names are
retained for inspection; their caches do not replace entry validation.
### PktLine
PktLine represents one Git pkt-line frame (RFC/gitprotocol-common).
### RefAdvertisement
RefAdvertisement holds the refs and capabilities advertised by git-upload-pack.
### Reference
Reference is a resolved full ref name, object ID and optional packed peeled
ID. A loose ref replaces its packed value and discards stale peel metadata.
### CloneOptions
CloneOptions configures a remote Git clone.
### Object
Object contains an inflated Git object, excluding its loose-object header.
### Repository
Repository locates repository metadata and object stores without executing
Git. Linked worktrees retain separate gitDir and shared commonDir paths.
### Snapshot
Snapshot retains one resolved tree. Moving a tag cannot change its contents.
### StatusPolicy
StatusPolicy supplies effective filesystem policy for raw tracked-file
comparison. Content conversions (attributes, clean filters, EOL rewriting)
must be handled separately; RawTrackedDirty does not apply them.
### TagChoice
TagChoice describes the exact tag selected for a commit. Annotated tag
names come from their object header. A differing ref basename makes Git
append a long description suffix, even with --exact-match.
### TagEntry
TagEntry describes a tag reference and its resolved target commit/object.
### TreeEntry
TreeEntry records a tree path, object ID and canonical Git mode. DecodeTree
returns immediate children; ReadTree returns full paths of non-directory
entries, including gitlinks without opening their external repositories.
