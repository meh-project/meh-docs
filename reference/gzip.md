# gzip

## Functions

### fn Gzip(data:list:byte) list:byte
Gzip compresses data as one deterministic gzip member.
### fn Gunzip(data:list:byte) list:byte, error
Gunzip decompresses gzip members and checks their headers and trailers.
### fn NewReader(source:io.Reader) GzipReader
NewReader provides a standard-library operation.
### fn NewReaderLimit(source:io.Reader, limit:int64) GzipReader, error
NewReaderLimit provides a standard-library operation.
### fn NewWriter(destination:io.Writer) GzipWriter
NewWriter provides a standard-library operation.
## Methods

### Bits(BitReader, n:int64) int64
### Error(BitReader) error
## Types

### DynTrees
### BitReader
BitReader preserves the gzip API while delegating to deflate.BitReader.
### Huffman
Huffman preserves the gzip API while delegating to deflate.Huffman.
### GzipInflateState
GzipInflateState is the persistent state for one raw DEFLATE member.
### GzipInflateTrees
GzipInflateTrees describes a standard-library data type.
GzipInflateTrees preserves the public pair of gzip Huffman trees.
### BitWriter
BitWriter preserves the gzip API while delegating to deflate.BitWriter.
### GzipReader
GzipReader describes a standard-library data type.
### GzipWriter
GzipWriter describes a standard-library data type.
### DeflateScratch
DeflateScratch preserves the gzip API while delegating to deflate.DeflateScratch.
