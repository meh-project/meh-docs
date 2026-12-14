# Script support

Meh ships a modular, type-checked script interpreter used both by the standalone
`ms` runner/REPL and by `mehc script` (including declarative `mehkfile` builds).
Scripts share the native parser and semantic analyser (`stdlib/check`) with the
compiler and execute through modular host packages:

- `script/core` — core interpreter, binding helpers (`CallCtx`, `ModuleBinder`,
  `KindBinder`), engine-scoped handles, dynamic plugin loader (`LoadPlugin`), and
  native-backed `strings` (including `strings.Builder`).
- `script/sys` — host filesystem, environment, `os`/`shell`, `time`, `process`,
  and `git` (`Repository`, `IgnoreMatcher`) hooks.
- `script/net` — client-only TCP, HTTP (including `ParseURL`, `ParseQuery`,
  `MatchURL`, `QueryValues`, `RouteMatch`), `net/url`, HTTPS, TLS, `ssh`, and
  `ssh/keyfile` operations.
- `script/data` — native-backed `json`, `uuid`, `docs`, `crypto`, `compress`
  (`gzip`, `zlib`, `deflate`), `sort`, `regex` (`Regexp`), `binary`, `checksum`,
  `utf8`, `archive/tar`, and `archive/zip`.
- `script/conc` — native-backed coroutines (`co`, `wait`, `cancel`, `detach`),
  channels (`chan`), `select`, `mutex`, `waitgroup`, and `sleep`.
- `script/jit` — optional in-memory ARM64/AMD64 scalar JIT for hot numeric and
  looping script functions, enforcing W^X slab permissions.
- `script` — `@reexport` meta-module pulling in all six packages automatically
  via `@init` registration.

For a hands-on guide to running scripts with `ms`, writing host bindings, and
building native plugins, see
[Scripting and plugins](tutorial/27.11.scripting-and-plugins.md).

## Running scripts with `ms`

`ms` provides three execution modes:

- **Interactive REPL**: `ms` (or `ms --repl`) with raw-mode line editing,
  history, Tab completion, and `:load` / `:quit` commands.
- **Script runner**: `ms script.meh [args...]` (strips leading `#!` shebangs).
- **Direct / piped evaluation**: `ms -e 'println("Meh.")'` or
  `cat script.meh | ms --`.

Load native script plugins at startup with repeatable `-p`/`--plugin <path>`
flags or the `MEH_SCRIPT_PLUGINS` environment variable (`:`-separated on Unix,
`;`-separated on Windows). Disable the optional in-memory JIT with `--no-jit`
or `MEH_SCRIPT_JIT=0`.

## Declarative builds (`mehkfile`)

Stage 2 uses the interpreter to evaluate declarative `mehkfile` build
definitions. It runs `targets()`, the selected `targets<platform>()` hook and
`configure()`, then freezes the plan for the native build driver. The optional
`after()` and `cleanup()` hooks use the same interpreted lifecycle. No native
controller compilation is required. See
[Declarative builds](tutorial/27.10.declarative-builds.md) for a small example,
and the [mehk reference](reference/mehk.md) for declarations and target policy.

`after()` runs in a second frozen pass only after every target succeeds.
`cleanup()` runs before `mehc clean` removes plan-owned outputs and cache records;
read-only `mehc plan` never runs it. A typed root `mehk.Project` variable keeps
the registered handle available across lifecycle functions.

Hook filesystem operations resolve paths below the project root. Declare
working directories with `Project.Directory` during plan construction.
`Copy`, `CopyTree`, `Mkdir` and `WriteFile` must write inside those directories;
`RemoveTree` accepts only a declared directory. Read operations include
`ReadFile`, `Exists`, `IsDir` and `Readdir`. These operations use fixed
permissions and never prompt; `os.Run` invokes external deployment tools.

## Supported language

| Area | Support |
| --- | --- |
| Values | Scalar values, strings, bytes, lists, maps, sets, tuples and typed zero values |
| Functions | Named functions, lambdas, function values, indirect calls, recursion, nested closures and by-value capture |
| Results | Multiple returns, `OK`/`Err` patterns and error propagation |
| Types | Structs, classes, interfaces, unions, enums, generic functions and type matching |
| Collections | Typed map and set keys, typed `any` map lookups, map presence, indexing, deletion and slices |
| Control flow | `if`, `match`, classic/while/range/collection loops, `break`, `continue`, `defer` and `defer each` |
| Concurrency | Native-backed `co`, `wait`, `cancel`, `detach`, `chan`, `select`, `mutex`, `waitgroup` and `sleep` (when `script/conc` is linked) |
| Native-backed modules | `strings` (including `strings.Builder`), `crypto`, `compress/gzip`, `compress/zlib`, `compress/deflate`, `sort`, `regex`, `binary`, `checksum`, `utf8`, `archive/tar`, `archive/zip`, `time`, `process`, `git`, `os`, `shell`, `json`, `uuid`, `docs`, `build`, `mehk`, `net`, `net/url`, `http`, `tls`, `ssh` and `ssh/keyfile` |

Closures capture the visible values at the point where they are created. Native
objects remain owned by their host module, and deferred actions unwind in the
same lexical order as the enclosing script blocks.

Structs and unions copy by value, including nested record fields, parameters and
returned values. Collection fields retain their reference identity. Return
values are captured before deferred actions run. Union arms overlap the same
storage, including numeric record arms; union equality compares stored bits.
The shared analyser rejects managed union arms, which need tagged ownership.
Returning an integer from `main()` sets the process status modulo 256; an
explicit `exit()` during deferred cleanup takes precedence.

## Trusted host boundary

Client-only TCP, HTTP, HTTPS and TLS operations are available through the host
modules. They preserve script values and errors, and open client connections are
closed when the interpreter exits. HTTP requests are buffered and may carry
method, URL, body, headers and request scope metadata.

The following capabilities remain deliberate rejections in script mode:

- listeners, UDP sockets, HTTP servers and TLS listeners;
- tagged variants, whose interpreter representation is not implemented;
- `extern`, native dependencies, raw/syscall access, `unsafe`, allocator and
  pool capabilities;
- ownership operations such as `move`, `take`, `share`, `detach` (on values) and
  `free`;
- low-level and toolchain-only modules (`kernel`, `asm`, `link`, `object`,
  `embed`, `toolchain`);
- unsupported compiler directives other than the script module directives.

Scripts used for acceptance must use local deterministic fixtures. Public
network access is not part of the script test contract.

## Host bindings and dynamic plugins

Host programmes and native plugins register script-callable functions and object
methods through `scriptcore`:

- `scriptcore.CallCtx` — argument extraction (`Str`, `Int`, `Byte`, `Bool`,
  `Float`, `Bytes`, `StrSlice`), arity checks (`Expect`, `ExpectRange`), return
  helpers (`RetStr`, `RetInt`, `RetBytes`, `RetStrErr`, `RetHandle`, etc.), and
  `Invoke` for calling script closures back from native code.
- `scriptcore.ModuleBinder` (`scriptcore.NewModule(name)`) — typed one-line
  function registrations (`StrToStr`, `Str2ToBool`, `BytesToBytes`, `Raw`, etc.)
  compiled down to a single `RegisterDefaultModule` dispatcher.
- `scriptcore.KindBinder` (`scriptcore.NewKind(kind)`) — method and constructor
  (`Ctor` / `RegisterDefaultConstructor`) registration for native handles.
- `Engine.AllocHandle` / `Engine.LookupHandle` / `Engine.ReleaseHandles` —
  integer-indexed, mutex-protected handle storage on the root engine that avoids
  ARC reference cycles and stays safe across forked `script/conc` coroutines.
- `scriptcore.LoadPlugin(path)` — dynamically loads `.dylib`/`.so`/`.dll`
  extensions (using `RTLD_NOW | RTLD_LOCAL` on Unix), verifies the plugin's
  `MehScriptExtABI` / `meh_script_ext_abi` version against
  `scriptcore.ScriptPluginABIVersion`, invokes `MehScriptExtInit` /
  `meh_script_ext_init`, and deduplicates repeated loads of the same path.

## Performance and shared providers

The interpreter is intended for build definition, interactive tooling, and
trusted scripting; compiled Meh remains the fast path for tight scalar loops.
Coarse-grained standard-library operations (`strings` + `strings.Builder`,
`crypto`, `compress`, `sort`) cross the host boundary once and execute at native
speed.

Binaries that embed `stdlib/check` or `stdlib/script` can pass `--shared-check`
or `--shared-script` to link against shared `libmeh_check` and `libmeh_script`
providers instead of statically embedding the front end and interpreter. Plugins
built with `--shared-script` share the same `libmeh_script` instance as `ms`.

## C, C++, and Swift embedding (`mehscript.h`)

`libmeh_script` directly exports a persistent C ABI declared in
`mehc/mehscript.h` (`MEHSCRIPT_ABI_VERSION` 3), requiring no Meh source checkout
at build time:

- `mehscript_new()` / `mehscript_free(eng)` manage an opaque engine handle with
  a reusable module parse cache (`mehscript_set_stdlib`, `mehscript_set_workdir`,
  `mehscript_set_args`, `mehscript_last_error`).
- `mehscript_eval(eng, src, len, &out)` and `mehscript_eval_file(eng, path, &out)`
  execute Meh scripts and return captured output, diagnostics, and exit status
  (released with `mehscript_result_ex_free`).
- `mehscript_load_plugin(eng, path)` loads compiled `--shared-script` plugins on
  demand.
- `mehscript_register_fn(eng, mod, name, fn, userdata)` and
  `mehscript_register_fn_sig(eng, mod, name, params, results, fn, userdata)`
  register host C callbacks on virtual modules. Callbacks receive an opaque
  `mehscript_ctx *` backed by `CallCtx` (`mehscript_arg_count`,
  `mehscript_arg_str`/`int`/`float`/`bool`/`bytes`,
  `mehscript_ret_nil`/`str`/`str_len`/`int`/`float`/`bool`/`bytes`/`err`) so Meh
  ARC pointers and `Value` internals never cross the C boundary.
- Legacy one-shot `mehscript_run` / `mehscript_run_ex` remain available as thin
  wrappers over `mehscript_new` + `mehscript_eval_file` + `mehscript_free`.

## Acceptance coverage

- `tests/toolchain/script_interpreter_test.sh` checks language features, closure
  and defer behaviour, collection/type handling, and stable rejection
  diagnostics.
- `tests/toolchain/script_union_values_test.sh` compares record and union
  semantics across native, LLVM, and script execution.
- `tests/script/strings_host_test.meh`, `tests/script/data_host_test.meh`, and
  `tests/script/concurrency_test.meh` cover native-backed host modules, export
  parity, and script concurrency.

Script print calls and `format()` share the native runtime's template syntax,
scalar conversions, collection quoting and map ordering. Library capture APIs
return plain stdout by default; the command-line interpreter explicitly uses
stdout's terminal colour policy. Live stderr uses stderr's own policy and is
rendered once. Captured stdout and live stderr have no guaranteed chronological
ordering. Captured child output is forwarded literally.
