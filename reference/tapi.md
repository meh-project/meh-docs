# tapi

## Functions

### fn ParseDirective(name:string) Directive, bool, error
ParseDirective decodes supported $ld$ metadata without applying it. It
returns false for ordinary symbols and an error for malformed or unsupported
directives, so callers cannot mistake one for a normal export.
### fn MatchesMacOS(directive:Directive, deployment:int64) bool
MatchesMacOS compares the directive's condition with a packed macOS
deployment version. Previous directives use an inclusive start and an
exclusive end; the other supported conditions match exactly. This does not
determine whether the action is supported or change a library or symbol.
### fn Parse(text:string) list:Document, error
Parse reads the structured subset of TAPI v4 text stubs used by Apple SDKs.
It retains unknown fields for later policy decisions and rejects unsupported
YAML syntax instead of silently interpreting it. No target filtering occurs.
### fn BuildProvider(selected:TargetDocument, deployment:int64) Provider, error
BuildProvider applies supported deployment directives to a selected stub.
It retains re-export markers and previous-library redirects for the linker's
provider lookup, but does not traverse libraries or enforce client policy.
### fn BuildProviderDependencies(selected:TargetDocument, deployment:int64) Provider, error
BuildProviderDependencies validates a provider and retains only metadata
needed to traverse its re-exported and previous libraries.
### fn SelectMacOSARM64(source:Document) TargetDocument, bool, error
SelectMacOSARM64 selects one architecture from a TAPI v4 document and
filters each target-scoped group. The exact ARM64 target takes precedence;
Apple ld accepts ARM64e and then ARM64e.x1 when an exact target is absent.
A false result means the document does not contain a compatible target.
No symbol, version or linker-directive policy is applied here.
### fn SelectMacOSAMD64(source:Document) TargetDocument, bool, error
SelectMacOSAMD64 filters TAPI groups for the general macOS x86_64 target.
## Constants

### const MaxStubBytes:int64
## Types

### Directive
Directive is linker metadata embedded in a text-stub symbol list. Versions
use the Mach-O packed major.minor.patch representation.
### Field
Field retains a text-stub field and its scalar or flow-list values.
### Group
Group is one target-scoped mapping within a text-stub section.
### Section
Section retains its name and ordered target-scoped mappings.
### Document
Document retains all fields, including linker directives, without applying
architecture or deployment-target policy.
### Export
Export describes one symbol exposed by a target-selected text stub.
### PreviousExport
PreviousExport redirects a symbol to its former library for the selected
deployment target. Versions are packed as in Mach-O dylib commands.
### Provider
Provider retains a target-selected stub's exported names and re-exported
libraries. metadata retains target-scoped attributes for later policy.
### TargetDocument
TargetDocument contains the target-scoped portions of a text stub. Fields
and groups remain in source order, including unprocessed linker directives.
