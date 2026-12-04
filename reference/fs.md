# fs

## Functions

### fn Match(pattern:string, name:string) bool, error
Match reports whether name matches one path component pattern. '*' and '?'
never match '/', and bracket classes support ranges and leading '!'.
### fn Glob(pattern:string) list:string, error
Glob expands a slash-separated pattern deterministically. It intentionally
has no recursive '**' extension; shell expansion policy stays outside fs.
### fn New() Watcher, error
New creates a watcher using the platform's notification backend.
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
### Add(Watcher, path:string) error
Add registers an existing file or directory. The path is normalised
lexically with os.AbsPath, which the native backend stores verbatim, so
event paths match paths the caller builds with os.AbsPath.
### Remove(Watcher, path:string) error
Remove unregisters a previously registered path.
### Next(Watcher, timeoutMs:int64) Event, error
Next returns the next event, or nil, nil when timeoutMs expires. Zero
polls, -1 waits indefinitely, and positive values are milliseconds.
Returned events own their paths and remain valid after subsequent polls
or Close. Serialise calls on each Watcher.
### Close(Watcher) error
Close releases native resources. A second call reports that the watcher
is already closed; all other calls on a closed watcher do the same.
## Constants

### const Created:int64
### const Removed:int64
### const Modified:int64
### const Renamed:int64
### const Overflow:int64
## Types

### FileSystem
FileSystem is the read-only file source both stores implement.
### MemoryFile
MemoryFile is an in-memory reader over an embedded asset.
### MemoryFS
MemoryFS is a deterministic in-memory file store for generated assets.
### DirectoryFS
DirectoryFS is an on-disk adapter reading files under a root directory.
### Event
Event describes one change observed by a Watcher.
### Watcher
Watcher observes registered paths without recursing into directories.
