# uuid

## Functions

### fn Nil() UUID
Nil returns the all-zero nil UUID.
### fn Parse(text:string) UUID, error
Parse accepts canonical hyphenated UUID text with either hexadecimal case.
Braced and unhyphenated forms are rejected to preserve one textual form.
### fn New() UUID, error
New returns a cryptographically random version-4 UUID with RFC variant
bits. Randomness failures are returned to the caller unchanged.
### fn NewV4() UUID, error
NewV4 returns a cryptographically random version-4 UUID with RFC variant
bits. Randomness failures are returned to the caller unchanged.
### fn NewV7() UUID, error
NewV7 returns a time-ordered RFC 9562 version-7 UUID. Its first six octets
encode the Unix timestamp in milliseconds; the remaining bits are drawn
from the operating system CSPRNG.
### fn FromBytes(data:list:byte) UUID, error
FromBytes constructs a UUID from exactly sixteen octets. The returned UUID
owns fixed fields rather than retaining the caller's slice.
## Methods

### String(UUID) string
String provides a standard-library operation.
### Equal(UUID, other:UUID) bool
Equal provides a standard-library operation.
### Bytes(UUID) list:byte
Bytes provides a standard-library operation.
### Version(UUID) int64
Version returns the raw four-bit UUID version field.
### Variant(UUID) int64
Variant returns the RFC UUID variant bits. RFC 4122 and RFC 9562 UUIDs
return 2.
### IsNil(UUID) bool
IsNil reports whether this UUID is the all-zero nil UUID.
## Types

### UUID
UUID is an RFC 4122 identifier held as sixteen validated octets. Keeping
the value in fixed fields avoids making the public type depend on list or
string ownership details in the compiler runtime.
