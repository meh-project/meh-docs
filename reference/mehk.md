# mehk

## Functions

### fn Project(module:string) Project
### fn AddProject(project:Project, projects:...Project)
AddProject registers one or more local projects in the current root plan.
Keeping the first handle explicit preserves bootstrap compatibility with
older stage-1 compilers while projects remains an ordinary variadic tail.
### fn Child(directory:string)
Child selects an independent mehkfile in a descendant directory.
### fn ParentFirst()
ParentFirst builds local targets and after() before the declared children.
### fn Copy(source:string, target:string) error
Copy copies one file, creating any missing parent directories. The
destination must resolve inside a directory declared with Directory.
### fn CopyTree(source:string, target:string) error
CopyTree recursively copies a file or directory. The destination must
resolve inside a directory declared with Directory.
### fn Mkdir(path:string) error
Mkdir creates a directory tree inside a directory declared with Directory.
### fn RemoveTree(path:string) error
RemoveTree recursively removes a directory declared with Directory in
targets() or configure(). Any other path is rejected.
### fn WriteFile(path:string, data:string) error
WriteFile writes data to a file inside a directory declared with Directory.
### fn ReadFile(path:string) string, error
ReadFile reads a file below the project root.
### fn Exists(path:string) bool
Exists reports whether a path below the project root exists.
### fn IsDir(path:string) bool
IsDir reports whether a path below the project root is a directory.
### fn Readdir(path:string) list:string, error
Readdir lists the entries of a directory below the project root.
## Methods

### Binary(Project, name:string) BuildTarget
### StaticLibrary(Project, name:string) BuildTarget
### SharedLibrary(Project, name:string) BuildTarget
### Document(Project, path:string)
### Asset(Project, path:string)
### Script(Project, path:string)
### Data(Project, source:string, destination:string)
Data bundles a file or directory from the project into a prefix-relative
destination during install and package staging (for example
p.Data("include", "share/ec/include")).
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
overwrite one another.
### Source(BuildTarget, path:string, paths:...string) BuildTarget
Source adds files to this target. Pass several paths in one call or call
Source again. Relative paths start at the mehkfile directory. A directory
selects its immediate Meh and C-family sources. A pattern such as
`src/*.meh` selects matching files, with platform-specific Meh files
filtered for the selected target. `*` matches within a path component and
`**` has no recursive meaning. A pattern with no eligible matches is an
error. Overlapping selections include each file once.
A target adds dependencies through its source directives, such as
`@inc` and `@impl`. Other files beside the declared sources are excluded.
### CompileFlags(BuildTarget, policy:string, flags:string)
### LinkFlags(BuildTarget, policy:string, flags:string)
### Optimisation(BuildTarget, policy:string, level:string)
### Runtime(BuildTarget, mode:string)
### Memory(BuildTarget, modeOrPolicy:string, mode:...string)
Memory selects the target memory mode ("arc" or "arena"). Call
Memory("arena") for all profiles or Memory("release", "arena") for one
build profile.
### SharedRuntime(BuildTarget, mode:string)
### StaticRuntime(BuildTarget)
### StaticStdlib(BuildTarget)
### Symlink(BuildTarget, name:string, args:...string)
Symlink declares an alias placed beside a binary target during install
and package staging. On POSIX targets this creates a symbolic link to
the binary; on Windows targets it writes a .cmd launcher shim, forwarding
any optional args ahead of %* (for example b.Symlink("ecp", "--ecp")).
### Triple(BuildTarget, value:string)
### Sysroot(BuildTarget, path:string)
### Linker(BuildTarget, path:string)
### Framework(BuildTarget, name:string)
### Static(BuildTarget)
### Kernel(BuildTarget, linkerScript:string, entry:string, format:string)
Kernel marks a binary as a freestanding kernel build: it selects the
none/arm64 target unless another triple is declared, and records the
linker script, entry symbol and output format (elf, raw, elf,raw or gzip).
Format pooka selects ennui/arm64 and produces a relocatable object.
A supplied linker script is embedded for the kernel link.
## Types

### BuildTarget
BuildTarget is a declarative source-bearing output. Its methods are hosted
by mehc while a mehkfile is evaluated.
### Project
Project creates a mutable project handle. A module path is the project's
identity; a typed root Project variable retains the handle between lifecycle
functions, and AddProject registers it with the root plan.
