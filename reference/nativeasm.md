# nativeasm

## Functions

### fn AssembleAMD64(path:string, text:string, apple:bool, minOS:int64) list:byte, error
AssembleAMD64 assembles hosted AT&T AMD64 source into an ELF64 or Mach-O relocatable
object. It reports unsupported source constructs at their original line.
### fn AssembleAMD64WithDefines(path:string, text:string, apple:bool, minOS:int64, defines:list:string) list:byte, error
AssembleAMD64WithDefines assembles hosted AT&T AMD64 source with preprocessor defines.
### fn AssembleAMD64COFF(path:string, text:string, defines:list:string) list:byte, error
AssembleAMD64COFF assembles AMD64 source into a Windows COFF object.
### fn AssembleAMD64Inputs(path:string, text:string, apple:bool, coff:bool, minOS:int64, defines:list:string, includes:AssemblyInputs) list:byte, error
### fn AssembleARM64(path:string, text:string, apple:bool, minOS:int64) list:byte, error
AssembleARM64 assembles AArch64 source into an ELF64 or Mach-O relocatable
object. It reports unsupported source constructs at their original line.
### fn AssembleARM64ForCPU(path:string, text:string, apple:bool, minOS:int64, cpu:string) list:byte, error
AssembleARM64ForCPU applies the selected CPU profile while parsing source.
### fn AssembleARM64ForCPUWithDefines(path:string, text:string, apple:bool, minOS:int64, cpu:string, defines:list:string) list:byte, error
AssembleARM64ForCPUWithDefines applies the selected CPU profile and preprocessor defines.
### fn AssembleARM64ForCPUWithIncludes(path:string, text:string, apple:bool, minOS:int64, cpu:string, defines:list:string, directories:list:string) list:byte, error
AssembleARM64ForCPUWithIncludes also searches the given directories for
preprocessor headers in .S files.
### fn AssembleARM64Inputs(path:string, text:string, apple:bool, minOS:int64, cpu:string, defines:list:string, includes:AssemblyInputs) list:byte, error
### fn StandaloneSource(path:string, text:string, amd64:bool, apple:bool) bool
StandaloneSource checks expanded directives without opening any include.
Callers use this for lowercase .s input to the built-in assembler.
## Types

### AssemblyInputs
AssemblyInputs holds the exact include contents consumed by one assembly.
