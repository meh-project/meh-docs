# embed

## Functions

### fn Open(path:string) File, error
Open opens an embedded file for reading without touching the host disk.
### fn ReadFile(path:string) string, error
ReadFile reads an embedded file as text without touching the host disk.
### fn Readfile(path:string) string, error
Readfile reads an embedded file as text.
### fn ReadfileBytes(path:string) list:byte, error
ReadfileBytes reads an embedded file without a text conversion.
### fn Exists(path:string) bool
Exists reports whether path is an embedded regular file.
### fn Isdir(path:string) bool
Isdir reports whether path is an embedded directory.
### fn Readdir(path:string) list:string, error
Readdir returns the immediate embedded children of path in lexical order.
### fn FS() EmbeddedFS
FS returns an fs.FileSystem view over compiled @embed assets only.
### fn Overlay(dir:string) FallbackFS
Overlay creates an opt-in host-first FallbackFS rooted at dir.
## Methods

### Close(File) error
### Name(File) string
### ReadFile(EmbeddedFS, path:string) string, error
### ReadFileBytes(EmbeddedFS, path:string) list:byte, error
### Open(EmbeddedFS, path:string) File, error
### Exists(EmbeddedFS, path:string) bool
### Isdir(EmbeddedFS, path:string) bool
### Readdir(EmbeddedFS, path:string) list:string, error
### Source(FallbackFS, path:string) string
Source reports whether path resolves to "host", "embedded", or "missing".
### ReadFile(FallbackFS, path:string) string, error
### ReadFileBytes(FallbackFS, path:string) list:byte, error
### Open(FallbackFS, path:string) io.Reader, error
## Types

### File
File is a read-only in-memory reader over an embedded asset, matching
os.File ergonomics and satisfying io.Reader.
### EmbeddedFS
EmbeddedFS exposes compiled @embed assets as an fs.FileSystem.
### FallbackFS
FallbackFS checks a host directory first and falls back to compiled @embed
assets only when the caller explicitly opts in. Implements fs.FileSystem.
