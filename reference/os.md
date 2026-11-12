# os

## Functions

### fn PathJoin(a:string, b:string) string
pathJoin joins two path components with a single separator, dropping it
when a side is empty or already carries a trailing slash.
### fn Base(path:string) string
base returns the final path component: base("/a/b") is "b", base("/") is
"/", and trailing slashes are ignored.
### fn Dir(path:string) string
dir returns the directory part of path: dir("/a/b") is "/a", dir("/foo") is
"/", dir("foo") is ".", and trailing slashes are ignored.
### fn Ext(path:string) string
ext returns the extension of the final path component: ext("a/b.txt") is
".txt", while dots in directory components and dotfiles yield "".
### fn Clean(path:string) string
clean returns the shortest equivalent of path by purely lexical processing:
double separators collapse, '.' elements vanish, and inner '..' elements
back up over the element before them. Leading '..' elements of a relative
path survive; a '..' at the root is dropped. The result never ends in a
separator unless it is the root, and an empty path cleans to ".".
### fn IsAbs(path:string) bool
isAbs reports whether path begins with the separator.
### fn SplitPath(path:string) string, string
splitPath splits path immediately after the final separator into a
directory and a file component whose concatenation equals path. The
directory keeps its trailing separator; splitPath("a/b.txt") is "a/", and
"b.txt". With no separator, the directory is empty.
### fn AbsPath(path:string) string, error
absPath returns the absolute form of path: cleaned as-is when already
absolute, otherwise joined to the current working directory. It fails only
when the working directory cannot be determined.
### fn Rel(basepath:string, targpath:string) string, error
rel returns the path that, joined to basepath, equals targpath. Both paths
must be absolute or both relative; the result is "." when they are equal and
otherwise walks up from basepath with ".." components before descending into
targpath.
### fn ToSlash(path:string) string
toSlash replaces each Separator in path with a slash; on the Unix build it
is the identity.
### fn FromSlash(path:string) string
fromSlash replaces each slash in path with the Separator; on the Unix build
it is the identity.
### fn Isatty(fd:int64) bool
Host identity and terminal helpers use the platform syscall layer.
### fn TerminalSize(fd:int64) int64, int64, error
TerminalSize returns terminal columns and rows for fd.
### fn TerminalState(fd:int64) list:byte, error
### fn SetTerminalState(fd:int64, value:list:byte) error
### fn RawTerminalState(value:list:byte) list:byte, error
### fn TerminalMode(value:list:byte, canonical:bool, echo:bool, signals:bool, input:bool, output:bool) list:byte, error
### fn TerminalControl(value:list:byte, name:string) int64, error
### fn SetTerminalControl(value:list:byte, name:string, character:int64) list:byte, error
### fn Source(path:string) string
Source reports which read-only source would satisfy a path. Predicates and
metadata remain host-only; this is the explicit inspection API for callers
that need to distinguish the immutable embedded fallback.
### fn Cwd() string, error
Cwd provides a standard-library operation.
### fn Hostname() string, error
Hostname provides a standard-library operation.
### fn Uname() list:string, error
Uname provides a standard-library operation.
### fn Home() string, error
Home provides a standard-library operation.
### fn Tempdir() string
Tempdir provides a standard-library operation.
### fn Strerror(err:int64) string
Strerror provides a standard-library operation.
### fn OpenFd(path:string, mode:string, perm:int64) int64, error
OpenFd opens the file at path with the given mode and permission bits,
returning the raw descriptor.
### fn Close(fd:int64) error
Close closes the descriptor fd.
### fn Pipe() int64, int64, error
Pipe creates a close-on-exec descriptor pair for unidirectional transfer.
### fn Dup(fd:int64) int64, error
Dup duplicates fd with close-on-exec enabled.
### fn DupTo(fd:int64, target:int64) error
DupTo atomically replaces target with fd and leaves target inheritable.
### fn SetCloseOnExec(fd:int64, enabled:bool) error
### fn CloseOnExec(fd:int64) bool, error
### fn SetNonBlocking(fd:int64, enabled:bool) error
### fn NonBlocking(fd:int64) bool, error
### fn Poll(fds:list:int64, events:list:int64, timeoutMs:int64) list:int64, error
Poll waits for descriptor readiness. events/revents use POSIX poll bits:
read=1, write=4, error=8 and hangup=16. timeoutMs is -1 or milliseconds.
### fn Chdir(path:string) error
Chdir changes the process working directory.
### fn Flush(fd:int64) error
Flush forces pending data on fd to its target.
### fn Read(fd:int64, buf:list:byte) int64, error
Read fills buf with up to len(buf) bytes from fd, returning the count read.
### fn Write(fd:int64, data:list:byte) int64, error
Write writes data to fd, returning the number of bytes written.
### fn WriteStr(fd:int64, value:string) int64, error
WriteStr writes the string value to fd, returning the number of bytes written.
### fn Seek(fd:int64, offset:int64, whence:int64) int64, error
Seek moves fd's position by offset relative to whence (0 = start, 1 = current, 2 = end).
### fn Getchar() int64, error
Getchar reads a single byte from standard input.
### fn Readline() string, bool, error
Readline reads one line without its newline. eof is true when input ends
before a newline, including an empty read, and partial input accompanies a
read error.
### fn Remove(path:string) error
Remove deletes the file at path.
### fn RemoveDir(path:string) error
RemoveDir deletes an empty directory at path.
### fn Rename(source:string, target:string) error
Rename moves the file at source to target.
### fn Mkdir(path:string, perm:int64) error
Mkdir creates the directory at path with the given permissions.
### fn Chmod(path:string, mode:int64) error
Chmod sets the permission bits of path to mode.
### fn Symlink(source:string, target:string) error
Symlink creates a symbolic link at target pointing to source.
### fn Umask(mask:int64) int64
Umask sets the process umask and returns its previous value.
### fn Kill(pid:int64) error
Kill sends a signal to the process with the given pid.
### fn Signal(pid:int64, sig:int64) error
### fn SignalGroup(pgid:int64, sig:int64) error
SignalGroup sends sig to every process in process group pgid.
### fn IgnoreSignal(sig:int64) error
IgnoreSignal selects the process's ignore disposition without cancelling Meh
registrations. A later OnSignal resumes their queued delivery. Already queued
deliveries may still run.
### fn DefaultSignal(sig:int64) error
DefaultSignal selects the process's default disposition without cancelling Meh
registrations. A later OnSignal resumes them, as with IgnoreSignal.
### fn OnSignal(sig:int64, handler:fn(int64) error) SignalHandle, error
OnSignal queues deliveries for sig and invokes registered handlers on a normal
Meh scheduler context. Handlers run in registration order and return an error
that is reported without stopping later callbacks. Registrations do not keep
the programme alive. Delivery restarts when a handler is registered after all
earlier handles were cancelled.
Registering also resumes queued delivery after IgnoreSignal or DefaultSignal.
The final Cancel restores the disposition saved before the first registration;
an intervening raw disposition does not replace that saved action.
### fn ResetSignal(sig:int64) error
ResetSignal cancels Meh callbacks for sig and restores its default process
disposition.
### fn DroppedSignals() int64
DroppedSignals reports raw-handler writes that could not enter the bounded
delivery pipe.
### fn ProcessGroup(pid:int64) int64, error
### fn SetProcessGroup(pid:int64, group:int64) error
### fn Session(pid:int64) int64, error
### fn ForegroundGroup(fd:int64) int64, error
### fn SetForegroundGroup(fd:int64, group:int64) error
### fn Spawn(args:list:string) int64, error
Spawn starts a process using the platform raw process syscalls.
### fn SpawnConfigured(args:list:string, environment:list:string, cwd:string, stdin:int64, stdout:int64, stderr:int64) int64, error
SpawnConfigured starts args with an explicit environment, optional working
directory and borrowed standard descriptors (-1 leaves a stream unchanged).
### fn SpawnConfiguredGroup(args:list:string, environment:list:string, cwd:string, stdin:int64, stdout:int64, stderr:int64, group:int64, newSession:bool, sources:list:int64, targets:list:int64, closes:list:int64) int64, error
SpawnConfiguredGroup additionally creates a session or places the child in
group (zero creates a group led by the child).
### fn Run(args:list:string) list:string, error
Run executes args, concurrently captures stdout and stderr, and returns
[stdout, stderr, exit-status]. Each stream is capped at 64 MiB while the
child continues to be drained.
### fn RunProgress(args:list:string, progress:string) list:string, error
RunProgress is Run with a periodic status line written to stderr while the
child is active.  It is intended for compiler/toolchain operations whose
output is captured for structured error reporting.
### fn Waitpid(pid:int64) int64
Waitpid waits for pid and returns its conventional exit status, or -1 on
wait failure.
### fn WaitTimeout(pid:int64, timeoutMs:int64) int64
WaitTimeout waits for up to timeoutMs milliseconds. A still-running child
returns -1 and remains available for a later Waitpid call.
### fn WaitEvent(pid:int64, flags:int64) int64, error
WaitEvent observes a raw Unix wait state. flags combines 1 (no-hang), 2
(stopped) and 8 (continued); a zero result means no state is ready.
### fn Getenv(key:string) string, bool
Environment calls remain ordinary Meh wrappers. Runtime owns the initial
envp snapshot and applies mutations through its managed overlay.
### fn Setenv(key:string, value:string) error
Setenv sets the environment variable key to value.
### fn Unsetenv(key:string) error
Unsetenv removes the environment variable key.
### fn Environ() list:string
Environ returns the process environment as key=value strings.
### fn Pid() int64
Pid returns the current process id.
### fn PeakRSS() int64
PeakRSS returns the process's peak resident set size in bytes.
### fn ProfileStop()
ProfileStop stops the opt-in runtime sampler without discarding its report.
The report is written during normal process shutdown.
### fn Ppid() int64
Ppid returns the id of the parent process.
### fn Uid() int64
Uid returns the real user id of the process.
### fn Euid() int64
Euid returns the effective user id of the process.
### fn Gid() int64
Gid returns the real group id of the process.
### fn Egid() int64
Egid returns the effective group id of the process.
### fn StdinFd() int64
Standard descriptors are process constants, so they do not need a native
runtime call.
### fn StdoutFd() int64
StdoutFd returns the standard output descriptor (1).
### fn StderrFd() int64
StderrFd returns the standard error descriptor (2).
### fn Exists(path:string) bool
Exists, Isdir and Isreg share one platform stat operation. Predicates keep
the historical bool-only contract: inaccessible or missing paths return
false, while Stat exposes the underlying error.
### fn Isdir(path:string) bool
Isdir reports whether path is a directory.
### fn Isreg(path:string) bool
Isreg reports whether path is a regular file.
### fn IsExecutable(path:string) bool
IsExecutable reports whether path is a regular file executable by the current process.
### fn Stat(path:string) list:int64, error
Stat returns [size, mtime] metadata for path, or an error when it cannot be
stat'ed.
### fn StatInfo(path:string) FileInfo, error
StatInfo reports metadata for path after following symbolic links.
### fn Lstat(path:string) FileInfo, error
Lstat reports metadata for path itself without following a symbolic link.
### fn SameFile(pathA:string, pathB:string) bool, error
SameFile reports whether pathA and pathB identify the same host filesystem
object. Symbolic links are followed. A missing pathB is not an error.
### fn Readdir(path:string) list:string, error
Readdir lists the directory entries under path.
### fn Mkdirall(path:string, perm:int64) error
Mkdirall creates path and any missing parent directories.
### fn Open(path:string, mode:string) File, error
Open opens path for reading and returns a File.
### fn OpenFile(path:string, mode:string, perm:int64) File, error
OpenFile opens path with the given mode and permission bits, returning a
File.
### fn OpenEmbedded(path:string) File, error
OpenEmbedded opens only the immutable embedded view and never consults the
host filesystem. It is used by the embed package's explicit API.
### fn Create(path:string, perm:int64) File, error
Create truncates or creates path and returns a writable File.
### fn CreateTemp(dir:string, pattern:string, perm:int64) File, string, error
CreateTemp atomically creates a writable temporary file. The final '*'
in pattern is replaced by a random hexadecimal token; without one, the
token is appended. An empty dir uses Tempdir().
### fn Readfile(path:string) string, error
Readfile reads the complete contents of path and closes the file on every
successful or failing path.
### fn ReadfileBytes(path:string) list:byte, error
ReadfileBytes reads the complete contents of path as bytes and closes the
file on every successful or failing path. It avoids the intermediate string
allocation made by Readfile for binary and codec-oriented callers.
### fn Writefile(path:string, contents:string) error
Writefile truncates path and writes all contents before closing it.
### fn Appendfile(path:string, contents:string) error
Appendfile opens path for appending and writes contents to its end.
### fn Stdin() File
Stdin returns a File over standard input.
### fn Stdout() File
Stdout returns a File over standard output.
### fn Stderr() File
Stderr returns a File over standard error.
### fn Input(prompt:string) string, error
Input prints prompt and reads one line from standard input.
### fn Envstr(key:string, alt:string) string
Envstr returns the value of the environment variable key, or alt when it is
unset. The parsing helpers live in the runtime module.
### fn Envbool(key:string, alt:bool) bool
Envbool returns the boolean value of the environment variable key, or alt
when it is unset or unparseable.
### fn Envint(key:string, alt:int64) int64
Envint returns the integer value of the environment variable key, or alt
when it is unset or unparseable.
### fn Envfloat(key:string, alt:float64) float64
Envfloat returns the float value of the environment variable key, or alt
when it is unset or unparseable.
### fn SignalContinue() int64
## Methods

### Name(File) string
Name returns the path the file was opened from.
## Constants

### const StatTypeMask:int64
### const StatTypeDirectory:int64
### const StatTypeRegular:int64
### const Separator:string
The OS path and list separators. The functions below reference Separator
rather than hardcoding '/', so the Windows port only has to change these
two constants.
### const ListSeparator:string
ListSeparator separates path list entries (e.g. PATH).
## Types

### FileInfo
FileInfo describes a filesystem object. Time fields are Unix nanoseconds;
Created is zero where the host filesystem does not report a birth time. Mode
retains POSIX type and permission bits. It includes size, ownership, device,
inode, link count, allocated blocks and filesystem block size.

### SignalHandle
SignalHandle represents one OnSignal registration. Cancel unregisters it and
is idempotent.

### File
File wraps an open descriptor with reads, writes, seeks and resource
release, and satisfies the Reader and Writer interfaces.
