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
parseTar reads every entry in a tar archive. GNU long names ('L') and long
link names ('K'), and pax path/linkpath overrides, are folded into the
entry that follows them; pax header entries themselves are consumed and
skipped.
## Constants

### const MaxArchiveBytes:int64
ar reads and writes regular linker archives. Thin, AIX and z/OS archives are
deliberately unsupported: their members are not self-contained byte streams.
### const MaxMembers:int64
### const FormatGNU:int64
### const FormatDarwin:int64
### const FormatCOFF:int64
## Types

### Member
### Symbol
Symbol associates an exported name with its zero-based regular member.
### Archive
### TarReader
### TarWriter
### Entry
Entry is one member of an archive.
