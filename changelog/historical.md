# Historical features through v0.74.2

A condensed feature history through v0.74.2, grouped by capability rather than
individual maintenance releases. Current development starts in
[v0.75.0](v0.75.0.md). The [specification](../spec.md) and
[library reference](../reference/index.md) describe current behaviour; some early
APIs and implementation strategies below have since been superseded.

## Language foundations

- A systems language with Go-style numeric types, lexical scoping, typed
  declarations, multiple returns and explicit `error` results.
- Functions and function values, variadic parameters, generics and generic
  constraints, closures, methods and implicit interface conformance.
- Value structs, managed classes with construction/destruction, enums, tagged
  variants, lists, maps and sets; collection iteration, slicing and literals.
- `if`, inclusive ranges and other `for` forms, short-circuit Boolean operators,
  `match` statements/expressions, result patterns, `defer` and compound assignment.
- Formatted strings and printing, numeric conversions, type queries, bitwise
  operations and module-level mutable globals.
- Deterministic reference-counted ownership, explicit transfers, nullable and
  weak references, lexical pools, manual ownership and explicit unsafe boundaries.
- Structured coroutines, channels, `select`, mutexes and waitgroups, with
  cancellation, detachment, deadlock diagnostics and stack relocation.
- Raw-memory access, atomics and target-qualified assembly; compile-time build
  blocks and embedded immutable filesystems with optional lazy gzip decoding.

## Compiler and targets

- An LLVM-backed prototype followed by the Meh-written parser, analyser and
  code generator, a self-hosting compiler and reproducible bootstrap fixpoints.
- Native Darwin/ARM64 code generation, initially via assembly, then structured
  ARM64 instruction/object encoding and native Mach-O output. LLVM remains an
  explicit alternative and supplies other hosted targets.
- ARM64 register allocation, scalar-helper inlining, NEON numeric maps, frame
  compaction, shared cleanup tails and generic/Cortex-A76 CPU selection.
- Multi-target builds for macOS, Linux and BSD-family targets, musl static
  linking, FreeBSD cross-links and an ARM64 QEMU light-gate workflow.
- Freestanding ARM64 ELF/raw output, custom entry/linker scripts, heap-free
  basic and bump-allocation minimal runtimes, typed inline assembly and `rawAsm`.
- WASI IR emission and a playground build proof; full hosted WASI execution
  remains a separate goal.
- C/C++ and macOS Objective-C interop, foreign-source tool selection, library
  ABI contracts, static/shared outputs, debug information and sanitiser modes.
- POOKA object encoding, decoding, relocation and linking, plus Ennui ENCL
  revision 3 output. These formats do not supply Ennui startup or a kernel ABI.

## Runtime and operating system

- Demand-linked runtime facilities, configurable diagnostic/profiling modes,
  reference-counting fast paths and coroutine arena stacks.
- Native syscall and assembly support for memory, I/O, processes, clocks,
  networking and scheduler primitives on supported Unix targets.
- Filesystem metadata, process capture and measured execution, portable signal
  names, cancellable queued signal callbacks and terminal handling.
- Coroutine timing/tracing, leak diagnostics, abort backtraces, statement-level
  locations, runtime image selection and portable shared-library contracts.

## Standard library

- Files, paths, directories, streams and buffering; sockets, DNS, HTTP clients,
  HTTP servers with routing, proxies and HTTPS CONNECT.
- Meh TLS 1.2/1.3, trust and hostname verification, RSA/ECDSA/Ed25519 certificate
  authentication, ALPN, client authentication and OpenSSL interoperability.
- AES-GCM, ChaCha20, hashes/HMAC, configurable RSA-PSS, X25519, ML-KEM and
  ML-DSA APIs, with offline Wycheproof corpus auditing and security review tools.
- DEFLATE, zlib and gzip, including streaming codecs and hardware CRC support;
  tar/ar archives, binary encoding/cursors and checksums.
- Strings and configurable `strings.Builder`, bounded regular expressions,
  scanners/tokenisers/parsers, Unicode/UTF-8, sorting, maths and large integers.
- JSON, XML, Markdown, ordered INI, base encodings, table formatting, UUIDs,
  random values, dates/time, command-line arguments and shell completion.
- Shared image surfaces, geometry and bounded BMP, PNG/APNG, JPEG and WebP
  codecs, plus safe static SVG rasterisation.
- Source syntax queries, parsing and formatting, documentation extraction,
  test/benchmark helpers and declarative project definitions.

## Builds, modules and tools

- `mehc` check/build/run, project scaffolding, testing/benchmarking, documentation,
  cache inspection, toolchain diagnosis, installation and archive packaging.
- Interpreted `mehkfile` build definitions and trusted host scripts with a
  restricted interpreter and typed host-operation registry.
- Canonical module identities, semantic-version selection, locks, verified
  cached artefacts, explicit HTTP/Git fetching and offline operation.
- Embedded compiler-matched standard-library sources and runtime/library images,
  with external `--stdlib` selection and per-target output directories.
- Native portable archives, separate shared-runtime distributions and signed,
  notarised macOS installers with explicit release acceptance gates.
- `mehshape` formatting/import correction, recursive/paranoid modes, `countmeh`,
  generated library reference material and VS Code integration.
- `mob` object/debug inspection and the experimental `mld` Mach-O linker,
  including native symbol stripping and ad-hoc signing.
- Compiler/stdlib performance measurement, cross-backend semantic controls,
  native object/ABI comparisons and independent bootstrap verification.
