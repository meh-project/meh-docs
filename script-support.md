# Script support

The self-hosted `mehc script` command runs trusted, deterministic scripts through
the Meh interpreter. It is a host tool, not a replacement for the native
compiler: script programs cannot load native dependencies or expose services to
the outside world.

## Supported language

Stage 2 also uses this interpreter to evaluate declarative `mehkfile` build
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

| Area | Support |
| --- | --- |
| Values | Scalar values, strings, bytes, lists, maps, sets, tuples and typed zero values |
| Functions | Named functions, lambdas, function values, indirect calls, recursion, nested closures and by-value capture |
| Results | Multiple returns, `OK`/`Err` patterns and error propagation |
| Types | Structs, classes, interfaces, unions, enums, generic functions and type matching |
| Collections | Typed map and set keys, typed `any` map lookups, map presence, indexing, deletion and slices |
| Control flow | `if`, `match`, classic/while/range/collection loops, `break`, `continue`, `defer` and `defer each` |
| Modules | The script-safe parts of `os`, `json`, `uuid`, `docs`, `build`, `mehk`, `net`, `http` and `tls` |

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

The following capabilities remain deliberate rejections:

- listeners, UDP sockets, HTTP servers and TLS listeners;
- concurrency primitives, channels, coroutines and scheduler operations (deferred);
- tagged variants, whose interpreter representation is not implemented;
- `extern`, native dependencies, raw/syscall access, `unsafe`, allocator and
  pool capabilities;
- ownership operations such as `move`, `take`, `share`, `detach` and `free`;
- unsupported compiler directives other than the script module directives.

Scripts used for acceptance must use local deterministic fixtures. Public
network access is not part of the script test contract.

## Performance

The interpreter is intended for build definition and trusted host tooling, not
for byte-heavy workloads; compiled Meh remains the fast path. Hot string
primitives (`Split`, `SplitLines`, `ByteAt`, `Substring`, `IndexOf`, `Join` and
others) execute natively through the same standard-library implementations the
compiler uses, and string or byte indexing does not copy the operand. Peak RSS
and wall time for the interpreter and the compiled compiler are compared by
`../meh-bench/script/run.sh`, whose probes are also a bounded regression in
`tests/toolchain/script_memory_test.sh`.

## Acceptance coverage

The normal toolchain test is
`tests/toolchain/script_interpreter_test.sh`. It checks language features,
closure and defer behaviour, collection/type handling, and stable rejection
diagnostics with the self-hosted compiler. The stage-1 CMake test registers the
same acceptance path for bootstrap and parity verification.
`tests/toolchain/script_union_values_test.sh` compares record and union defaults,
copying, mutation, equality and deferred returns across native, LLVM and script
execution, and checks script process statuses.

Script print calls and `format()` share the native runtime's template syntax,
scalar conversions, collection quoting and map ordering. Library capture APIs
return plain stdout by default; the command-line interpreter explicitly uses
stdout's terminal colour policy. Live stderr uses stderr's own policy and is
rendered once. Captured stdout and live stderr have no guaranteed chronological
ordering. Captured child output is forwarded literally.
