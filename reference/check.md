# check

## Functions

### fn CollectionKeyKind(t:SType) int64
CollectionKeyKind selects the runtime equality for one key slot.
### fn IsNumeric(t:SType) bool
### fn IsNumericTypeName(name:string) bool
### fn NumericConversionType(name:string) SType
NumericConversionType shares built-in conversion names with script execution.
### fn IsRawPrimitive(name:string) bool
### fn RawLaneWidth(name:string) int64
RawLaneWidth shares the analysed raw-lane width with machine backends.
### fn RawLaneOperation(name:string) string
RawLaneOperation shares the analysed operation with machine backends.
### fn IsRawLanePrimitive(name:string) bool
### fn RawLaneChecked(name:string) bool
### fn ValueTypeName(kind:int64) string
### fn TypeName(t:SType) string
### fn IsVariadicParam(name:string) bool
isVariadicParam reports whether a parameter type name carries the ...
marker ("...int64"), meaning the parameter is variadic.
### fn VariadicElement(name:string) string
variadicElement strips the "..." marker from a variadic parameter type,
returning the element type name.
### fn VariadicListType(name:string) string
variadicListType is the concrete parameter type name a variadic parameter
lowers to: the element type wrapped as a list.
### fn SigVariadic(sig:FnSig) bool
sigVariadic reports whether the signature's last parameter is variadic.
Works on both the analysis-side (type-only) and IR-side (name:type)
parameter name forms.
### fn SigFixedParamCount(sig:FnSig) int64
sigFixedParamCount returns the number of non-variadic parameters.
### fn ListElementType(t:SType) string
listElementType/chanElementType/setElementType strip the "list:"/etc.
prefix; mapKeyType/mapValueType split on the second colon.
### fn ChanElementType(t:SType) string
### fn SetElementType(t:SType) string
### fn MapKeyType(t:SType) string
### fn MapValueType(t:SType) string
### fn SplitNameType(item:string) string, string
splitNameType splits "name:type" at the first colon (for params and fields).
### fn IrTypeFromName(name:string) SType
irTypeFromName maps a type string to its SType for IR emission, covering the
builtin families; user class names resolve to Invalid (which emits as ptr).
### fn TupleTypeNames(t:SType) list:string
TupleTypeNames returns the stored type name of each lane.
### fn TupleTypeParts(name:string) list:string
### fn TupleLaneKey(key:string) string
tupleLaneKey protects composite lane delimiters from tuples and callbacks.
Scalar-only flat tuple names retain their spelling.
### fn EditorTypeName(t:SType) string
EditorTypeName returns the compiler spelling for a resolved editor binding.
### fn MakeType(kind:int64) SType
### fn HasSubstr(s:string, sub:string) bool
### fn StrIndexOf(s:string, c:string) int64
strIndexOf returns the byte index of the first occurrence of c in s, or -1.
### fn SortStrings(items:list:string) list:string
sortStrings returns a copy of items sorted byte-wise ascending (insertion
sort; module and sibling lists are short).
### fn ValidUtf8(s:string) bool
ValidUtf8 reports whether s is canonical UTF-8, retaining the compiler API.
### fn AbiWindowsCRecords(target:string, ownership:string) bool
### fn AbiIdentityFor(modulePath:string, fallbackModule:string, fallbackName:string) AbiIdentity
### fn AbiScalarTag(t:SType) string
abiScalarTag returns the canonical tag of an ABI-safe scalar, or "" when the
type is not one.
### fn AbiHash(canonical:string) string
### fn AbiTypeId(id:AbiIdentity, name:string) string
### fn AbiTypeLayout(structs:map:string:StructInfo, id:AbiIdentity, name:string, visiting:map:string:bool, types:map:string:AbiType) AbiType, string
abiTypeLayout computes a struct's byte layout and layout hash. The second
result is an empty string when the type is ABI-safe, or a reason naming the
offending field. types caches already-computed layouts so a shared nested
struct is emitted once.
### fn AbiHandleType(structs:map:string:StructInfo, t:SType) bool
abiHandleType identifies a class reference that crosses an image boundary
as an opaque pointer. Classes deliberately have no exported field layout:
their type ID, not their implementation, is the contract.
### fn AbiCrossingType(structs:map:string:StructInfo, id:AbiIdentity, t:SType, types:map:string:AbiType) bool
### fn AbiHandleTypeId(id:AbiIdentity, name:string) string
### fn SharedHandleDeallocatorSymbol(library:string, name:string) string
SharedHandleDeallocatorSymbol names the provider entry for a class whose
final reference was already released by the common runtime.
### fn AbiInterfaceTypeId(id:AbiIdentity, name:string) string
### fn AbiInterfaceCanonical(interfaces:map:string:InterfaceInfo, name:string) string
### fn AbiOwnership(t:SType, result:bool) string
### fn AbiHandleOwnership(t:SType, result:bool) string
### fn AbiStringOwnership(t:SType, result:bool) string
### fn AbiErrorOwnership(t:SType, result:bool) string
### fn AbiContainerKind(t:SType) string
### fn AbiContainerOwnership(t:SType, result:bool) string
### fn AbiContainerRetain(t:SType) string
### fn AbiContainerRelease(t:SType) string
### fn AbiJsonString(value:string) string
### fn AbiEscape(value:string) string
### fn AssignmentValues(n:syntax.Node) list:syntax.Node
AssignmentValues returns the independently evaluated values of a literal
parallel assignment. Grouping does not create a separate aggregate owner.
### fn BasicRecordResultShape(t:SType, structs:map:string:StructInfo, seen:map:string:bool) bool
Caller-owned basic results currently cover trees of plain scalar records.
### fn BuildTargetOS(target:string) string
BuildTargetOS returns the OS identifier exposed by build.OS().
### fn BuildTargetArch(target:string) string
BuildTargetArch returns the architecture identifier exposed by build.Arch().
### fn StartBuildRecord()
### fn RecordingBuild() bool
### fn RecordUnit(unit:string) string
### fn RecordParent(name:string) string
### fn RecordRetention(name:string)
### fn RecordDecision(kind:string, from:string, to:string, detail:string)
### fn FinishBuildRecord(status:int64) string
### fn CRecordFieldSize(t:SType) int64
### fn CRecordFieldAlign(t:SType) int64
### fn CRecordFieldOffset(info:StructInfo, index:int64) int64
### fn CRecordSize(info:StructInfo) int64
### fn CRecordGPWords(info:StructInfo) int64
### fn CRecordScalarWords(info:StructInfo) bool
### fn CRecordHFA(info:StructInfo) bool
### fn CRecordNestedScalars(info:StructInfo, structs:map:string:StructInfo) bool
C scalar records may contain other scalar records and two-pointer
interfaces. Managed fields are borrowed during argument conversion.
### fn CRecordNestedScalarsSeen(info:StructInfo, structs:map:string:StructInfo, seen:list:StructInfo) bool
### fn CRecordHasInterface(info:StructInfo, structs:map:string:StructInfo) bool
### fn CRecordHasInterfaceSeen(info:StructInfo, structs:map:string:StructInfo, seen:list:StructInfo) bool
### fn CRecordLayout(info:StructInfo, structs:map:string:StructInfo) LibraryTupleLayout
### fn CRecordNestedIntegers(info:StructInfo, structs:map:string:StructInfo) bool
### fn CRecordHasNestedFields(info:StructInfo, structs:map:string:StructInfo) bool
### fn CResultIsCopied(sig:FnSig, t:SType, structs:map:string:StructInfo) bool
C result storage is converted before it becomes a Meh value. Strings,
errors and by-value records have independent owned Meh storage, including
when the foreign declaration describes borrowed C storage.
### fn NormaliseCResults(sig:FnSig, structs:map:string:StructInfo)
Normalise only the compiler's logical call signature. The source C
declaration and its machine-level parameter/result layout remain intact.
### fn CoroutineOutputBuiltin(name:string) bool
CoroutineOutputBuiltin identifies output syntax with coroutine lowering.
### fn ImplicitClassDefault(n:syntax.Node) bool
Bare class bindings allocate an object. Its pointer fields stay nullable;
only a parameterless, non-fallible initialiser is implicit safe setup.
### fn ClassConstructionCallsInit(n:syntax.Node, info:StructInfo) bool
### fn InterfaceMethodsConform(methods:map:string:FnSig, required:map:string:FnSig) bool
### fn ConformanceTypeKey(t:SType, identities:map:string:string) string
### fn ConformanceMethodKeys(methods:map:string:FnSig, identities:map:string:string) list:string
### fn ConformanceTypeIds(structs:map:string:StructInfo, interfaces:map:string:InterfaceInfo, imported:map:string:string, id:AbiIdentity) map:string:string
### fn IsModuleVariableDeclaration(n:syntax.Node) bool
IsModuleVariableDeclaration identifies constants, mut globals and the
zero-initialised mehk.Project handles shared by build lifecycle functions.
### fn DeferReferencedNames(n:syntax.Node, visible:map:string:bool, structs:map:string:StructInfo) list:string
Deferred bodies read free bindings at cleanup, including callback callees
and the fields copied when a lambda value is created there.
### fn ReadDynlibContract(data:list:byte, target:string) string, json.JsonValue, error
ReadDynlibContract validates one shared image and its encoded ABI schema.
An empty target inspects the first contract-bearing slice without selecting
the host architecture; registration supplies the consumer's actual target.
### fn FnTypeResultNames(fnType:string) list:string
Split result spellings without resolving types or synthesising interfaces.
### fn FoldLiteralFormat(parts:list:syntax.Node) string, bool
FoldLiteralFormat applies the format family's existing literal fast path.
### fn Validate(value:string) int64
Validate walks a literal {} format string and returns the number of
value placeholders, or -1 when the format is malformed.
### fn FunctionTypeNames(name:string, results:bool) list:string
Function types use ';' between parameters/results and '>' between the two
lists. Composite tuple lanes protect their own delimiters with brackets.
Keep this one scanner shared by checking, generic inference and IR lowering.
FunctionTypeNames also supplies the native backend. A malformed encoding
returns nil; a valid empty parameter/result list returns an empty list.
### fn IntrinsicConsumesManagedArguments(name:string) bool
These runtime functions use ordinary consuming Meh parameter prologues.
### fn IntrinsicBorrowsArgument(spec:IntrinsicSpec, index:int64) bool
### fn IntrinsicRuntimeParameters(parameters:list:SType, spec:IntrinsicSpec) list:SType
Synthetic native calls retain their own parameter descriptors: an intrinsic
borrowing a raw runtime address must not consume the source collection.
### fn GeneratedIntrinsicSpecs() list:IntrinsicSpec
### fn GeneratedIntrinsicDeclares() string
### fn IntrinsicCallName(name:string, modules:map:string:string) string
IntrinsicCallName recognises only the intrinsic's owning module qualifier.
### fn FindIntrinsicSpec(name:string) IntrinsicSpec
FindIntrinsicSpec returns the generated runtime contract for an intrinsic.
### fn FindIntrinsicRuntimeSpec(symbol:string) IntrinsicSpec
FindIntrinsicRuntimeSpec resolves a generated contract by its ABI symbol.
### fn LibraryWordType(t:SType) bool
LibraryWordType describes the scalar and managed pointer fields supported
by Darwin C library wrappers. Scalar integers/floats stay widened to 64 bits.
### fn LibraryRecordLeafType(t:SType) bool
C records store opaque handles as pointer words, without acquiring ownership.
### fn LibraryRecordRetainFunction(t:SType) string
A copied C record acquires only reference-counted fields. Plain child records
have their own recursive conversion; unique handles remain borrowed bits.
### fn LibraryValueRecord(info:StructInfo, structs:map:string:StructInfo) bool
Value records may contain nested records and C-representable pointer fields.
### fn LibraryRecordLayout(info:StructInfo, structs:map:string:StructInfo) LibraryTupleLayout
### fn LibraryRecordFields(info:StructInfo) list:SType
### fn IsNilLiteral(n:syntax.Node) bool
IsNilLiteral recognises nil with optional parentheses, without treating
expressions that merely evaluate to nil as literal initialisers.
### fn ManualImplicitStorageType(t:SType) bool
Strings and function values have no explicit free operation.
### fn MapTypeNames(t:SType) string, string
### fn ParameterBindingName(name:string, index:int64) string
ParameterBindingName gives discarded arguments independent storage without
changing source names. Its private key cannot collide with a source identifier.
### fn TracePhasesEnabled() bool
### fn TracePhaseBegin(path:string, phase:string) int64
### fn TracePhaseEnd(path:string, phase:string, started:int64, success:bool)
### fn TraceMetric(path:string, metric:string, value:int64, unit:string)
### fn TraceFileSize(path:string, metric:string)
### fn TraceFilesSize(paths:list:string, metric:string)
### fn RuntimePolicySource(source:string, runtimePath:string) bool
RuntimePolicySource restricts compiler policy to the selected runtime source.
### fn RuntimePolicyName(name:string) string
RuntimePolicyName accepts both analyser keys for a runtime declaration.
### fn RuntimeDiagnosticKind(name:string, source:string, runtimePath:string) int64
RuntimeDiagnosticKind identifies private payload: one is tracking, two is
telemetry. Names alone never confer runtime authority.
### fn RuntimeFrameAddressParameters(name:string) list:int64
RuntimeFrameAddressParameters lists raw caller-frame addresses held across
calls by selected SDK entries. Other raw integer parameters remain scalars.
### fn RuntimeRawFrameSignature(name:string) int64, int64
RuntimeRawFrameSignature describes entries with raw address parameters.
Parameter kinds are given by RuntimeFrameEntryParameterKind; result kinds
retain their source ABI, including owned strings. Zero means no raw entry.
### fn RuntimeFrameEntrySignature(name:string) int64, int64
RuntimeFrameEntrySignature includes consuming environment entries. Their
owned string handles stay stable; only the output address is a frame root.
### fn RuntimeFrameEntryParameterKind(name:string, index:int64) int64
### fn RuntimeModeHelper(name:string, minimal:bool, basic:bool) bool
RuntimeModeHelper identifies provider symbols declared without a full prelude.
### fn IsMutexTypeName(name:string) bool
### fn IsWaitGroupTypeName(name:string) bool
### fn IsBufferTypeName(name:string) bool
### fn OwnershipIsManual(t:SType) bool
### fn OwnershipIsBorrow(t:SType) bool
### fn OwnershipIsOwned(t:SType) bool
### fn OwnershipIsShared(t:SType) bool
### fn OwnershipIsWeak(t:SType) bool
### fn ScalarManagedHeapType(t:SType, structs:map:string:StructInfo) bool
### fn ScalarCancellationOwnerType(t:SType, structs:map:string:StructInfo) bool
### fn ScalarManualOwnershipSupported(t:SType) bool
### fn IrBorrowResultSource(sig:FnSig) string
irBorrowResultSource names the parameter whose lifetime a single borrowed
result follows. The analyser verifies that the return expression is that
parameter.
### fn IrBorrowResultSourceAt(sig:FnSig, index:int64) string
IrBorrowResultSourceAt names the source parameter of a borrowed result field.
### fn IrAssignsParameter(n:syntax.Node, name:string) bool
### fn AnyCollectionIdentity(t:SType) string
AnyCollectionIdentity normalises built-in aliases retained in collection/channel names,
so boxes identify byte/uint8 and int/int64 as the same payload type.
### fn AnyTypeIdentity(t:SType, structs:map:string:StructInfo, importedTypes:map:string:string, id:AbiIdentity) string
AnyTypeIdentity is shared by both object backends and conformance metadata.
### fn IntrinsicSpecs() list:IntrinsicSpec
### fn FoldFmt(format:string, parts:list:syntax.Node) string, bool
### fn DecodeRuneLiteral(text:string) int64
DecodeRuneLiteral decodes a rune literal (e.g. 'é' or '\n') to its code point.
### fn SetStdlibModuleResolver(resolver:fn:string;string>string)
SetStdlibModuleResolver overrides standard-library module lookup (e.g. mehc
registers its version-manifest resolver at startup).
### fn SourceProbe(kind:string, path:string) bool
SourceProbe replays the filesystem predicates used in source lookup.
### fn SourceListing(kind:string, path:string) list:string, error
SourceListing keeps only names that could participate in the lookup.
Sorted entries make the observation independent of readdir order.
### fn SourceListingIdentity(entries:list:string) string
SourceListingIdentity frames filenames without excluding valid path bytes.
### fn SelectSourceVariants(paths:list:string, target:string) list:string
SelectSourceVariants applies the same suffix and provider rules to a
project directory, an imported module and an editor's source snapshot.
### fn SourceVersion(dir:string) string
SourceVersion returns the Git identity embedded by build.Version().
### fn BeginSourceVersionSnapshot()
BeginSourceVersionSnapshot starts one invocation's version metadata view.
Resolve each source/worktree during build preparation; later consumers of
those roots reuse it even if build outputs subsequently modify the tree.
### fn EndSourceVersionSnapshot()
### fn CollectStringConcatOperands(n:syntax.Node, operands:list:syntax.Node)
### fn SysVAMD64(triple:string) bool
### fn SysVDataRecord(t:SType, structs:map:string:StructInfo) bool
### fn SysVClassifyRecord(t:SType, structs:map:string:StructInfo) SysVRecord
### fn SysVClassifyCall(parameters:list:SType, result:SType, structs:map:string:StructInfo) SysVCall
### fn ResolveRegisteredTypeName(name:string, structs:map:string:StructInfo, enums:map:string:map:string:int64, interfaces:map:string:InterfaceInfo) SType
### fn UnionInlineRecord(t:SType, structs:map:string:StructInfo) bool
Inline union record arms contain no pointers requiring an active-arm tag.
Wide numeric records retain their canonical words; the bounded two-field
narrow integer form is packed using its declared byte layout.
### fn UnionInlineRecordNestedSupported(t:SType, structs:map:string:StructInfo) bool
Bound the first nested support slice to a single numeric child record.
This keeps layout and ownership behaviour explicit while deeper nesting
remains rejected by the existing union acceptance checks.
### fn UnionNumericRecord(t:SType, structs:map:string:StructInfo) bool
### fn UnionNumericRecordVisited(t:SType, structs:map:string:StructInfo, visited:list:string) bool
### fn UnionHasNestedNumericRecord(t:SType, structs:map:string:StructInfo) bool
### fn UnionInlineRecordSize(t:SType, structs:map:string:StructInfo) int64
### fn UnionNumericRecordSize(t:SType, structs:map:string:StructInfo) int64
### fn UnionNumericRecordAlignment(t:SType, structs:map:string:StructInfo) int64
### fn UnionInlineRecordPacked(t:SType, structs:map:string:StructInfo) bool
### fn UnionInlineRecordFieldOffset(t:SType, index:int64, structs:map:string:StructInfo) int64
## Methods

### CaptureAssignmentTypes(Analyzer)
CaptureAssignmentTypes enables assignment snapshots before run().
### ResolvedAssignment(Analyzer, n:syntax.Node) AnalysedAssignment
ResolvedAssignment returns a node's source and destination snapshots.
### ImportKey(Analyzer, directive:syntax.Node) string
ImportKey identifies an import relative to the source that declares it.
### ImportedHandleDeallocators(Analyzer) map:string:string
ImportedHandleDeallocators resolves verified provider callback names
for empty class declarations in the consumer.
### RegisterScriptPrelude(Analyzer)
RegisterScriptPrelude registers the minimal runtime prelude functions
implemented directly by the script interpreter so pure scripts do not
need to parse the full native runtime source tree.
### CallTarget(ScalarExpressionTypes, n:syntax.Node) string
CallTarget returns only a declared direct call selected by analysis.
Builtins and callable local bindings do not acquire a function target.
### Callable(ScalarExpressionTypes, n:syntax.Node) ScalarExpressionType
Callable returns the analysed callee expression and its function type.
Named callbacks retain a lexical binding even without an explicit
callee node in the parsed call.
### MethodCall(ScalarExpressionTypes, n:syntax.Node) bool
### ErrorConversion(ScalarExpressionTypes, n:syntax.Node) bool
### CollectionBuiltin(ScalarExpressionTypes, n:syntax.Node) bool
### Conversion(ScalarExpressionTypes, n:syntax.Node) bool
Conversion identifies a numeric builtin selected after binding resolution.
### RawCall(ScalarExpressionTypes, n:syntax.Node) bool
### Binding(ScalarExpressionTypes, n:syntax.Node) ScalarExpressionBinding
Binding returns the analysed local identity and a private type snapshot.
### Type(ScalarExpressionTypes, n:syntax.Node) SType
Type returns an independent type value, or nil for an unrecorded node.
### CaptureScalarExpressionTypes(Analyzer) ScalarExpressionTypes
CaptureScalarExpressionTypes enables capture before run(). Other analysis
clients retain no additional expression table unless they request it.
## Constants

### const MehSharedABIVersion:int64
MehSharedABIVersion is the version of the Meh shared-library ABI: the
embedded interface metadata, the stable type identities and the exported
Meh symbols. It is deliberately separate from the language and compiler
version so the ABI can evolve without invalidating unrelated release
numbers. A consumer rejects a library whose shared ABI it does not support.
### const MehRuntimeABIVersion:int64
MehRuntimeABIVersion is the version of the shared runtime ABI this compiler
requires. It is separate from both the shared-library ABI and the compiler
version: two releases can share a runtime ABI while their library ABI
changes, and vice versa. A dynamic Meh library records the runtime ABI it
needs so a consumer can reject an incompatible runtime.
## Types

### FnSig
### FieldInfo
### VariantCaseInfo
VariantCaseInfo describes one arm of a tagged variant. The tag is assigned
in source order and is part of the compiler ABI, not the public API.
### StructInfo
### VarInfo
### ManualDeferCondition
### EnumInfo
### InterfaceInfo
### TK
### SType
### LinkDirective
LinkDirective records an @link directive: the target OS it applies to and
the libraries and frameworks to link. Collected from the merged item list by
the build driver so it can append the right -l/-framework flags.
### AssemblyDirective
### AbiField
AbiField is one field of an exported ABI-safe struct. The byte offsets and
sizes match the compiler's emitted layout, which canonicalises every integer
to i64, every float to double and every bool to one byte.
### AbiType
AbiType is an exported ABI-safe struct together with its size, alignment and
path-independent layout hash. Two declarations of the same layout hash are
interchangeable across a library boundary regardless of module path.
### AbiIdentity
AbiIdentity supplies the module path (falling back to the library module or
library name) that gives exported types their stable identity.
### AnalysedAssignment
AnalysedAssignment retains parallel source and destination types after scopes
have closed. Interpretation opts in; ordinary compilation retains no table.
### AssignmentTypes
### CheckedInstantiation
### Analyzer
### ConstraintUse
### DynLib
DynLib is a verified Meh shared-library contract declared with @dynlib. It
carries the exported functions and struct layouts a consumer must match.
### BuildRecord
Build decisions belong to the active CLI invocation. Nested in-process
builds save and restore their compilation-unit context.
### DeferredAnalysisState
### ScalarDeferBinding
A plan refers to one declaration, even when sibling scopes reuse its name.
### LibraryTupleLayout
### ScalarExpressionType
### ScalarExpressionBinding
### ScalarCapturedField
### ScalarCallTarget
### ScalarExpressionTypes
ScalarExpressionTypes retains analysed expression types, bindings and call
targets by node identity. Compact mode keeps only call targets and buffer or
unroll bindings to stay within the 2 GB Linux build memory budget.
### IntrinsicSpec
IntrinsicSpec describes an intrinsic name, its runtime symbol, the Meh
result type names, and the argument indices whose owned temporaries are
released after the call.
### SourceInputs
SourceInputs owns exactly the text passed to parsers in one invocation.
Paths locate snapshots; consumers must not reread them to recover identity.
### SysVRecord
These classes describe Meh's established word/double C record layout.
INTEGER and SSE are the only register classes required by data-only records.
### SysVArgument
### SysVCall
