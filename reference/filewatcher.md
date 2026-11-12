# filewatcher

## Functions

### fn New() Watcher, error
New creates a watcher using the native Unix notification backend.
## Methods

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

### Event
Event describes one change observed by a Watcher.
### Watcher
Watcher observes registered paths without recursing into directories.
