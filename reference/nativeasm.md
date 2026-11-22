# nativeasm

## Functions

### fn AssembleARM64(path:string, text:string, apple:bool, minOS:int64) list:byte, error
AssembleARM64 assembles AArch64 source into an ELF64 or Mach-O relocatable
object. It reports unsupported source constructs at their original line.
### fn AssembleAMD64(path:string, text:string, apple:bool, minOS:int64) list:byte, error
AssembleAMD64 assembles hosted AT&T AMD64 source into an ELF64 or Mach-O relocatable
object. It reports unsupported source constructs at their original line.
