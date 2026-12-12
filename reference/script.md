# script

## Functions

### fn RegisterConcurrencyBackend(backend:ConcurrencyBackend)
RegisterConcurrencyBackend installs the native-backed concurrency provider
used by Engine. Called automatically by stdlib/script/conc via @init.
### fn RegisterDefaultModule(name:string, handler:fn:Engine;string;list:Value;syntax.Node>Value)
RegisterDefaultModule registers a host module handler that every newly
created Engine inherits automatically. Extension packages call this from
an @init hook.
### fn RegisterDefaultKindMethod(kind:string, handler:fn:Engine;syntax.Node;Value;list:Value>Value)
RegisterDefaultKindMethod registers a method dispatcher for host-defined
Value kinds (such as "file", "netconn", "tlsconn", "json", "uuid").
### fn RegisterDefaultCloser(closer:fn:Engine>bool)
RegisterDefaultCloser registers a cleanup callback invoked when an Engine
finishes executing a script.
### fn RegisterDefaultFacadeModule(name:string)
RegisterDefaultFacadeModule marks a stdlib module as host-backed (or an
internal native dependency of a host-backed module) so script validation
does not reject native/unsafe bodies inside it.
### fn RegisteredDefaultModules() list:string
RegisteredDefaultModules returns the names of all host modules registered
in the process.
### fn IsDefaultFacadeModule(name:string) bool
IsDefaultFacadeModule reports whether name is registered as a facade module.
### fn StripShebang(content:string) string
StripShebang replaces a leading #! line with an empty line so line numbers
in parser and analyser diagnostics remain exact.
### fn RunEx(path:string, stdlib:string, target:string, runner:fn:string;string;string>int64, arguments:list:string) string, string, int64
RunEx parses and analyses path for the host triple before interpreting it.
Native facade modules remain declarations only: calls cross the explicit
host registry above instead of interpreting their implementation bodies.
### fn RunExPolicy(path:string, stdlib:string, target:string, runner:fn:string;string;string>int64, arguments:list:string, stdoutAnsi:bool) string, string, int64
RunExPolicy lets the CLI choose the terminal policy of captured stdout.
### fn RunFile(path:string, stdlib:string, target:string, runner:fn:string;string;string>int64, arguments:list:string, streamOutput:bool, stdoutAnsi:bool) string, string, int64
RunFile executes a script file with optional live stdout/stderr streaming.
### fn RunSource(content:string, virtualPath:string, baseDir:string, stdlib:string, target:string, runner:fn:string;string;string>int64, arguments:list:string, streamOutput:bool, stdoutAnsi:bool) string, string, int64
RunSource parses, type-checks, and executes in-memory Meh source.
### fn RunSourceCached(content:string, virtualPath:string, baseDir:string, sourceInputs:check.SourceInputs, stdlib:string, target:string, runner:fn:string;string;string>int64, arguments:list:string, streamOutput:bool, stdoutAnsi:bool) string, string, int64
RunSourceCached parses, type-checks, and executes in-memory Meh source while
reusing a caller-owned SourceInputs cache (such as a REPL session).
### fn Run(path:string, stdlib:string, target:string, runner:fn:string;string;string>int64) string, string
Run preserves the controller-facing interface.
### fn ValidateEngine(items:list:syntax.Node, e:Engine) bool
ValidateEngine validates both the primary items and all loaded module items.
### fn IsStdlibSource(path:string, stdlib:string) bool
### fn JsonValueOf(e:scriptcore.Engine, value:json.JsonValue) scriptcore.Value
### fn UnwrapJson(e:scriptcore.Engine, v:scriptcore.Value) json.JsonValue, bool
### fn Run(path:string, stdlib:string, target:string, runner:fn:string;string;string>int64) string, string
Run executes path with all standard script host modules registered.
### fn RunEx(path:string, stdlib:string, target:string, runner:fn:string;string;string>int64, arguments:list:string) string, string, int64
RunEx executes path and returns (output, errorText, exitStatus).
### fn RunExPolicy(path:string, stdlib:string, target:string, runner:fn:string;string;string>int64, arguments:list:string, stdoutAnsi:bool) string, string, int64
RunExPolicy executes path with explicit ANSI policy for captured stdout.
### fn RunFile(path:string, stdlib:string, target:string, runner:fn:string;string;string>int64, arguments:list:string, streamOutput:bool, stdoutAnsi:bool) string, string, int64
RunFile executes path with optional live stdout/stderr streaming.
### fn RunSource(content:string, virtualPath:string, baseDir:string, stdlib:string, target:string, runner:fn:string;string;string>int64, arguments:list:string, streamOutput:bool, stdoutAnsi:bool) string, string, int64
RunSource parses, type-checks, and executes in-memory Meh source.
### fn RunSourceCached(content:string, virtualPath:string, baseDir:string, sourceInputs:check.SourceInputs, stdlib:string, target:string, runner:fn:string;string;string>int64, arguments:list:string, streamOutput:bool, stdoutAnsi:bool) string, string, int64
RunSourceCached parses, type-checks, and executes in-memory Meh source while
reusing a caller-owned SourceInputs cache.
## Types

### ScriptChannel
### ScriptMutex
### ScriptWaitGroup
### ScriptTask
### ConcurrencyState
### SpawnedCall
### PendingSpawn
### SpawnRegistry
### NativeConcurrencyBackend
### AssignmentTarget
### ConcurrencyBackend
ConcurrencyBackend is implemented by stdlib/script/conc and registered via
@init so script/core stays free of native coroutine/channel dependencies
when embedded in non-concurrent hosts (such as mehc).
### HostCall
### DefaultModuleEntry
### DefaultKindEntry
### DefaultHostRegistry
### Value
### Deferred
Deferred retains only the referenced lexical bindings. Each cell exposes
its latest value at cleanup, even after its original frame has been popped.
### Flow
### Engine
### DataState
### NetShared
### NetState
### SysShared
### SysState
