# zlib

## Functions

### fn Deflate(data:list:byte) list:byte
Deflate encodes data as an RFC 1950 zlib stream using raw DEFLATE.
### fn Inflate(data:list:byte) list:byte, error
Inflate decodes one complete RFC 1950 zlib stream.
### fn InflateLimit(data:list:byte, limit:int64) list:byte, error
InflateLimit decodes a zlib stream and bounds decompressed output.
