# script

## Functions

### fn CNew() uint64
### fn CFree(engId:uint64)
### fn CSetStdlib(engId:uint64, pathAddr:uint64) int64
### fn CSetWorkdir(engId:uint64, dirAddr:uint64) int64
### fn CSetArgs(engId:uint64, argvAddr:uint64, argc:int64) int64
### fn CLoadPlugin(engId:uint64, pathAddr:uint64) int64
### fn CLastError(engId:uint64) uint64
### fn CRegisterCFunc(engId:uint64, modAddr:uint64, nameAddr:uint64, paramsAddr:uint64, resultsAddr:uint64, trampoline:uint64, fnPtr:uint64, userdata:uint64) int64
### fn CEval(engId:uint64, srcAddr:uint64, srcLen:int64, resultAddr:uint64) int64
### fn CEvalFile(engId:uint64, pathAddr:uint64, resultAddr:uint64) int64
### fn CCtxFn(ctxId:uint64) uint64
### fn CCtxUserdata(ctxId:uint64) uint64
### fn CCtxSetStatus(ctxId:uint64, status:int64)
### fn CArgCount(ctxId:uint64) int64
### fn CArgStr(ctxId:uint64, idx:int64) uint64
### fn CArgInt(ctxId:uint64, idx:int64) int64
### fn CArgFloat(ctxId:uint64, idx:int64) float64
### fn CArgBool(ctxId:uint64, idx:int64) int64
### fn CArgBytes(ctxId:uint64, idx:int64, outLenAddr:uint64) uint64
### fn CRetNil(ctxId:uint64)
### fn CRetStr(ctxId:uint64, strAddr:uint64)
### fn CRetStrLen(ctxId:uint64, strAddr:uint64, n:int64)
### fn CRetInt(ctxId:uint64, v:int64)
### fn CRetFloat(ctxId:uint64, v:float64)
### fn CRetBool(ctxId:uint64, v:int64)
### fn CRetBytes(ctxId:uint64, dataAddr:uint64, n:int64)
### fn CRetErr(ctxId:uint64, msgAddr:uint64)
### fn CResultFree(resultAddr:uint64, withStatus:bool)
### fn CRun(pathAddr:uint64, stdlibAddr:uint64, resultAddr:uint64) int64
### fn CRunEx(pathAddr:uint64, optionsAddr:uint64, resultAddr:uint64) int64
### fn NewModule(name:string) ModuleBinder
NewModule creates a ModuleBinder for registering a native host module.
### fn NewKind(kind:string) KindBinder
NewKind creates a KindBinder for registering a native host object kind.
### fn RegisterConcurrencyBackend(backend:ConcurrencyBackend)
RegisterConcurrencyBackend installs the native-backed concurrency provider
used by Engine. Called automatically by stdlib/script/conc via @init.
### fn ReportPluginABI(version:int64)
ReportPluginABI is called by Meh script plugins from their MehScriptExtABI
entry point to report the ScriptPluginABIVersion they were compiled against.
### fn LoadPlugin(path:string) error
LoadPlugin dynamically loads a native shared library (.dylib/.so/.dll),
verifies its ABI version (MehScriptExtABI / meh_script_ext_abi), and invokes
its script extension initialiser (MehScriptExtInit / meh_script_ext_init).
Loading the same plugin path more than once is a no-op.
### fn RegisterDefaultModule(name:string, handler:fn:Engine;string;list:Value;syntax.Node>Value)
RegisterDefaultModule registers a host module handler that every newly
created Engine inherits automatically. Extension packages call this from
an @init hook.
### fn RegisterDefaultKindMethod(kind:string, handler:fn:Engine;syntax.Node;Value;list:Value>Value)
RegisterDefaultKindMethod registers a method dispatcher for host-defined
Value kinds (such as "file", "netconn", "tlsconn", "json", "uuid").
### fn RegisterDefaultConstructor(typeName:string, handler:fn:Engine;list:Value;syntax.Node>Value)
RegisterDefaultConstructor registers a native constructor invoked when a
script executes `new pkg.Type(...)` for a host-backed type.
### fn RegisteredModuleFunctions(name:string) list:string
RegisteredModuleFunctions returns the bound function names for a module
registered via ModuleBinder, or an empty list if none were recorded.
### fn RegisterDefaultCloser(closer:fn:Engine>bool)
RegisterDefaultCloser registers a cleanup callback invoked when an Engine
finishes executing a script.
### fn RegisterDefaultFunctionDispatcher(handler:fn:Engine;string;syntax.Node;list:Value;syntax.Node>HostCall)
RegisterDefaultFunctionDispatcher registers an optional compiled-function
dispatcher (such as stdlib/script/jit) invoked before interpreted execution.
### fn SetDefaultJITEnabled(enabled:bool)
SetDefaultJITEnabled enables or disables the registered script JIT for
newly created engines.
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
### fn RunSourceWithHostFns(content:string, path:string, baseDir:string, sourceInputs:check.SourceInputs, stdlib:string, target:string, runner:fn:string;string;string>int64, arguments:list:string, streamOutput:bool, stdoutAnsi:bool, hostFns:list:HostFnSpec) string, string, int64
RunSourceWithHostFns parses, type-checks, and executes in-memory Meh source
with optional per-invocation host function bindings.
### fn Run(path:string, stdlib:string, target:string, runner:fn:string;string;string>int64) string, string
Run preserves the controller-facing interface.
### fn ValidateEngine(items:list:syntax.Node, e:Engine) bool
ValidateEngine validates both the primary items and all loaded module items.
### fn IsStdlibSource(path:string, stdlib:string) bool
### fn JsonValueOf(e:scriptcore.Engine, value:json.JsonValue) scriptcore.Value
### fn UnwrapJson(e:scriptcore.Engine, v:scriptcore.Value) json.JsonValue, bool
### fn CompiledCount(e:scriptcore.Engine) int64
CompiledCount reports how many functions have been JIT-compiled on e.
### fn HitCount(e:scriptcore.Engine) int64
HitCount reports how many function invocations executed via JIT on e.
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
### fn LoadPlugin(path:string) error
LoadPlugin dynamically loads a compiled native extension (.dylib/.so/.dll)
and invokes its MehScriptExtInit / meh_script_ext_init entry point.
### fn SetJITEnabled(enabled:bool)
SetJITEnabled enables or disables the optional in-memory script JIT for
newly created script engines.
## Methods

### Fail(CallCtx, msg:string)
### Expect(CallCtx, n:int64) bool
### ExpectRange(CallCtx, minCount:int64, maxCount:int64) bool
### Arg(CallCtx, i:int64) Value
### Str(CallCtx, i:int64) string
### Int(CallCtx, i:int64) int64
### Byte(CallCtx, i:int64) byte
### Bool(CallCtx, i:int64) bool
### Float(CallCtx, i:int64) float64
### Bytes(CallCtx, i:int64) list:byte
### StrSlice(CallCtx, i:int64) list:string
### Nil(CallCtx) Value
### RetStr(CallCtx, s:string) Value
### RetInt(CallCtx, n:int64) Value
### RetBool(CallCtx, b:bool) Value
### RetFloat(CallCtx, f:float64) Value
### RetBytes(CallCtx, data:list:byte) Value
### RetStrList(CallCtx, items:list:string) Value
### RetErr(CallCtx, err:error) Value
### RetStrErr(CallCtx, s:string, err:error) Value
### RetBoolErr(CallCtx, b:bool, err:error) Value
### RetIntBool(CallCtx, n:int64, ok:bool) Value
### RetStrBool(CallCtx, s:string, ok:bool) Value
### RetStr2Bool(CallCtx, a:string, b:string, ok:bool) Value
### RetStrListErr(CallCtx, items:list:string, err:error) Value
### RetBytesErr(CallCtx, data:list:byte, err:error) Value
### Invoke(CallCtx, callee:Value, args:list:Value) Value
### RetHandle(CallCtx, kind:string, ptr:any) Value
### AllocHandle(Engine, kind:string, ptr:any) Value
AllocHandle stores an engine-scoped native object and returns a script
Value referencing it by integer handle ID (avoiding ARC cycles).
### LookupHandle(Engine, v:Value, kind:string) any, bool
LookupHandle validates kind and retrieves the native object for a handle.
### ReleaseHandles(Engine)
ReleaseHandles drops all engine-scoped native handles on teardown.
### Raw(ModuleBinder, fnName:string, f:fn:CallCtx>Value)
### StrToStr(ModuleBinder, fnName:string, f:fn:string>string)
### StrToInt(ModuleBinder, fnName:string, f:fn:string>int64)
### StrToList(ModuleBinder, fnName:string, f:fn:string>list:string)
### StrToStrErr(ModuleBinder, fnName:string, f:fn:string>string;error)
### StrToIntBool(ModuleBinder, fnName:string, f:fn:string>int64;bool)
### ByteToBool(ModuleBinder, fnName:string, f:fn:byte>bool)
### Str2ToBool(ModuleBinder, fnName:string, f:fn:string;string>bool)
### Str2ToInt(ModuleBinder, fnName:string, f:fn:string;string>int64)
### Str2ToInt32(ModuleBinder, fnName:string, f:fn:string;string>int32)
### Str2ToStr(ModuleBinder, fnName:string, f:fn:string;string>string)
### Str2ToList(ModuleBinder, fnName:string, f:fn:string;string>list:string)
### Str2ToBoolErr(ModuleBinder, fnName:string, f:fn:string;string>bool;error)
### Str2ToStrErr(ModuleBinder, fnName:string, f:fn:string;string>string;error)
### Str2ToListErr(ModuleBinder, fnName:string, f:fn:string;string>list:string;error)
### Str2ToStrBool(ModuleBinder, fnName:string, f:fn:string;string>string;bool)
### Str2ToStr2Bool(ModuleBinder, fnName:string, f:fn:string;string>string;string;bool)
### Str3ToStr(ModuleBinder, fnName:string, f:fn:string;string;string>string)
### Str3ToStrErr(ModuleBinder, fnName:string, f:fn:string;string;string>string;error)
### StrIntToStr(ModuleBinder, fnName:string, f:fn:string;int64>string)
### StrIntToInt(ModuleBinder, fnName:string, f:fn:string;int64>int64)
### StrInt2ToStr(ModuleBinder, fnName:string, f:fn:string;int64;int64>string)
### Str2IntToList(ModuleBinder, fnName:string, f:fn:string;string;int64>list:string)
### StrByteToBool(ModuleBinder, fnName:string, f:fn:string;byte>bool)
### StrByteToInt(ModuleBinder, fnName:string, f:fn:string;byte>int64)
### ListStrToStr(ModuleBinder, fnName:string, f:fn:list:string;string>string)
### VoidToBytesErr(ModuleBinder, fnName:string, f:fn:>list:byte;error)
### BytesToBytes(ModuleBinder, fnName:string, f:fn:list:byte>list:byte)
### BytesToStr(ModuleBinder, fnName:string, f:fn:list:byte>string)
### StrToBytesErr(ModuleBinder, fnName:string, f:fn:string>list:byte;error)
### BytesToBytesErr(ModuleBinder, fnName:string, f:fn:list:byte>list:byte;error)
### BytesIntToBytesErr(ModuleBinder, fnName:string, f:fn:list:byte;int64>list:byte;error)
### BytesInt2ToBytesErr(ModuleBinder, fnName:string, f:fn:list:byte;int64;int64>list:byte;error)
### Bytes2ToBytes(ModuleBinder, fnName:string, f:fn:list:byte;list:byte>list:byte)
### Bytes2ToBool(ModuleBinder, fnName:string, f:fn:list:byte;list:byte>bool)
### Bytes2ToBytesErr(ModuleBinder, fnName:string, f:fn:list:byte;list:byte>list:byte;error)
### Bytes3ToBool(ModuleBinder, fnName:string, f:fn:list:byte;list:byte;list:byte>bool)
### Bytes2IntToBytesErr(ModuleBinder, fnName:string, f:fn:list:byte;list:byte;int64>list:byte;error)
### Bytes3IntToBytesErr(ModuleBinder, fnName:string, f:fn:list:byte;list:byte;list:byte;int64>list:byte;error)
### Bytes4ToBytes(ModuleBinder, fnName:string, f:fn:list:byte;list:byte;list:byte;list:byte>list:byte)
### Bytes4ToBytesErr(ModuleBinder, fnName:string, f:fn:list:byte;list:byte;list:byte;list:byte>list:byte;error)
### Names(ModuleBinder) list:string
### Register(ModuleBinder)
### Ctor(KindBinder, f:fn:CallCtx>Value)
### Raw(KindBinder, methodName:string, f:fn:CallCtx;Value>Value)
### Register(KindBinder)
### Emit(CodeAllocator, code:list:byte) uint64
Emit writes machine code bytes into an executable slab, enforcing W^X
and instruction-cache coherency, and returns the entry address (or 0 on
failure / unsupported platform).
### Release(CodeAllocator)
## Constants

### const ScriptPluginABIVersion:int64
ScriptPluginABIVersion is the native script plugin ABI version expected by
LoadPlugin. Plugins export MehScriptExtABI / meh_script_ext_abi reporting
this value so incompatible builds are rejected before initialisation.
## Types

### CFuncEntry
### CEngine
### CCallFrame
### CAPIState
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
### CallCtx
CallCtx wraps a host function or method call site with latching argument
validation and typed return helpers so host bindings avoid boilerplate.
### ModuleBinder
ModuleBinder collects typed host function bindings for a script module and
registers a single dispatcher with RegisterDefaultModule.
### KindBinder
KindBinder collects method bindings and an optional constructor for a
host-backed Value kind.
### ConcurrencyBackend
ConcurrencyBackend is implemented by stdlib/script/conc and registered via
@init so script/core stays free of native coroutine/channel dependencies
when embedded in non-concurrent hosts (such as mehc).
### PluginLoaderState
### HostCall
### DefaultModuleEntry
### DefaultKindEntry
### DefaultConstructorEntry
### DefaultHostRegistry
### Value
### Deferred
Deferred retains only the referenced lexical bindings. Each cell exposes
its latest value at cleanup, even after its original frame has been popped.
### Flow
### Engine
### HostFnSpec
HostFnSpec describes a dynamically registered host function attached to an
individual script execution (for example from C via mehscript_register_fn).
### DataState
### JType
Scalar types supported by the v1 in-memory micro-JIT.
### JOp
Flat virtual-slot IR opcodes shared across ARM64 and AMD64 emitters.
### JSlotType
### IRInst
### IRFunc
### CompiledFunc
### JITState
### JLocal
### IRLowerer
### CodeSlab
### CodeAllocator
### NetShared
### NetState
### SysShared
### SysState
