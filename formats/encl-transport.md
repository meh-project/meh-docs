# ENCL 3 compressed transport

An ENBU producer can carry an executable in the COCO transport
representation. Reconstruct and validate the ordinary ENCL executable
before passing it to a loader. Existing ENCL producers and loader
contracts keep their CODE representation.

## Wire layout

Start with a valid chunked ENCL revision 3 image. Replace the top-level
CODE chunk at its existing position with one COCO chunk. The payload is
a little-endian u32 decoded code size followed by one RFC 1950 zlib
stream. The decoded size is positive and divisible by four. The outer
ENCL length covers the complete stored representation.

The COCO header is the usual four-byte ID followed by its little-endian
u32 payload length. An odd stored payload has one zero pad byte outside
the length. All other ENCL chunks retain their bytes and positions
relative to CODE or COCO. The HEAD revision, architecture, flags and ABI
fields retain their existing meanings.

## Reconstruction and identity

Accept exactly one CODE or COCO at the executable level. Bound the
stored input and reconstructed output before allocating or decompressing.
Reject malformed framing, a bad zlib stream, mismatched decoded size
and any failure of ordinary ENCL validation. Replace COCO in place with
a CODE chunk containing the decoded bytes. Recalculate the CODE and
outer lengths.

The mode 2 digest in [ENBU](enbu.md) is SHA-256 of the complete validated
reconstructed executable. It includes the headers, code, data, fixups
and metadata. An ordinary ENCL with CODE is already reconstructed.
Changing a code chunk between CODE and COCO preserves that digest.
A byte-exact ENBU digest still covers the stored representation.

Meh implements this in `object/encl` and exposes the ENBU identity
adapter in `formats/enbu/encl`.
