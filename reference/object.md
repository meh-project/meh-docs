# object

## Functions

### fn Parse(data:list:byte) Object, error
Parse inspects an encoded object or image with the default input limit.
### fn ParseLimit(data:list:byte, limit:int64) Object, error
ParseLimit bounds encoded input. Malformed input returns no partial object.
### fn ParseReader(source:io.Reader) Object, error
ParseReader reads bounded input to EOF, then inspects it.
### fn ParseReaderLimit(source:io.Reader, limit:int64) Object, error
ParseReaderLimit rejects streams larger than limit bytes.
## Constants

### const FormatELF:int64
Format constants identify the file container. Fat containers expose slices.
### const FormatMachO:int64
### const FormatFatMachO:int64
### const FormatCOFF:int64
### const FormatPE:int64
### const KindUnknown:int64
Kind constants normalise native section and symbol classifications.
### const KindText:int64
### const KindData:int64
### const KindBSS:int64
### const KindAbsolute:int64
### const KindCommon:int64
### const KindUndefined:int64
### const KindFile:int64
### const KindSection:int64
### const MaxObjectBytes:int64
MaxObjectBytes bounds encoded input and retained symbol-name bytes by default.
## Types

### Symbol
Symbol preserves the encoded name, without platform prefix normalisation.
Size is zero when the input format does not supply a size. Values retain
all 64 bits; PE exports use RVAs and COFF objects use section offsets.
Dyld trie values retain their encoded image-relative offsets. PE ordinal
imports and unnamed exports use "#<ordinal>" because the image supplies no encoded name.
External means linker-visible binding, not a dynamic-library export.
### Object
Object holds symbols in table order, including duplicate names. A fat
container has no combined symbols: each slice is a separate Object.
