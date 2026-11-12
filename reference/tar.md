# tar

## Functions

### fn ExtractTar(data:list:byte, dest:string, strip:int64) error
extractTar writes entries under dest with their original modes, creating
symlinks, and strips the given number of leading path components.
### fn ExtractTgz(data:list:byte, dest:string, strip:int64) error
extractTgz gunzips a gzip-compressed tar archive and extracts it.
### fn ParseTar(data:list:byte) list:Entry, error
parseTar reads every entry in a tar archive. GNU long names ('L') and long
link names ('K'), and pax path/linkpath overrides, are folded into the
entry that follows them; pax header entries themselves are consumed and
skipped.
### fn NewTarReader(source:io.Reader) TarReader
NewTarReader creates a bounded streaming tar reader.
### fn NewTarReaderLimit(source:io.Reader, limit:int64) TarReader
NewTarReaderLimit creates a streaming tar reader with an archive-byte limit.
### fn NewTarWriter(destination:io.Writer) TarWriter
NewTarWriter creates a streaming ustar writer.
## Types

### Entry
Entry is one member of an archive.
### TarReader
### TarWriter
