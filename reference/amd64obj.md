# amd64obj

## Functions

### fn EncodeCOFF(program:ELFProgram) list:byte, error
EncodeCOFF lays out shared AMD64 items and emits native COFF records.
### fn NopPadRange(data:list:byte, start:int64, count:int64)
NopPadRange writes standard multi-byte NOP instructions into data[start..start+count).
### fn EncodeELF(p:ELFProgram) list:byte, error
EncodeELF emits an AMD64 ELF64 relocatable object directly from typed output.
It consumes p and may release section items before returning an error.
### fn BuildELFObject(p:ELFProgram) elfobj.Object, error
BuildELFObject returns validated native ELF records and preserves p.
### fn BuildObject(p:Program) macho.Object, error
BuildObject relaxes branches, resolves references inside one atom and retains
relocations between independently movable atoms. Inputs remain unchanged.
### fn Instruction(value:amd64.Instruction, reference:Expression) Item
### fn EncodedPC(data:list:byte, offset:int64, reference:Expression) Item
EncodedPC retains a validated encoder's RIP-relative displacement field.
### fn Data(value:list:byte) Item
### fn Label(name:string) Item
### fn Align(exponent:int64) Item
### fn Reserve(size:int64) Item
### fn Address(width:int64, reference:Expression) Item
### fn Encode(p:Program) list:byte, error
Encode generates a native object directly from structured output.
## Constants

### const PLT:int64
### const GOTTPOFF:int64
### const TPOFF:int64
### const DTPOFF:int64
### const GOTRelaxed:int64
### const MaxOutputBytes:int64
### const ItemInstruction:int64
### const ItemData:int64
### const ItemLabel:int64
### const ItemAlign:int64
### const ItemReserve:int64
### const ItemAddress:int64
### const Direct:int64
### const GOT:int64
### const TLVP:int64
## Types

### ELFDeclaration
ELFDeclaration preserves native ELF symbol metadata. Defined declarations
bind their names to labels, with zero input section/value. Other declarations
retain undefined, absolute/common or explicit local section-symbol fields.
### ELFOutputSection
ELFOutputSection carries native ELF attributes with the shared typed items.
### ELFProgram
ELFProgram selects native ELF policy without converting Mach-O metadata.
Sections form independent layout units; interposable symbols keep relocations.
### Expression
Expression names a target plus a signed byte addend, optionally subtracting
a second symbol. Flavour selects explicit target-format reference rules
independently of instruction spelling. Instructions cannot subtract symbols.
### Item
Item is one structured output operation. Instructions carry validated AMD64
operands; address data carries a symbolic expression. Labels/alignment/reserve
are layout operations. No assembly text is parsed or retained.
### OutputSection
OutputSection retains native attributes and an ordered list of operations.
Alignment pads with zero bytes; code producers choose explicit instructions
when another padding policy is required. Zero-fill sections contain only
labels, alignment and reserve operations.
### Program
Program is typed AMD64 output. Section symbols must have zero section/value:
their names bind labels and layout supplies the final values. Other native
symbol kinds and descriptors retain their Mach-O meaning. Undeclared labels
are temporary; they do not create dead-stripping boundaries or nlist entries.
