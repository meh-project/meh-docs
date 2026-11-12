# Goals

Meh should be a small, predictable systems language that other people can use
to build and maintain practical software. These are standing principles and
release goals. Implemented syntax and behaviour belong in the
[specification](spec.md), [memory model](memory.md) and [module guide](module-system.md).
Current target and distribution support is recorded in the
[compiler README](../meh/README.md#targets-and-distribution).

## Project principles

- Prefer composition, explicit data/control flow and compile-time guarantees.
  Choose sensible defaults; require explicit exceptions and unsafe boundaries.
- Make ordinary resource management automatic and deterministic, without a
  tracing garbage collector. Explicit ownership should solve concrete lifetime
  and performance problems rather than burden every programme.
- Keep concurrency structured where practical, with defined synchronisation
  semantics. Add scheduler controls only when real workloads justify them.
- Preserve semantics, diagnostics and ownership before optimising. Measure
  compiler latency, programme runtime, size and scalability independently.
  An already acceptable benchmark is not a perpetual release blocker.
- Keep runtime policy in Meh where practical; use native shims for platform ABI,
  context switching, signals, stack handling and required intrinsics. Demand-link
  runtime facilities; ordinary programmes should not pay for unused diagnostics.
- Keep the standard library useful for CLI tools, utilities, servers and clients.
  Prefer widely useful protocols and formats; specialist facilities belong in
  external modules when their cost outweighs ordinary application value.
- Keep build definitions ordinary Meh source, with minimal boilerplate, explicit
  module identity and reproducible builds. Locked dependencies must not silently
  select newer versions or fetch without an explicitly permitted operation.
- Treat precise diagnostics, formatting, debugging and documentation as part of
  the language experience, with portable implementations where practical.

## Self-hosting and bootstrap

Frozen compiler generations belong in the independent meh-bootstrap checkout.
Change them only for bootstrap compatibility or critical fixes; develop language
features in the live compiler. Keep the bootstrap contract documented and
reproducible: the documented bootstrap compiler must build current sources, and
that compiler must rebuild itself. Self-host verification is a release gate;
require the normalised byte-identity fixpoint used by the distribution scripts.

## Release criteria

**v1.0.0 is the first proper public release.** Until then, language features,
APIs and tool behaviour remain provisional. Compatibility is desirable, but
correctness and coherent design take priority. Use semantic versioning for
published releases.

A v1.0 release requires stable, useful language/runtime semantics, a reproducible
self-hosted compiler, reliable modules and tooling, a practical core library,
and documentation sufficient for someone other than the author to maintain
software. It does not require every possible platform, library or tool.

Required release acceptance is defined in the [operator checklist](RELEASING.md),
including platform, ownership/memory, security and artefact checks. Documentation
must include the specification, library reference, build/module/bootstrap guides,
introductory examples and a verified longer tutorial.

## Enduring goals and proposals

Linux and macOS are primary native development platforms. FreeBSD should meet
comparable basic acceptance. Useful WASM/WASI execution and compiler embedding
remain goals; current IR output is not full hosted application support.
Windows, NetBSD/OpenBSD and embedded devices remain future wishes, subject to
usable toolchains, runtime/ABI support, contributors and acceptance evidence.

A browser playground with a virtual project/filesystem and guided, compilable
tutorial is proposed. It should capture diagnostics/output and exclude arbitrary
host access, shell execution and implicit package fetching. Broader language-server
navigation and completion are goals, not an assertion of implemented features.
The stack ownership proposal remains research under
its stated isolation and semantic constraints.

Implementation work stays in the [compiler TODO](../meh/TODO.md); wider prose,
tutorial and reference improvements stay in the [documentation TODO](TODO.md).
