# archive

## Functions

### fn New() Archive
### fn NewArchive() Archive
NewArchive creates an empty GNU archive.
### fn NewMember(name:string, data:list:byte) Member
NewMember returns a deterministic regular archive member.
### fn Parse(data:list:byte) Archive, error
Parse decodes an archive using MaxArchiveBytes.
### fn ParseLimit(data:list:byte, limit:int64) Archive, error
ParseLimit decodes an archive while bounding retained input.
### fn ParseReader(source:io.Reader) Archive, error
### fn ParseReaderLimit(source:io.Reader, limit:int64) Archive, error
### fn Encode(a:Archive) list:byte, error
Encode returns a deterministic regular archive.
### fn EncodeWriter(writer:io.Writer, a:Archive) error
### fn ExtractTar(data:list:byte, dest:string, strip:int64) error
ExtractTar writes an archive into a new directory under a caller-controlled
parent. Links are created after the directory and regular-file writes.
### fn ExtractTgz(data:list:byte, dest:string, strip:int64) error
ExtractTgz gunzips a TAR archive and extracts it.
### fn NewTarReader(source:io.Reader) TarReader
NewTarReader creates a bounded streaming tar reader.
### fn NewTarReaderLimit(source:io.Reader, limit:int64) TarReader
NewTarReaderLimit creates a streaming tar reader with an archive-byte limit.
### fn NewTarWriter(destination:io.Writer) TarWriter
NewTarWriter creates a streaming ustar writer.
### fn ParseTar(data:list:byte) list:Entry, error
ParseTar reads every entry in a tar archive. GNU long names ('L') and long
link names ('K'), and pax path/linkpath overrides, are folded into the
entry that follows them; pax header entries themselves are consumed and
skipped.
### fn DefaultWriteOptions() WriteOptions
DefaultWriteOptions returns deterministic tar header options with zeroed
timestamps and normalised uid/gid (0/0) and owner names.
### fn FileEntry(name:string, data:list:byte, mode:int64) Entry
FileEntry constructs a regular file Entry with the given path, data and mode.
### fn DirEntry(name:string, mode:int64) Entry
DirEntry constructs a directory Entry with the given path and mode.
### fn SymlinkEntry(name:string, linkname:string) Entry
SymlinkEntry constructs a symbolic link Entry pointing to linkname.
### fn HardlinkEntry(name:string, linkname:string) Entry
HardlinkEntry constructs a hard link Entry pointing to linkname.
### fn WhiteoutEntry(path:string) Entry
WhiteoutEntry constructs an OCI/AUFS whiteout marker (.wh.<name>) for path.
### fn OpaqueWhiteoutEntry(dir:string) Entry
OpaqueWhiteoutEntry constructs an OCI/AUFS opaque directory whiteout marker
(.wh..wh..opq) inside dir (or at the archive root when dir is empty).
### fn CleanPath(path:string) string
CleanPath normalises an archive member path to a relative forward-slash path
without leading slashes or redundant separators, preserving whiteout names.
### fn PrepareEntries(entries:list:Entry) list:Entry
PrepareEntries normalises paths, synthesises missing parent directories
(mode 0755), deduplicates by path (last entry wins), and sorts entries
lexicographically for deterministic archives.
### fn WriteTar(entries:list:Entry) list:byte, error
WriteTar encodes entries as a deterministic POSIX ustar/PAX archive with
zero timestamps and normalised uid/gid (0/0).
### fn WriteTarWithMtime(entries:list:Entry, mtime:int64) list:byte, error
WriteTarWithMtime encodes entries as a POSIX ustar/PAX archive using mtime
for every member header and normalised uid/gid (0/0).
### fn WriteTarWithOptions(entries:list:Entry, opts:WriteOptions) list:byte, error
WriteTarWithOptions encodes entries as a POSIX ustar/PAX archive according
to opts (mtime, uid/gid, uname/gname, deterministic entry preparation, and
PAX extended headers for long/non-ASCII paths or overflowing numeric fields).
### fn WriteTarFile(path:string, entries:list:Entry) error
WriteTarFile writes a deterministic tar archive directly to path.
### fn Extract(data:list:byte, dest:string) error
Extract safely unpacks a plain ZIP archive into dest, creating dest if it
does not yet exist. Entries that would escape dest, collide with duplicates,
or overwrite existing files are rejected before any files are written.
### fn ExtractFile(zipPath:string, dest:string) error
ExtractFile reads a ZIP archive from zipPath and safely extracts it into dest.
### fn Pack(entries:list:Entry) list:byte, error
Pack builds a plain ZIP archive in memory from a slice of entries.
### fn ArchiveDir(sourceDir:string, destZip:string) error
ArchiveDir walks sourceDir and writes all regular files and directories into
a plain ZIP archive at destZip using relative forward-slash paths.
### fn Parse(data:list:byte) list:Entry, error
Parse reads every entry in a plain ZIP archive using the default
uncompressed output limit (256 MiB).
### fn ParseLimit(data:list:byte, maxUncompressed:int64) list:Entry, error
ParseLimit reads every entry in a plain ZIP archive while bounding total
uncompressed bytes to maxUncompressed.
### fn ReadFile(path:string) list:Entry, error
ReadFile reads a plain ZIP archive from path and parses its entries.
## Methods

### SetComment(ZipWriter, comment:string) error
SetComment sets the archive-level ZIP comment (at most 65535 bytes).
### AddFile(ZipWriter, name:string, data:list:byte) error
AddFile adds a regular file using Deflate (falling back to Store when
Deflate does not reduce size).
### AddStored(ZipWriter, name:string, data:list:byte) error
AddStored adds a regular file without compression (MethodStore).
### AddDir(ZipWriter, name:string) error
AddDir adds a directory entry, appending a trailing '/' if absent.
### AddEntry(ZipWriter, entry:Entry) error
AddEntry adds a configured Entry to the archive.
### Bytes(ZipWriter) list:byte, error
Bytes finalises the Central Directory and End of Central Directory record
and returns the complete ZIP archive bytes.
### WriteFile(ZipWriter, path:string) error
WriteFile finalises the archive and writes it to path.
### IsDir(Entry) bool
IsDir reports whether this entry represents a directory.
### IsFile(Entry) bool
IsFile reports whether this entry represents a regular file.
## Constants

### const MaxArchiveBytes:int64
ar reads and writes regular linker archives. Thin, AIX and z/OS archives are
deliberately unsupported: their members are not self-contained byte streams.
### const MaxMembers:int64
### const FormatGNU:int64
### const FormatDarwin:int64
### const FormatCOFF:int64
### const MethodStore:int64
### const MethodDeflate:int64
## Types

### Member
### Symbol
Symbol associates an exported name with its zero-based regular member.
### Archive
### TarReader
### TarWriter
### Entry
Entry is one member of an archive.
### WriteOptions
WriteOptions controls deterministic header fields and formatting when
encoding tar archives (for example, reproducible OCI image layers).
### ZipWriter
ZipWriter builds a plain ZIP archive in memory.
### Entry
Entry is one member of a ZIP archive.
