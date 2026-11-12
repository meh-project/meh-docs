# mehk

## Functions

### fn Project(module:string) Project
### fn AddProject(project:Project, projects:...Project)
AddProject registers one or more local projects in the current root plan.
Keeping the first handle explicit preserves bootstrap compatibility with
older stage-1 compilers while projects remains an ordinary variadic tail.
### fn Child(directory:string)
Child selects an independent mehkfile in a proper descendant directory,
relative to the declaring file. Only explicit children are visited by `build`,
`plan` and `clean`. Duplicate physical directories (including symlink aliases),
escapes, self-references and missing child mehkfiles are rejected before builds.
Each child owns its settings and paths; original CLI options apply separately.
Hierarchical builds reject `--output`. Other commands retain local-plan scope.

### fn ParentFirst()
ParentFirst builds local targets and `after()` before children for this node.
The default is children in declaration order, then local targets and `after()`.
Clean always visits parent first. Both declarations must run before the plan
freezes; calls from `after()` and `cleanup()` fail. See the
[workspace tutorial](../tutorial/27.2.workspaces-and-the-build-cache.md) for
hierarchical JSON and grouping plans.
### fn Copy(source:string, target:string) error
Copy copies one file, creating any missing parent directories.
### fn CopyTree(source:string, target:string) error
CopyTree recursively copies a file or directory.
### fn Mkdir(path:string) error
Mkdir creates a directory tree inside a declared Directory.
### fn RemoveTree(path:string) error
RemoveTree recursively removes a directory declared with Directory.
### fn WriteFile(path:string, data:string) error
WriteFile writes data to a file inside a declared Directory.
### fn ReadFile(path:string) string, error
ReadFile reads a file below the project root.
### fn Exists(path:string) bool
Exists reports whether a path below the project root exists.
### fn IsDir(path:string) bool
IsDir reports whether a path below the project root is a directory.
### fn Readdir(path:string) []string, error
Readdir lists the entries of a directory below the project root.
## Methods

### Binary(Project, name:string) BuildTarget
### StaticLibrary(Project, name:string) BuildTarget
### SharedLibrary(Project, name:string) BuildTarget
### Document(Project, path:string)
### Asset(Project, path:string)
### Script(Project, path:string)
### Version(Project, version:string)
### InstallBin(Project, path:string)
### InstallLib(Project, path:string)
### InstallShare(Project, path:string)
### Package(Project, format:string)
### Directory(Project, path:string)
Directory declares a plan-owned working directory. Destructive file
operations are limited to directories declared this way.
### OutputDir(Project, path:string)
OutputDir declares the directory for the Meh runtime and standard-library
images a plan generates. Each selected target builds its images into its
own platform and architecture subdirectory of it, so cross builds cannot
overwrite one another. `install` and `package` still stage them in `lib/`,
and `mehc clean` removes the selected target's subdirectory.
### Source(BuildTarget, path:string) BuildTarget
### CompileFlags(BuildTarget, policy:string, flags:string)
### LinkFlags(BuildTarget, policy:string, flags:string)

CompileFlags and LinkFlags select named flag policies independently of
optimisation. `--profile <name>` chooses the policy; the default is `release`.
Explicit target declarations override command-line optimisation, runtime,
target, sysroot, linker and static/shared-runtime settings by default. Pass
`--override` to give explicitly supplied command-line settings priority instead.
Unspecified CLI defaults never replace a declaration, even with `--override`.
Each mehkfile owns its declarations; they do not become child defaults.

Native Darwin/arm64 links accept Apple-style linker arguments. Existing
`-Wl,...` and `-Xlinker` forwarding forms retain argument order. Single/double
quotes and backslash escaping retain spaces and empty arguments in declarative
flags; no shell expansion occurs. Incompatible compiler-only options produce
errors. Other backend/target paths retain their existing driver handling.

### Optimisation(BuildTarget, policy:string, level:string)
### Runtime(BuildTarget, mode:string)
### SharedRuntime(BuildTarget, mode:string)
### Triple(BuildTarget, value:string)
### Sysroot(BuildTarget, path:string)
### Linker(BuildTarget, path:string)
### Framework(BuildTarget, name:string)
### Static(BuildTarget)
### Kernel(BuildTarget, linkerScript:string, entry:string, format:string)
Kernel marks a binary as a freestanding kernel build: it selects the
none/arm64 target unless another triple is declared, and records the
linker script, entry symbol and output format (elf, raw, elf,raw or gzip).
The gzip format writes a deterministic gzip archive of the validated raw
image to the target's `.img` path.
## Types

### BuildTarget
BuildTarget is a declarative source-bearing output. Its methods are hosted
by mehc while a mehkfile is evaluated.
### Project
Project creates a mutable project handle. A module path is the project's
identity; a typed root Project variable retains the handle between lifecycle
functions, and AddProject registers it with the root plan.
