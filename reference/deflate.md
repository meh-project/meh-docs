# deflate

## Functions

### fn CrcTable() list:int64
CrcTable builds the standard CRC-32 table (polynomial 0xEDB88320).
### fn Crc32(data:list:byte) int64
Crc32 computes the CRC-32 checksum of data.
### fn Crc32Range(data:list:byte, start:int64, count:int64) int64
Crc32Range computes CRC-32 over a byte-list range without taking a slice.
Byte-list slices are copies in Meh, so keeping the range in the existing
list avoids a second full output allocation during dfdeflateGunzip verification.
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
### fn Gzip(data:list:byte) list:byte
Gzip encodes data as an RFC 1952 gzip stream.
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
### fn Gunzip(data:list:byte) list:byte, error
Gunzip decodes a concatenated RFC 1952 gzip stream.
### fn GunzipLimit(data:list:byte, limit:int64) list:byte, error
GunzipLimit decodes concatenated gzip members with an exact output limit.
### fn HuffmanSymbol(symbols:list:byte, index:int64) int64
### fn HuffmanBuildLong(table:list:byte, symbols:list:byte, counts:list:int64) list:byte
Extend the primary table only when long codes exist. Each root prefix gets
a subtable sized for its longest suffix, plus one packed offset/width word.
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
### fn InflateDynamic(br:BitReader, out:list:byte, limit:int64) error
InflateDynamic reads the code-length trees and the literal/length and
distance code lengths, then runs the block.
### fn InflateDynamicWithTables(br:BitReader, out:list:byte, lbase:list:int64, lextra:list:int64, dbase:list:int64, dextra:list:int64, limit:int64) error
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
### fn InflateWindowLimit(data:list:byte, limit:int64, window:int64) list:byte, error
InflateWindowLimit also bounds how far a match can refer into prior output.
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
## Methods

### Bits(BitReader, n:int64) int64
Bits provides a standard-library operation.
### Error(BitReader) error
Error provides a standard-library operation.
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
### BitWriter
### DeflateScratch
DeflateScratch owns the reusable token and frequency buffers for one
compressor. Keeping these lists alive across blocks avoids repeatedly
allocating the same per-block working storage.
