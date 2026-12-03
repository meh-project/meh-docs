# gzip

## Functions

### fn Gzip(data:list:byte) list:byte
Gzip compresses data as one deterministic RFC 1952 gzip member.
### fn Gunzip(data:list:byte) list:byte, error
Gunzip decompresses a concatenated gzip stream (RFC 1952), verifying each
member's header, CRC-32, and ISIZE trailer.
### fn GunzipLimit(data:list:byte, limit:int64) list:byte, error
GunzipLimit decompresses a concatenated gzip stream (RFC 1952), enforcing
limit on the complete uncompressed result.
### fn NewReader(source:io.Reader) GzipReader
NewReader creates a streaming gzip reader with the default output limit.
### fn NewReaderLimit(source:io.Reader, limit:int64) GzipReader, error
NewReaderLimit creates a streaming gzip reader bounded to limit bytes.
### fn NewWriter(destination:io.Writer) GzipWriter
NewWriter creates a streaming gzip writer targeting destination.
## Types

### GzipReader
GzipReader reads and decompresses one or more concatenated gzip members.
### GzipWriter
GzipWriter streams compressed bytes as one RFC 1952 gzip member.
