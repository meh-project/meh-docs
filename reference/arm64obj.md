# arm64obj

## Functions

### fn EncodeELF(p:ELFProgram) list:byte, error
EncodeELF emits an ARM64 ELF64 relocatable object directly from typed output.
It consumes p and may release section items before returning an error.
### fn BuildELFObject(p:ELFProgram) elfobj.Object, error
BuildELFObject returns validated native ELF records and preserves p.
### fn BuildObject(p:Program) macho.Object, error
BuildObject resolves local references and constructs native relocations. It
never reparses assembly, expands instructions or chooses scratch registers.
Out-of-range branches are reported for the producer's relaxation policy.
### fn FormatSectionDeclaration(symbol:macho.Symbol) string, error
FormatSectionDeclaration formats local, external and weak section binding.
Labels belong to the section formatter. Other native symbol attributes need
their own directives and are rejected by this deliberately limited adapter.
### fn FormatDataSection(section:OutputSection) string, error
FormatDataSection formats regular/debug data, no-dead-strip data or module-init
pointers for an assembly consumer. Symbol declarations remain with the caller.
Instructions, other attributes and control characters are rejected.
### fn FormatELFAssembly(program:ELFProgram) string, error
FormatELFAssembly renders native ELF sections and relocations for an
AArch64 assembler. The typed program remains the object producer.
### fn FormatCodeItem(item:Item, features:int64) string, error
FormatCodeItem formats one instruction or label for a Darwin assembly
consumer. The result has no indentation or trailing newline.
### fn FormatInstruction(item:Item, features:int64) string, error
FormatInstruction formats one typed instruction for a Darwin assembly
consumer. References remain symbolic; layout and relaxation stay with the
consumer. The result has no indentation or trailing newline.
### fn Instruction(value:arm64.Instruction, reference:Expression) Item
### fn Data(value:list:byte) Item
### fn Label(name:string) Item
### fn Align(exponent:int64) Item
### fn Reserve(size:int64) Item
### fn Address(width:int64, reference:Expression) Item
### fn PackELFInstructions(items:list:Item, features:int64) list:Item, error
PackELFInstructions encodes non-symbolic runs in ELF code.
### fn PackInstructions(items:list:Item, features:int64) list:Item, error
PackInstructions encodes consecutive instructions without symbolic
operands, retaining section operations and relocation sites in order.
### fn Encode(p:Program) list:byte, error
Encode generates a native object directly from structured output.
## Constants

### const GOTTPREL:int64
### const TLSDESC:int64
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
a second symbol. Flavour selects direct, GOT or TLVP references independently
of instruction spelling. Instruction expressions cannot contain subtraction.
### Item
Item is one structured output operation. Instructions carry validated ARM64
operands; address data carries a symbolic expression. Labels/alignment/reserve
are layout operations. No assembly text is parsed or retained.
### OutputSection
OutputSection retains native attributes and an ordered list of operations.
Alignment pads with zero bytes; code producers choose explicit instructions
when another padding policy is required. Zero-fill sections contain only
labels, alignment and reserve operations.
### Program
Program is typed ARM64 output. Section symbols must have zero section/value:
their names bind labels and layout supplies the final values. Other native
symbol kinds and descriptors retain their Mach-O meaning. Undeclared labels
are temporary; they do not create dead-stripping boundaries or nlist entries.
