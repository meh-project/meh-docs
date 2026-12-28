# compress

## Functions

### fn Capacity(data:list:byte) int64
### fn Blocks(data:list:byte, w:BitWriter)
### fn QuickMatch(data:list:byte, start:int64, blockEnd:int64, table:list:byte) int64
QuickMatch looks for an exact repeated three-byte sequence in small samples
at the beginning, middle and end of a block. It is only a fast path for
blocks that would otherwise become stored blocks: a miss skips the expensive
hash-chain matcher, while a hit leaves the existing compressor unchanged.
### fn ResetHashTable(table:list:byte)
### fn ResetLongHashTable(table:list:byte)
### fn Block(data:list:byte, start:int64, blockEnd:int64, head:list:byte, prev:list:byte, scratch:DeflateScratch, w:BitWriter, bfinal:int64, lbase:list:int64, lextra:list:int64, dbase:list:int64, dextra:list:int64)
### fn BuildTrees(litFreq:list:int64, distFreq:list:int64, scratch:DeflateScratch) DynTrees
BuildTrees constructs the three Huffman trees for a block from the token
frequencies, including the code-length tree and the length lists (with their
sentinel) used to transmit them.
### fn FixedLitLen(sym:int64) int64
FixedLitLen is the bit length of a symbol's code in the fixed tree.
### fn FixedBits(tokens:list:int64, lbase:list:int64, lextra:list:int64, dbase:list:int64, dextra:list:int64) int64
FixedBits is the exact byte size of the token stream under the fixed trees,
including the block header and end-of-block symbol.
### fn SendTreeBits(blLen:list:int64, clengths:list:int64, maxCode:int64) int64
SendTreeBits counts the bits SendTree would emit for a tree's code lengths,
mirroring its run-length logic exactly.
### fn DynamicBits(tokens:list:int64, t:DynTrees, lbase:list:int64, lextra:list:int64, dbase:list:int64, dextra:list:int64) int64
DynamicBits is the exact byte size of the token stream under the dynamic
trees, including the block header, both transmitted trees and the
end-of-block symbol.
### fn FixedBitsFreq(litFreq:list:int64, distFreq:list:int64, lextra:list:int64, dextra:list:int64) int64
FixedBitsFreq computes the exact fixed-Huffman byte size directly from the
symbol frequency tables in O(316) instead of rescanning every token.
### fn DynamicBitsFreq(litFreq:list:int64, distFreq:list:int64, t:DynTrees, lextra:list:int64, dextra:list:int64) int64
DynamicBitsFreq computes the exact dynamic-Huffman byte size directly from
the symbol frequency tables in O(316) instead of rescanning every token.
### fn EmitDynamicTokens(w:BitWriter, tokens:list:int64, t:DynTrees, lbase:list:int64, lextra:list:int64, dbase:list:int64, dextra:list:int64, bfinal:int64)
EmitDynamicTokens writes the token stream as one dynamic-Huffman block with
the prebuilt trees. The block header is included; the stream is NOT
byte-aligned after the block.
### fn StoredRange(w:BitWriter, data:list:byte, start:int64, blockEnd:int64, bfinal:int64)
StoredRange writes data[start:blockEnd] as stored blocks, splitting ranges
above DEFLATE's 65535-byte limit and aligning each block's length fields.
### fn HuffmanSymbol(symbols:list:byte, index:int64) int64
### fn HuffmanBuildLong(table:list:byte, symbols:list:byte, counts:list:int64) list:byte
Extend the primary table only when long codes exist. Each root prefix gets
a subtable sized for its longest suffix, plus one packed offset/width word.
### fn HuffmanBuildLongWithScratch(table:list:byte, symbols:list:byte, counts:list:int64, widthItems:uint64) list:byte
### fn HuffmanDecodeLong(items:uint64, braddr:uint64) int64
A zero low nibble marks a subtable rather than a decoded symbol. Refill one
byte at a time and test after each byte, so no whole trailer byte is consumed
speculatively. An exhausted input buffer falls back to the checked reader.
### fn HuffmanDecodeFast(haddr:uint64, braddr:uint64) int64
huffmanDecodeFast handles the common table-hit path without passing the
reference-counted reader and tree objects through every decoded symbol. The
class and list offsets mirror the layouts emitted by the compiler: reader
data/position/accumulator/bits are at 8/16/24/32, and the tree table is at
24 with list items at 24. A negative sentinel leaves the reader primed for
Huffman.decode's complete long-code and error handling.
### fn InflateStored(br:BitReader, out:list:byte, limit:int64) error
### fn InflateBitsFast(braddr:uint64, n:int64) int64
InflateBitsFast consumes only the bytes required from the input buffer.
An exhausted buffer leaves the checked reader in charge.
It returns -1 when the checked reader must refill or report truncation.
### fn InflateCopyMatch(outitems:uint64, start:int64, length:int64, distance:int64)
The caller validates distance, output limits and capacity before copying.
### fn InflateCodes(br:BitReader, lit:Huffman, dist:Huffman, out:list:byte, lbase:list:int64, lextra:list:int64, dbase:list:int64, dextra:list:int64, limit:int64) error
InflateCodes runs the literal/length-distance loop for a Huffman-coded
block until the blockEnd-of-block symbol.
### fn InflateCodesWithScratch(br:BitReader, lit:Huffman, dist:Huffman, out:list:byte, lbase:list:int64, lextra:list:int64, dbase:list:int64, dextra:list:int64, limit:int64, litFastBuf:list:byte, distFastBuf:list:byte) error
### fn InflateDynamic(br:BitReader, out:list:byte, limit:int64) error
InflateDynamic reads the code-length trees and the literal/length and
distance code lengths, then runs the block.
### fn InflateDynamicWithWorkspace(br:BitReader, out:list:byte, lbase:list:int64, lextra:list:int64, dbase:list:int64, dextra:list:int64, limit:int64, ws:InflateWorkspace) error
### fn ByteValues() list:byte
### fn LengthBase() list:int64
Length bases and extra bits for length codes 257-285 (RFC 1951 3.2.5).
### fn LengthExtra() list:int64
### fn DistBase() list:int64
### fn DistExtra() list:int64
### fn FixedLitLengths() list:int64
Fixed Huffman code lengths: literals/lengths per RFC 1951 3.2.6.
### fn FixedDistLengths() list:int64
### fn ReadDynamicTrees(br:BitReader) Huffman, Huffman, error
ReadDynamicTrees reads and validates a dynamic DEFLATE block's Huffman trees.
### fn ReadDynamicTreesInto(br:BitReader, ws:InflateWorkspace) error
### fn ReverseN(code:int64, n:int64) int64
ReverseN reverses the low n bits of code. DEFLATE emits Huffman codes most
significant bit first but packs each stream bit least significant bit first,
so a reversed code writes in one bits() call instead of n single-bit ones.
### fn MatchLenRaw(items:uint64, pos:int64, off:int64, limit:int64) int64
matchLen measures the longest copy from off to pos (distance = pos - off),
extending into the future for overlapping distances as the decoder's
run-length copy would.
### fn FixedLit(w:BitWriter, sym:int64)
FixedLit writes the fixed-Huffman code for a literal or length symbol
(RFC 1951 3.2.6): 0-143 and 280-287 use 8 bits, 144-255 use 9, 256-279 use 7.
### fn Downheap(heap:list:int64, freq:list:int64, depth:list:int64, k:int64, heapLen:int64)
Downheap restores the min-heap invariant over tree nodes ordered by
frequency, breaking ties by depth (matching zlib's smaller()).
### fn BuildHuffman(freq:list:int64, elems:int64, maxLen:int64, scratch:DeflateScratch) list:int64, list:int64
BuildHuffman builds a canonical Huffman code from symbol frequencies, capping
code lengths at maxLen (15 for literal/distance trees, 7 for the code-length
tree) with zlib's overflow redistribution. Returns the code length and
bit-reversed code for each symbol.
### fn Deflate(data:list:byte) list:byte
Deflate encodes data as a raw RFC 1951 DEFLATE stream. It does not add a
zlib or gzip wrapper; those framing formats belong to their own modules.
### fn Inflate(data:list:byte) list:byte, error
Inflate decodes one complete raw RFC 1951 stream with the standard output
limit. Trailing bytes and malformed streams are reported as errors.
### fn InflateLimit(data:list:byte, limit:int64) list:byte, error
InflateLimit decodes one complete raw stream and bounds output allocation.
### fn InflateInto(data:list:byte, dst:list:byte) list:byte, error
InflateInto decodes one complete raw RFC 1951 stream, reusing dst's backing
buffer when non-nil and returning the resulting slice.
### fn InflateLimitInto(data:list:byte, dst:list:byte, limit:int64) list:byte, error
InflateLimitInto decodes one complete raw stream into dst and bounds output.
### fn InflateWindowLimit(data:list:byte, limit:int64, window:int64) list:byte, error
InflateWindowLimit also bounds how far a match can refer into prior output.
### fn InflateWindowLimitInto(data:list:byte, dst:list:byte, limit:int64, window:int64) list:byte, error
InflateWindowLimitInto decodes one complete raw stream into dst (reusing its
capacity when non-nil) while bounding both output length and match window.
### fn InflateAt(data:list:byte, start:int64, out:list:byte, limit:int64, fixedLit:Huffman, fixedDist:Huffman) int64, error
InflateAt decodes one raw RFC 1951 stream starting at data[start:], appending
decoded bytes to out up to limit, and returns the byte offset immediately
following the stream.
### fn LengthCodeIndex(length:int64) int64
### fn DistCodeIndex(distance:int64) int64
DistCodeIndex finds the distance code index for a distance.
### fn MatchHashShort(value:int64) int64
### fn MatchHashLong(value:int64) int64
### fn MatchInsert(items:uint64, pos:int64, blockEnd:int64, headItems:uint64, prevItems:uint64)
### fn MatchInsertRange(items:uint64, start:int64, end:int64, blockEnd:int64, headItems:uint64, prevItems:uint64)
Insert every position in [start, end) into the short and long hash tables.
### fn MatchInsertSpan(items:uint64, start:int64, end:int64, blockEnd:int64, headItems:uint64, prevItems:uint64)
Insert an accepted match's interior. For short matches every byte is hashed;
for long matches only boundary and midpoint positions are inserted to avoid
spending O(L) hash updates inside long repetitive runs.
### fn MatchLength(items:uint64, pos:int64, candidate:int64, maxMatch:int64) int64
### fn MatchRange(data:list:byte, start:int64, blockEnd:int64, head:list:byte, prev:list:byte, scratch:DeflateScratch)
MatchRange uses direct four-byte and retained seven-byte candidates, rather
than traversing a hash chain. It keeps lazy selection, repeat distances and
an end-of-match probe from Go's level-6 fast encoder.
### fn EmitFixedTokens(w:BitWriter, tokens:list:int64, lbase:list:int64, lextra:list:int64, dbase:list:int64, dextra:list:int64)
EmitFixedTokens writes the token stream with the fixed Huffman trees.
### fn ScanTree(clengths:list:int64, maxCode:int64) list:int64
ScanTree tallies the frequencies of a tree's code lengths for the code-length
Huffman tree, run-length encoding repeated lengths with symbols 16-18.
clengths carries a sentinel entry (-1) after the last real length.
### fn SendTree(w:BitWriter, blCode:list:int64, blLen:list:int64, clengths:list:int64, maxCode:int64)
SendTree writes a tree's code lengths using the code-length Huffman tree.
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
### fn Deflate(data:list:byte) list:byte
Deflate encodes data as an RFC 1950 zlib stream using raw DEFLATE.
### fn Inflate(data:list:byte) list:byte, error
Inflate decodes one complete RFC 1950 zlib stream.
### fn InflateInto(data:list:byte, dst:list:byte) list:byte, error
InflateInto decodes one complete RFC 1950 zlib stream, reusing dst's backing
buffer when non-nil and returning the resulting slice.
### fn InflateLimit(data:list:byte, limit:int64) list:byte, error
InflateLimit decodes a zlib stream and bounds decompressed output.
### fn InflateLimitInto(data:list:byte, dst:list:byte, limit:int64) list:byte, error
InflateLimitInto decodes a zlib stream into dst (reusing its capacity when
non-nil) and bounds decompressed output.
## Methods

### Bits(BitReader, n:int64) int64
Bits reads and returns the next n bits from the deflate bitstream.
### Error(BitReader) error
Error returns the first bitstream read error encountered, if any.
### InflateInto(Inflater, data:list:byte, dst:list:byte) list:byte, error
### InflateLimitInto(Inflater, data:list:byte, dst:list:byte, limit:int64) list:byte, error
### InflateWindowLimitInto(Inflater, data:list:byte, dst:list:byte, limit:int64, window:int64) list:byte, error
### Bits(BitInput, n:int64) int64
Bits supplies the next decoded bits.
### Error(BitInput) error
Error reports a decoding failure.
### Bits(HuffmanReader, n:int64) int64
Bits consumes and returns the next n bits in the configured order.
### Remaining(HuffmanReader) int64
Remaining returns the number of unread bits for bounded input, or -1
for a streaming reader.
### Align(HuffmanReader)
Align discards buffered bits up to the next byte boundary.
### Error(HuffmanReader) error
Error returns the first input error recorded by the reader.
### Build(HuffmanCodec, lengths:list:int64, allowEmpty:bool, order:int64) error
Build constructs a canonical decoder from one code length per symbol.
### Decode(HuffmanCodec, br:BitInput) int64
Decode consumes one code and returns its symbol, or -1 on malformed or
truncated input. The caller owns format-specific symbol validation.
### InflateInto(Inflater, data:list:byte, dst:list:byte) list:byte, error
### InflateLimitInto(Inflater, data:list:byte, dst:list:byte, limit:int64) list:byte, error
## Constants

### const LSB:int64
Bit order used by the wire format. DEFLATE is least-significant-bit first;
HPACK is most-significant-bit first.
LSB selects least-significant-bit-first input, as used by DEFLATE.
### const MSB:int64
MSB selects most-significant-bit-first input, as used by HPACK.
## Types

### DynTrees
DynTrees holds the dynamic Huffman code tables built from a deflate block
header.
### BitReader
BitReader reads gzip's LSB-first bit stream from a byte slice.
### Huffman
Huffman holds a canonical Huffman code: per-length counts and the symbols
in canonical order, built from a list of code lengths. decode reads one
symbol, returning -1 and setting err on failure or when the bit reader has
already recorded an error.
### InflateState
InflateState is the persistent state for incremental raw DEFLATE decoding.
### InflateWorkspace
### BitWriter
### Inflater
Inflater holds reusable Huffman lookup tables and scratch buffers so callers
can decompress repeated raw DEFLATE streams without per-call table allocations.
### DeflateScratch
DeflateScratch owns the reusable token and frequency buffers for one
compressor. Keeping these lists alive across blocks avoids repeatedly
allocating the same per-block working storage.
### GzipReader
GzipReader reads and decompresses one or more concatenated gzip members.
### GzipWriter
GzipWriter streams compressed bytes as one RFC 1952 gzip member.
### BitInput
BitInput is the small reader contract needed by the canonical decoder.
Format modules may provide their own buffered reader while sharing the
codec and its validation.
### HuffmanReader
HuffmanReader provides bounded slice and streaming access to a bit stream.
Bits returns the next n bits as an integer in stream order: for LSB the
first bit occupies the low end, and for MSB the bits are returned normally.
### HuffmanCodec
HuffmanCodec is a canonical code decoder. It deliberately does not assign
meaning to any symbol, including EOS; those rules belong to the format.
### Inflater
Inflater holds reusable DEFLATE decode tables and scratch buffers so callers
can decompress repeated zlib streams without per-call table allocations.
