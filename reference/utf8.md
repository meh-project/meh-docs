# utf8

## Functions

### fn DecodeRune(data:list:byte, offset:int64) int64, int64, error
DecodeRune decodes the rune at offset and rejects malformed UTF-8.
### fn EncodeRune(r:rune) list:byte, error
EncodeRune returns the canonical UTF-8 encoding of r.
### fn Valid(data:list:byte) bool
Valid reports whether data contains only canonical UTF-8.
### fn RuneCount(data:list:byte) int64
RuneCount counts validated UTF-8 code points in data, or returns -1.
### fn DecodeRune(address:uint64, count:int64) int64, int64
DecodeRune reads one UTF-8 scalar from a caller-owned readable range.
A zero width indicates invalid or truncated UTF-8.
