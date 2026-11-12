# fs

## Functions

### fn Match(pattern:string, name:string) bool, error
Match reports whether name matches one path component pattern. '*' and '?'
never match '/', and bracket classes support ranges and leading '!'.
### fn Glob(pattern:string) list:string, error
Glob expands a slash-separated pattern deterministically. It intentionally
has no recursive '**' extension; shell expansion policy stays outside fs.
## Methods

### ReadFile(FileSystem, path:string) string, error
ReadFile returns the contents of the file at path, or an error when it
cannot be read.
### AddFile(MemoryFS, path:string, contents:string)
AddFile stores contents under path, keeping insertion order.
### ReadFile(MemoryFS, path:string) string, error
ReadFile returns the contents stored under path, or an error when absent.
### Open(MemoryFS, path:string) MemoryFile, error
Open returns a MemoryFile over the contents stored under path.
### ReadFile(DirectoryFS, path:string) string, error
ReadFile returns the contents of root-joined path via the os package.
## Types

### FileSystem
FileSystem is the read-only file source both stores implement.
### MemoryFile
MemoryFile is an in-memory reader over an embedded asset.
### MemoryFS
MemoryFS is a deterministic in-memory file store for generated assets.
### DirectoryFS
DirectoryFS is an on-disk adapter reading files under a root directory.
