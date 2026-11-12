# darwinlink

## Functions

### fn SplitFlags(value:string) list:string, error
SplitFlags splits declarative linker flags into argv, retaining quoted spaces
and empty arguments. Backslash escapes the next byte outside single quotes.
No shell expansion, substitution or comment processing takes place.
### fn VersionNumber(value:string) int64, error
VersionNumber validates a Mach-O major[.minor[.patch]] version and returns
its ordered packed value. Components fit the native 16/8/8-bit fields.
### fn Arguments(description:Description) list:string, error
Arguments renders the native macOS ARM64 linker dialect for an executable
or dylib. Input/library/framework/rpath order belongs to the producer.
### fn OptionOperands(option:string) int64
OptionOperands reports the following operands consumed by a raw Darwin linker
option, allowing consumers to preserve metadata when it resembles an input.
### fn DirectFlags(values:list:string) list:string, error
DirectFlags translates compiler-driver forwarding into Apple linker argv.
Order and operand boundaries are retained; unknown native options pass to the
selected linker. Unsupported compiler-only options fail instead of vanishing.
## Constants

### const Executable:int64
### const Dylib:int64
## Types

### Description
Description holds common native Darwin link metadata and ordered arguments.
Arguments are already direct-linker operands; translate user driver forms
separately with DirectFlags. No tool, filesystem or environment is consulted.
