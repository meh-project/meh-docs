# tar

## Functions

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
## Types

### TarReader
### TarWriter
### Entry
Entry is one member of an archive.
