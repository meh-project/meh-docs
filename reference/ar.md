# ar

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
