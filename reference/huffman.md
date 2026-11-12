# huffman

## Methods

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
## Constants

### const LSB:int64
Bit order used by the wire format. DEFLATE is least-significant-bit first;
HPACK is most-significant-bit first.
LSB selects least-significant-bit-first input, as used by DEFLATE.
### const MSB:int64
MSB selects most-significant-bit-first input, as used by HPACK.
## Types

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
