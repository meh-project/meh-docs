# binary

## Functions

### fn U16LE(data:list:byte, at:int64) int64, error
U16LE reads a checked little-endian 16-bit value.
### fn U16BE(data:list:byte, at:int64) int64, error
U16BE reads a checked big-endian 16-bit value.
### fn U32LE(data:list:byte, at:int64) int64, error
U32LE reads a checked little-endian 32-bit value.
### fn U32BE(data:list:byte, at:int64) int64, error
U32BE reads a checked big-endian 32-bit value.
### fn PutU16LE(data:list:byte, at:int64, value:int64) error
PutU16LE writes a checked little-endian 16-bit value.
### fn PutU16BE(data:list:byte, at:int64, value:int64) error
PutU16BE writes a checked big-endian 16-bit value.
### fn PutU32LE(data:list:byte, at:int64, value:int64) error
PutU32LE writes a checked little-endian 32-bit value.
### fn PutU32BE(data:list:byte, at:int64, value:int64) error
PutU32BE writes a checked big-endian 32-bit value.
### fn Hex(data:list:byte) string
Hex returns lowercase hexadecimal, preserving leading zero bytes.
### fn Equal(a:list:byte, b:list:byte) bool
Equal reports ordinary byte-for-byte equality.
### fn Compare(a:list:byte, b:list:byte) int64
Compare compares byte slices lexicographically and returns -1, 0 or 1.
### fn Clone(data:list:byte) list:byte
Clone returns an independent copy of data.
### fn Concat(a:list:byte, b:list:byte) list:byte
Concat returns a fresh slice containing a followed by b. An overflowing
length request is rejected with an empty slice.
### fn Join(parts:list:list:byte, separator:list:byte) list:byte
Join returns the parts separated by separator. The result is always a
fresh slice, including when there are no parts.
### fn Index(data:list:byte, needle:list:byte) int64
Index returns the first byte offset of needle in data, or -1. An empty
needle matches at offset zero.
### fn Contains(data:list:byte, needle:list:byte) bool
Contains reports whether needle occurs in data.
### fn HasPrefix(data:list:byte, prefix:list:byte) bool
HasPrefix reports whether data starts with prefix.
### fn HasSuffix(data:list:byte, suffix:list:byte) bool
HasSuffix reports whether data ends with suffix.
### fn Repeat(data:list:byte, count:int64) list:byte
Repeat returns count copies of data in a fresh slice. Negative counts and
overflowing length requests are rejected with an empty slice.
### fn ToString(data:list:byte) string
ToString converts the complete byte slice to a string, retaining binary
zero bytes as part of the value.
### fn FromString(value:string) list:byte
FromString returns an independent byte slice containing value's UTF-8
bytes.
## Methods

### Error(Cursor) error
Error returns the first error recorded by the cursor.
### Position(Cursor) int64
Position returns the current byte offset.
### Remaining(Cursor) int64
Remaining returns the number of bytes available to read or write.
### Seek(Cursor, position:int64) error
Seek moves to an absolute byte offset. The offset may equal the end of
the buffer, which is useful when laying out an empty trailing field.
### Skip(Cursor, count:int64) error
Skip advances by count bytes without copying data. Negative counts and
runs past the bounded buffer record a layout error.
### Align(Cursor, alignment:int64) error
Align advances to the next multiple of alignment. This makes packed
binary layouts explicit without exposing raw pointers or unchecked math.
### ReadByte(Cursor) int64, error
ReadByte reads one byte, failing safely at the end of the buffer.
### ReadBytes(Cursor, count:int64) list:byte, error
ReadBytes copies count bytes, failing if the bounded region is too short.
### WriteByte(Cursor, value:int64) error
WriteByte writes one low-byte value within the bounded region.
### WriteBytes(Cursor, value:list:byte) error
WriteBytes writes a complete byte slice within the bounded region.
### ReadU16LE(Cursor) int64, error
ReadU16LE reads an unsigned little-endian 16-bit value.
### ReadU16BE(Cursor) int64, error
ReadU16BE reads an unsigned big-endian 16-bit value.
### ReadU32LE(Cursor) int64, error
ReadU32LE reads an unsigned little-endian 32-bit value.
### ReadU32BE(Cursor) int64, error
ReadU32BE reads an unsigned big-endian 32-bit value.
## Types

### Cursor
