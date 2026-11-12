# Meh modules

A module has one public import path and one release history. Its root contains
`meh.mod` and Meh source files. A `mehkfile` is optional; use one when you need
build targets, installation rules or application packaging.

```text
module example.com/acme/cow
meh v1

req example.com/acme/moo v2
req example.org/farm/sheep =v1.4.2
alias example.com/acme/moo ../moo
```

`mod` is accepted in place of `module`. Module paths contain a domain and at
least two path components. `req` versions are minimum compatible SemVer
releases: `v1.4` selects a stable release from `v1.4.0` up to but excluding
`v2.0.0`. A complete version prefixed by `=` is an exact pin. Prereleases are
selected only when named explicitly. The `meh` line gives the required Meh
distribution version; during early development, v0 and v1 are compatible.

Use the full identity in source:

```meh
@inc example.com/acme/moo
```

`mehc build` discovers undeclared qualified imports and adds a major-version
requirement. It writes `meh.lock` with exact releases and SHA-256 hashes. Later
builds keep those releases. `mehc update` advances compatible releases, while
`mehc update example.com/acme/moo` can advance that module to a new major and
removes its exact pin. `mehc tidy` removes unused direct requirements, adds
missing ones and refreshes the lock. Root aliases use local source for the
current build and do not affect consumers of published modules.

`mehc init example.com/acme/cow` creates `meh.mod` in the current directory.
The existing directory and template forms of `init` and `new` also work.

## Source module inventory

Use `mehc modules` to inspect the Meh source modules required by one source
unit, without compiling or linking it:

```sh
mehc modules .
mehc modules app/main.meh --json
mehc modules kernel --target aarch64-linux-gnu --freestanding
```

A directory selects its platform-appropriate `.meh` files. A single file also
loads its same-module siblings, just as a normal build does. The compiler follows
transitive `@inc` and `@dot` directives with its existing resolver, including
project-local paths, standard modules and cached external modules or local
`meh.mod` aliases. Unrelated directories and different-module siblings are not
reported. The implicit runtime prelude is included unless `--freestanding` is
supplied. Use `--stdlib <path>` to select the standard-library tree.

The inventory names source namespaces declared by `@mod` (`main` when absent),
which may differ from import paths or published `meh.mod` identities. Text output
lists each namespace followed by its indented source files. JSON uses schema
`mehc-modules/v1`, with an absolute `root`, the resolved `target` and a `modules`
array of `{ "name": "namespace", "files": ["relative/path.meh"] }` entries.
Modules and files are sorted. File paths are relative to `root`; dependencies
outside that directory can contain `..` components.

Source analysis must succeed before a report is printed. Missing modules,
invalid source and incompatible module metadata produce diagnostics on stderr
and a nonzero exit status. Unused imports are still part of the source inventory;
this is not a list pruned by generated-code reachability. Foreign libraries,
assembly and embedded assets are not Meh source modules.

Inventory validates source structure and types, treating `build.KEY()` calls as
strings and requiring zero arguments. Because it does not execute `@build`
blocks, it cannot verify generated key names or their contents. Ordinary builds
still require each key to exist in the evaluated build output.

The command reads existing module metadata and verified cached dependencies;
it does not fetch releases, update `meh.mod` or `meh.lock`, execute `@build`
blocks, evaluate mehkfiles or run lifecycle hooks. For a mehkfile project, select
the relevant target source directory: for example, run `mehc modules mehc` from
the compiler checkout. Child build plans remain separate source units.

## Releases

Tag a committed release with a complete SemVer tag, then run `mehc dist` in
the module directory. `mehc dist -l` lists tags; `mehc dist -r v1.0.0` packages
a historical tag without changing the checkout; `mehc dist --all` packages all
valid tags. `dist/` contains deterministic `<name>-<version>.tgz` archives and
`manifest.json` with the module identity, latest stable version and archive
hashes. Each release archive contains the tagged `meh.mod` so transitive
requirements remain available.

A static HTTPS host can publish the contents of `dist/` at the module's path,
for example `https://example.com/acme/cow/manifest.json`. When no manifest
exists, Meh checks SemVer tags in the module's Git repository. Downloads are
verified before entering the module cache. The cache is selected with
`MEH_MODULE_CACHE` or `MEH_CACHE_DIR`; locked releases already cached can build
offline. `MEH_MODULE_STATIC_BASE` overrides the static host base for local
testing; normal resolution uses HTTPS at the module identity.

## Publication and recovery

Build, update and tidy resolve the complete graph before publishing `meh.mod`
and `meh.lock`. Publication takes an exclusive `meh.mod.pending` directory,
checks that both inputs still match their original contents and permissions,
and stages new files beside their destinations. Failed publication restores
previous contents, permissions and file absence. Distribution uses the same
protocol in `dist/.publication`; installation uses `.meh-install.pending` in
the installation prefix after staging the complete installation.

A command encountering a marker stops instead of accepting possibly mismatched
metadata. First ensure that no command is still publishing. Keep a copy of the
marker until recovery is complete:

- If `DONE` exists, publication or rollback completed. Keep the destination
  files and finish removing the recorded staged files and marker.
- If `READY` exists without `DONE`, restore **every** `present` destination
  listed in `READY` from its numbered `.old` backup, preserving the backup's
  permissions. Remove destinations listed as `absent`. Copy each backup to a
  temporary file beside its destination and rename it over the destination;
  do not move away the only backup. If any restoration fails, retain the
  marker and all backups, resolve the filesystem error and retry.
- Without `READY` or `DONE`, no destination rename started. Leave the
  destination files in place.

The numbered `.stage` files contain the full paths of temporary outputs;
`READY` also lists these as `staged` entries. Remove any remaining temporary
outputs and then the marker only after the appropriate recovery above. An
empty marker can be removed once no publisher is running. This protocol
recovers process interruption; it does not promise durability across power
loss or protect against an unrelated editor writing during the rename phase.

`mehc check` validates compiler requirements, identities, aliases and all
reachable constraints using the selected lock and local cache. It performs no
release discovery or cache extraction. Each cached archive is hashed and
decoded once, its entries are validated, and its expected tree is compared
with the cache without filesystem writes. Missing, additional, altered and
unsafe cached entries are errors. Imported root aliases are traversed without
inventing a release requirement or lock entry; their declared dependencies
still apply. Development compilers accept the documented v0/v1 compatibility
family, rather than arbitrary versions beginning with those digits. Exact
compiler pins require the exact compiler release.

Set `MEH_TRACE_PHASES=1` to measure cached-module hashing, archive decoding and
tree comparison separately (`module-hash`, `module-decode`, `module-tree`).
The trace also records compressed bytes, decoded bytes and archive entries.
