# docs

## Functions

### fn Extract(source:string) list:DocItem
Extract walks a parsed item list and returns the exported declarations.
### fn ToJson(items:list:DocItem) string
ToJson serialises the items as a JSON array of objects with name, kind,
receiver, params, returns and doc fields.
### fn ToMarkdown(module:string, items:list:DocItem) string
ToMarkdown renders the items as a module reference page: a header, then
sections for functions, methods and other kinds, each entry showing the
signature and the doc comment.
### fn Generate(root:string, outdir:string) int64
Generate writes the complete standard-library reference below outdir. It
returns zero on success and one when a source file or output cannot be
read or written. Platform-specific ABI files are omitted.
### fn Check(root:string) int64
Check verifies syntax and documentation coverage for every public
declaration under root. It prints each problem and returns its count.
## Types

### DocItem
DocItem describes one exported declaration: a module-level function or
constant, a class/struct/union/interface, a method, an extension method or
an interface method.
