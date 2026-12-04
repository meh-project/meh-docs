# Getting started

This quickstart uses an installed `mehc`. Follow the
[installation guide](../meh/docs/installation.md) to install a release or build from source.
For one language idea at a time, start the [tutorial](tutorial/index.md).

## Prerequisites

Check that the compiler is on `PATH` and its toolchain is ready:

```sh
mehc --version
mehc doctor
```

Keep the compiler, standard-library sources and shared Meh libraries from the
same distribution. macOS requires version 15.0 or newer. Native Darwin/arm64
builds use Apple developer tools; other backend paths require LLVM 23.1 or
newer. See [toolchain prerequisites](../meh/docs/installation.md#toolchain-prerequisites)
for platform tools and [backend selection](darwin-arm64-backend.md).

## Your first programme

Save this as `hello.meh` in an empty directory:

```meh
println("Hello, world!")
```

Check it, build it and run the resulting executable:

```sh
mehc check hello.meh
mehc build hello.meh
./hello
```

It prints `Hello, world!`. `check` reports type errors without needing native
build tools; warnings alone do not make it fail. `build` writes `hello` beside
this source when run from its directory. To build and run in one step:

```sh
mehc run hello.meh -o hello
```

You can also check a directory, or several files forming one source unit:

```sh
mehc check .
mehc check one.meh two.meh
```

## Projects

Create an application with its build description and README:

```sh
mehc new greet example.com/acme/greet
cd greet
mehc check
mehc plan
mehc build
mehc run .
```

The generated `main.meh` is an ordinary programme. Its root `mehkfile`
declares the output:

```meh
@inc mehk

fn targets()
{
	p = mehk.Project("example.com/acme/greet")
	b = p.Binary("greet")
	b.Source("main.meh")
	mehk.AddProject(p)
}
```

`plan` shows the resolved outputs without building. Use `plan --json` for
machine-readable output. A plain source directory also builds without a
`mehkfile`; installation and packaging require declared project content.

Use `mehc init` to scaffold an existing directory. List starters with
`mehc new --list-templates`: `plain` is the default, `args` adds command-line
handling, `library` creates a static library, `shared` a shared library and
`web` an HTTP server. `lib` aliases `library`.

A project can declare several binaries and libraries in its root plan.
See [declarative builds](tutorial/27.10.declarative-builds.md) for a worked
example and the [mehk reference](reference/mehk.md) for declarations.
Use `@inc` to reuse source modules; see the [module guide](module-system.md)
for remote modules and lock files.

## Testing and benchmarking

Save this as `addition.meh`:

```meh
@inc test

fn testAdd(t:test.Tester)
{
	t.equal(2 + 3, 5, "addition")
}
```

Run the test or select matching functions:

```sh
mehc test addition.meh
mehc test addition.meh --run Add --count 2
mehc test .
```

The runner discovers `testXxx` functions and returns a non-zero status for
failed assertions. Directory runs discover test modules recursively. Use
`--verbose` for individual assertions, `--quiet` for summaries and
`--timeout <seconds>` to bound each module's execution, excluding compilation.

`mehc bench` uses the same discovery pattern for `benchXxx` functions taking
`benchmark.Bench`. See [testing and benchmarking](tutorial/27.4.testing-and-benchmarking.md)
and the [test and benchmark reference](reference/test.md).

## Compiler options

Use `mehc --help` for the full command reference. Common build choices are:

```sh
mehc build hello.meh -o greeting
mehc build hello.meh -O debug --debug-info
mehc build hello.meh --opt=speed
mehc build hello.meh --profile-symbols
mehc check hello.meh --nil
```

Optimisation defaults to `balanced`; other modes are `none`, `debug`, `speed`,
`size` and `aggressive`. Debug information, sanitisation and stripping are
separate choices. `--profile-symbols` retains profiling symbols, and
`--strip=never` disables stripping. `--nil` enables optional nil-use analysis.
Use `--verbose` for compiler/linker commands or `--quiet` to retain only errors.

Hosted builds normally link version-matched shared `libmeh_runtime` and
`libmeh_std`. Use `--static-stdlib` to embed the standard library, or
`--static-runtime --static-stdlib` to embed both. A fully static system link
uses `--static` and requires a supporting target. See
[shared Meh libraries](../meh/docs/installation.md#shared-meh-libraries-and-static-modes)
for lookup, compatibility checks and static modes.

Select a cross target with `-T os/arch`, for example `-T linux/arm64`.
Cross builds need target libraries and keep the hosted shared-library default;
they do not download tools automatically. Follow
[cross builds](../meh/docs/installation.md#cross-builds) to prepare a target.

The default runtime omits optional diagnostic telemetry. Use `--runtime full`
for runtime statistics and tracing, or `mehc run hello.meh -o hello --leakcheck` for
reference-counting leak reports. See [memory diagnostics](memory.md#debugging-leaks)
for diagnostic providers and sanitiser options.

## Caches

Unchanged builds report `up to date (cached)`. Changes to source content,
build options, compiler, selected tools or library providers invalidate reuse;
versioned artefacts also rebuild when their Git-derived source version changes.
Known stale outputs rebuild in place. An existing single-file output with no
build record is protected: choose another `-o` path or use `--force` to replace it.

```sh
mehc build hello.meh --force
mehc cache
mehc cache clear
mehc cache modules
mehc cache modules clear
```

`--force` rebuilds the requested programme; unchanged automatic runtime and
standard-library dependencies may still be reused. `cache clear` removes the
selected project's build records and generated runtime/standard-library
caches, including their separate build records. It leaves existing programme
outputs, installed providers and unrelated project build records intact. Pass a
project directory to manage that project's records.
The `modules` commands manage the separate, global remote-module cache.

Build records live below `~/Library/Caches/meh` on macOS, otherwise
`$XDG_CACHE_HOME/meh` or `~/.cache/meh`. Set `MEH_CACHE_DIR` to isolate builds.
Use `cache clear` to discard cached build inputs without removing programme
outputs. `mehc clean` removes declared project outputs and generated providers
under the project's build directory; it preserves installed shared providers,
unrelated user files and external directory symlink targets.

## Troubleshooting

- Missing compiler or standard library: check `PATH`, run `mehc doctor` and
  consult [installation](../meh/docs/installation.md). Use `--stdlib <path>` for an
  explicitly selected source tree.
- Missing target libraries or linker: run `mehc doctor -T os/arch` and follow
  [cross-build setup](../meh/docs/installation.md#cross-builds).
- Rejected shared-library metadata: rebuild matching providers with the current
  compiler; see [shared libraries](../meh/docs/installation.md#shared-meh-libraries-and-static-modes).
- Unexpected lifetimes or leaks: use the [memory guide](memory.md).
- Native Darwin/arm64 issues: consult the [backend guide](darwin-arm64-backend.md).
- Slow compiler builds: use the [self-build benchmark runners](../meh-bench/selfhost/README.md)
  for phase tracing and repeatable measurements.

More small programmes live in [`examples/`](../meh/examples). The
[language specification](spec.md) owns exact rules, and the
[standard-library reference](reference/index.md) describes module APIs.

## Diagnostics

Self-hosted compiler diagnostics use clickable `file:line:column` headers and
show one source line on either side of the active line. Tabs expand to four-column
stops; carets appear only when the compiler has a reliable column and display
alignment. Errors and offending source use the danger colour, warnings use the
warning colour, and gutters and dividers are muted. Diagnostic text and source
are printed literally. Diagnostics follow command input order, then imported
file encounter order, and source order within each file. Unlocated messages
come last. Commands that produce diagnostics finish with `N errors, M warnings`
on stderr. External tool output remains verbatim in a separate block; its own
reported totals are not counted. Bootstrap compiler presentation is unchanged.
