# pelink

## Functions

### fn ValidDefaultLibraryReference(name:string) bool
ValidDefaultLibraryReference accepts names and ordinary Windows paths.
### fn DLLImportName(inputs:list:Input, outputName:string) string, error
DLLImportName returns the module name used for imports.
### fn ImageImportName(inputs:list:Input, outputName:string, dll:bool) string, error
ImageImportName returns the module name encoded in the image's import library.
### fn SplitArguments(data:list:byte) list:string, error
SplitArguments tokenises a Windows linker argument string or COFF directive section.
### fn LibraryPaths(paths:list:string) list:string
LibraryPaths appends directories selected by the Windows toolchain.
### fn FindDefaultLibrary(name:string, paths:list:string) pelink.Input, error
FindDefaultLibrary resolves a COFF library reference using the configured directories.
### fn ReplayDefaultLibrary(name:string, paths:list:string) pelink.Input, error
ReplayDefaultLibrary confines path-qualified cache lookups to their search roots.
### fn LocateDefaultLibrary(name:string, paths:list:string) string, error
LocateDefaultLibrary finds the canonical archive path without reading its contents.
### fn ReplayDefaultLibraryPath(name:string, paths:list:string) string, error
### fn ImportLibrary(dll:string, names:list:string) list:byte, error
ImportLibrary builds a COFF archive of short, named code import objects.
### fn Link(inputs:list:Input, options:Options) list:byte, error
Link builds a PE32+ executable or DLL from AMD64 COFF objects, archives and resource files.
### fn LinkWithImportLibrary(inputs:list:Input, options:Options) list:byte, list:byte, error
LinkWithImportLibrary builds an image and its matching COFF import library.
## Methods

### IsArchive(Input) bool
## Constants

### const MaxInputBytes:int64
## Types

### Input
### Options
