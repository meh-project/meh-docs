# gzip

## Functions

### fn Gzip(data:list:byte) list:byte
gzip compresses data into a gzip stream (RFC 1952) with a zeroed header
and the CRC-32 and ISIZE trailer.
### fn NewReader(source:io.Reader) GzipReader
NewReader provides a standard-library operation.
### fn NewReaderLimit(source:io.Reader, limit:int64) GzipReader, error
NewReaderLimit provides a standard-library operation.
### fn NewWriter(destination:io.Writer) GzipWriter
NewWriter provides a standard-library operation.
### fn Gunzip(data:list:byte) list:byte, error
Gunzip decompresses a concatenated gzip stream, verifying every member.
## Methods

### Bits(BitReader, n:int64) int64
Bits provides a standard-library operation.
### Error(BitReader) error
Error provides a standard-library operation.
## Types

### DynTrees
DynTrees holds the dynamic Huffman code tables built from a deflate block
header.
### GzipInflateState
GzipInflateState is the persistent state for one raw DEFLATE member.
### GzipInflateTrees
GzipInflateTrees describes a standard-library data type.
### DeflateScratch
DeflateScratch owns the reusable token and frequency buffers for one
compressor. Keeping these lists alive across blocks avoids repeatedly
allocating the same per-block working storage.
### GzipReader
GzipReader describes a standard-library data type.
### GzipWriter
GzipWriter describes a standard-library data type.
### BitWriter
BitWriter writes gzip's LSB-first bit stream into an output buffer.
### BitReader
BitReader reads gzip's LSB-first bit stream from a byte slice.
### Huffman
Huffman holds a canonical Huffman code: per-length counts and the symbols
in canonical order, built from a list of code lengths. decode reads one
symbol, returning -1 and setting err on failure or when the bit reader has
already recorded an error.

## Engine compatibility

The public bit reader, bit writer, Huffman and scratch types delegate to the
shared `deflate` engine. Gzip streaming retains its framing state machine,
checksums, concatenated-member handling and terminal-error timing.
