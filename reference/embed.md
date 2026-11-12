# embed

## Functions

### fn Open(path:string) os.File, error
Open opens an embedded file for reading.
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
