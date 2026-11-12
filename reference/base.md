# base

## Functions

### fn Validate(alphabet:string) error
Validate checks that alphabet is a usable byte alphabet.
### fn Encode(value:uint64, alphabet:string) string, error
Encode converts value to an alphabetic representation. Zero is encoded as
the first alphabet symbol. An invalid alphabet returns an error.
### fn Decode(text:string, alphabet:string) uint64, error
Decode converts an alphabetic representation to an unsigned integer.
Matching is case-sensitive except when using DecodeDomain.
### fn DecodeDomain(text:string) uint64, error
DecodeDomain decodes a DomainSafe value with DNS-style case folding.
### fn EncodeDomain(value:uint64) string, error
EncodeDomain encodes value using the DomainSafe alphabet.
### fn DecodePath(text:string) uint64, error
DecodePath decodes a PathSafe value. Reserved URI characters remain literal
and are not percent-decoded by this function.
### fn EncodePath(value:uint64) string, error
EncodePath encodes value using the PathSafe alphabet.
## Constants

### const DomainSafe:string
DomainSafe is the case-insensitive alphabet suitable for domain-like
identifiers: letters, decimal digits, hyphen and dot.
### const PathSafe:string
PathSafe is the RFC 3986 character set: unreserved characters followed by
reserved characters. It has radix 84; callers should still treat reserved
characters according to their URI context.
