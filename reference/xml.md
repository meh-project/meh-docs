# xml

## Functions

### fn DefaultLimits() Limits
DefaultLimits returns the parser's conservative network-safe defaults.
### fn NewDecoder(data:list:byte) Decoder, error
NewDecoder creates a bounded XML tokenizer over data.
### fn NewReader(reader:io.Reader, limit:int64) Decoder, error
NewReader buffers a reader under limit and creates a Decoder over it.
### fn Parse(data:list:byte) list:Token, error
Parse tokenises one complete XML document and returns its events.
### fn ParseReader(reader:io.Reader, limit:int64) list:Token, error
ParseReader tokenises a bounded reader.
## Methods

### SetLimits(Decoder, limits:Limits) error
SetLimits replaces the decoder limits before parsing starts.
### Next(Decoder) Token, error
Next returns the next structural event. EndOfInput with a nil error is
returned once the complete document has been consumed and on every
subsequent call.
## Types

### TokenKind
TokenKind identifies the structural events returned by Decoder.Next.
### Name
Name is an XML name split into its source prefix, local part and resolved
namespace URI. A name without a prefix has an empty prefix.
### Attribute
Attribute is one decoded XML attribute. Namespace declarations are reported
with an empty prefix and the raw qualified name in local.
### Token
Token is one XML parser event. StartElement tokens carry attributes and
EndElement tokens carry the matching name. Character data, comments and
processing-instruction data are stored in data; PI target is in target.
### Limits
Limits bounds parser work. Zero values select the safe defaults.
### Decoder
Decoder is a bounded, forward-only XML tokenizer. It intentionally has no
universal DOM: callers can consume tokens incrementally and retain only the
structures their format needs.
