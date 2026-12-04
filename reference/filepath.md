# filepath

## Functions

### fn HomeDir() string, error
HomeDir resolves the current user's home directory.
### fn TempDir() string
TempDir returns the default directory to use for temporary files.
### fn ConfigDir() string, error
ConfigDir resolves the user's configuration base directory without creating it.
On Unix-likes and macOS, XDG_CONFIG_HOME overrides the default when set to an
absolute path; otherwise Unix-likes use ~/.config, macOS uses
~/Library/Application Support, and Windows uses %APPDATA%.
### fn CacheDir() string, error
CacheDir resolves the user's cache base directory without creating it.
On Unix-likes and macOS, XDG_CACHE_HOME overrides the default when set to an
absolute path; otherwise Unix-likes use ~/.cache, macOS uses ~/Library/Caches,
and Windows uses %LOCALAPPDATA%.
### fn DataDir() string, error
DataDir resolves the user's data base directory without creating it.
On Unix-likes and macOS, XDG_DATA_HOME overrides the default when set to an
absolute path; otherwise Unix-likes use ~/.local/share, macOS uses
~/Library/Application Support, and Windows uses %LOCALAPPDATA%.
### fn StateDir() string, error
StateDir resolves the user's persistent state base directory without creating it.
On Unix-likes and macOS, XDG_STATE_HOME overrides the default when set to an
absolute path; otherwise Unix-likes use ~/.local/state, macOS uses
~/Library/Application Support, and Windows uses %LOCALAPPDATA%.
### fn XDGConfigDir() string, error
XDGConfigDir resolves the user's configuration directory using XDG defaults
(~/.config) on both Unix-likes and macOS, and falls back to ConfigDir on Windows.
### fn XDGCacheDir() string, error
XDGCacheDir resolves the user's cache directory using XDG defaults
(~/.cache) on both Unix-likes and macOS, and falls back to CacheDir on Windows.
### fn XDGDataDir() string, error
XDGDataDir resolves the user's data directory using XDG defaults
(~/.local/share) on both Unix-likes and macOS, and falls back to DataDir on Windows.
### fn XDGStateDir() string, error
XDGStateDir resolves the user's state directory using XDG defaults
(~/.local/state) on both Unix-likes and macOS, and falls back to StateDir on Windows.
### fn ConfigDirs() list:string, error
ConfigDirs returns preference-ordered configuration search directories,
starting with ConfigDir followed by system-wide configuration directories
(XDG_CONFIG_DIRS on Unix-likes, /Library/Application Support on macOS,
%PROGRAMDATA% on Windows).
### fn DataDirs() list:string, error
DataDirs returns preference-ordered data search directories, starting with
DataDir followed by system-wide data directories (XDG_DATA_DIRS on Unix-likes,
/Library/Application Support on macOS, %PROGRAMDATA% on Windows).
### fn RuntimeDir() string, error
RuntimeDir resolves the user's runtime directory for sockets and ephemeral files.
On Unix-likes this requires XDG_RUNTIME_DIR to be set to an absolute path.
On macOS and Windows it honours XDG_RUNTIME_DIR when set and otherwise returns TempDir().
### fn ConfigPath(app:string, name:string) string, error
ConfigPath returns a path inside ConfigDir() scoped to app and optional relative name.
### fn CachePath(app:string, name:string) string, error
CachePath returns a path inside CacheDir() scoped to app and optional relative name.
### fn DataPath(app:string, name:string) string, error
DataPath returns a path inside DataDir() scoped to app and optional relative name.
### fn StatePath(app:string, name:string) string, error
StatePath returns a path inside StateDir() scoped to app and optional relative name.
### fn Separator() string
Separator returns the platform path separator ("/" on Unix, "\\" on Windows).
### fn ListSeparator() string
ListSeparator returns the platform path list separator (":" on Unix, ";" on Windows).
### fn Clean(path:string) string
Clean returns the shortest lexical equivalent of path.
### fn Join(parts:list:string) string
Join joins any number of path elements into a single cleaned path.
Empty elements are ignored; if all elements are empty, Join returns "".
### fn Join2(a:string, b:string) string
Join2 joins two path elements into a single cleaned path.
### fn Split(path:string) string, string
Split splits path immediately following the final separator into directory
and file components whose concatenation equals path.
### fn Dir(path:string) string
Dir returns all but the last element of path.
### fn Base(path:string) string
Base returns the last element of path.
### fn Ext(path:string) string
Ext returns the file name extension used by path, including the leading dot,
or "" if there is none.
### fn Stem(path:string) string
Stem returns the base name of path without its final extension.
### fn IsAbs(path:string) bool
IsAbs reports whether path is absolute.
### fn Abs(path:string) string, error
Abs returns an absolute representation of path.
### fn Rel(basepath:string, targpath:string) string, error
Rel returns a relative path lexically equivalent to targpath when joined to basepath.
### fn ToSlash(path:string) string
ToSlash replaces each platform separator in path with a forward slash ('/').
### fn FromSlash(path:string) string
FromSlash replaces each forward slash ('/') in path with the platform separator.
### fn SplitList(path:string) list:string
SplitList splits a list of paths joined by the platform ListSeparator.
An empty string returns an empty slice.
### fn VolumeName(path:string) string
VolumeName returns the leading volume name on Windows (e.g. "C:" or
"\\\\host\\share"), or "" on Unix-like platforms.
### fn Match(pattern:string, name:string) bool, error
Match reports whether name matches the shell file name pattern.
### fn Glob(pattern:string) list:string, error
Glob returns the names of all files matching pattern or an error on bad pattern.
### fn SkipDir() error
SkipDir returns the sentinel error used by Walk callbacks to skip a directory.
### fn IsSkipDir(e:error) bool
IsSkipDir reports whether e is the SkipDir sentinel error.
### fn Walk(root:string, visit:fn:string;os.FileInfo;error>error) error
Walk walks the file tree rooted at root in lexical order, calling visit for
each file or directory in the tree, including root. Walk does not follow
symbolic links. Returning SkipDir() for a directory skips its contents.
## Constants

### const SkipDirMessage:string
SkipDirMessage is the sentinel error message returned by a Walk callback to
skip descending into the current directory.
