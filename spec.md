# Meh Language Specification

This is the authoritative reference for the language implemented by the current
compiler. Build commands and diagnostic options are in [Getting Started](getting-started.md);
module APIs are in the [standard-library reference](reference/index.md).

1. [Source text, lexical elements and grammar](#1-source-text-lexical-elements-and-grammar)
2. [Types, declarations and values](#2-types-declarations-and-values)
3. [Expressions, operators and conversions](#3-expressions-operators-and-conversions)
4. [Functions and control flow](#4-functions-and-control-flow)
5. [Ownership, memory and interoperability](#5-ownership-memory-and-interoperability)
6. [Concurrency and synchronisation](#6-concurrency-and-synchronisation)
7. [Modules, directives and compile-time execution](#7-modules-directives-and-compile-time-execution)

## 1. Source text, lexical elements and grammar

### Source text

Meh source files use the `.meh` extension and UTF-8 encoding.

- Parentheses are needed only for operator precedence and call argument lists, never around conditions.
- Statements end at line breaks; optional semicolons allow multiple statements per line.
- Blocks use braces; the opening brace may sit at the end of a line or on its own line.
- No header files are needed: every exported name has a single source of truth.

Comments use C/C++ syntax:

```text
// line comment
/* block comment */
```

### Documentation comments

A documentation comment is a contiguous block of `//` lines directly above a
top-level declaration (function, method, constant, type or interface),
collected by documentation tooling (`mehc docs`, `docs.Generate`).

```text
// Adds two integers.
fn Add(a:int64, b:int64) int64 { ret a + b }
```

- Every line directly above the declaration belongs to the block; a blank line or other token disconnects it.
- Tooling strips `//` (and one following space), treats a bare `//` line as a paragraph break, and ignores trailing same-line comments.

### Identifiers

Identifiers are alphanumeric words starting with a letter or underscore. A function name's initial case controls visibility ([functions](#functions)).

### Keywords

The authoritative keyword list is in [Reserved words](reserved-words.md).

Ownership words (`take`, `borrow`, `shared`, `weak`, `sync`, `pool`, `unsafe`) are contextual, recognised only where a type, allocator or safety boundary is expected. Likewise, `@manual`, `@auto` and `@unsafe` do not reserve their bare names as identifiers.

### Literals

- Integer literals default to `int64` and accept `0x`/`0X` (hex), `0o`/`0O` (octal) or `0b`/`0B` (binary): `0xFF`, `0o644`, `0b1010`.
- Float literals contain a decimal point or exponent and default to `float64`. Decimal values round to binary64 using nearest, ties-to-even rounding, including subnormals, zero on underflow and infinity on overflow.
- String literals are double-quoted and support `\e` (ESC), `\n`, `\r`, `\t`, `\\`, `\"`.
- Rune literals are single-quoted, hold one Unicode code point after escape decoding (string escapes plus `\'`), and have type `rune` (`int32`). Empty or multi-code-point rune literals are errors.
- `true`, `false` and `nil` are the boolean and null literals.

Declared types are range-checked against literals: `small:int8 = 7` succeeds; `tooBig:int8 = 300` is a compile-time error.

### Operators and punctuation

```text
+  -  *  /  %       arithmetic (% is integer remainder; integer division by zero aborts)
=  ==  !=  <  <=  >  >=   assignment and comparison
+=  -=  *=  /=  %=  compound assignment
&  |  ^  <<  >>  ~  bitwise (integer operands; compound forms &= |= ^= <<= >>=)
!  and  or          logical (short-circuit)
|  ?                match alternatives and wildcard
<-                  channel send and receive
```

### Grammar

The grammar uses EBNF-like notation: `|` for alternation, `[ ... ]` for optional elements, `{ ... }` for repetition, `( ... )` for grouping, and quotes for terminals. These productions are representative rather than exhaustive; the compiler is the final authority on syntax.

*Program*, *module*, *declaration*, *statement* and *expression* have their conventional meanings: a *module* groups source files, and a *program* is a set of modules whose main module contains the entry point.

```text
program       = { topLevelDecl } .
topLevelDecl  = directive | functionDecl | externDecl | structDecl | classDecl
              | unionDecl | enumDecl | interfaceDecl | extensionDecl
              | declaration | statement .

directive     = "@" ( "mod" ident | "inc" ident | "dot" ident
                | "use" string | "link" ident { ident }
                | "asm" ident "/" ident string
                | "manual" | "auto" | "unsafe"
                | "build" block ) .

functionDecl  = "fn" ident [ "[" typeParams "]" ] "(" [ parameters ] ")" [ returnTypes ] block .
externDecl    = "extern" "fn" ident "(" [ parameters ] ")" [ returnTypes ] .
typeParams    = ident { "," ident } .
parameters    = parameter { "," parameter } .
parameter     = ident ":" typeName .
returnTypes   = typeName { "," typeName } .
typeName      = ident | listType | chanType | mapType | setType
              | fnType
              | ( "take" | "borrow" [ "(" ident ")" ]
                | "shared" | "weak" ) typeName
              | "sync" "[" typeName "]" .
fnType        = "fn" "(" [ typeList ] ")" [ returnTypes ] .
typeList      = typeName { "," typeName } .
block         = "{" { statement } "}" .

declaration   = ident ":" typeName "=" expression
              | "const" ident ":" typeName "=" expression .

statement     = declaration | assignment | ifStmt | forStmt | matchStmt
              | selectStmt | deferStmt | returnStmt | sendStmt | endStmt
              | waitStmt | breakStmt | continueStmt | poolBlock | unsafeBlock
              | block | expression .
poolBlock     = "pool" [ ident ] block .
unsafeBlock   = "unsafe" block .
ifStmt        = "if" expression [ block | statement ] [ "else" ( block | statement ) ] .
forStmt       = "for" expression block
              | "for" ident "=" expression ":" expression block
              | "for" ident "=" expression ";" expression ";" expression block .
selectStmt    = "select" "{" { selectCase } "}" .
selectCase    = "case" ( channel "<-" expression | [ ident "=" ] "<-" channel ) ":" body
              | "default" ":" body .

expression    = orExpr .
orExpr        = andExpr { "or" andExpr } .
andExpr       = bitOrExpr { "and" bitOrExpr } .
bitOrExpr     = bitXorExpr { "|" bitXorExpr } .
bitXorExpr    = bitAndExpr { "^" bitAndExpr } .
bitAndExpr    = equalityExpr { "&" equalityExpr } .
equalityExpr  = orderingExpr { ( "==" | "!=" ) orderingExpr } .
orderingExpr  = additiveExpr { ( "<" | "<=" | ">" | ">=" ) additiveExpr } .
additiveExpr  = multiplicativeExpr { ( "+" | "-" ) multiplicativeExpr } .
multiplicativeExpr = unaryExpr { ( "*" | "/" | "%" ) unaryExpr } .
unaryExpr     = ( "!" | "-" | "~" ) unaryExpr | postfixExpr .
postfixExpr   = primaryExpr { "." ident | "(" [ arguments ] ")" | "[" typeArguments "]" "(" [ arguments ] ")" } .
primaryExpr   = literal | ident | "new" typeName | "<-" channel | "co" call | fnExpr .
fnExpr        = "fn" "(" [ parameters ] ")" [ returnTypes ] block .
```

## 2. Types, declarations and values

### Boolean

The type `bool` holds `true` or `false`.

### Numeric types

Numeric types follow Go's set and ranges:

- Signed integers: `int8`, `int16`, `int32`, `int64`, `int` (64-bit)
- Unsigned integers: `uint8` (alias `byte`), `uint16`, `uint32`, `uint64`, `uint`, `uintptr`
- Floating point: `float32`, `float64` (alias `float`)
- `rune` is an alias for `int32`

`int64` auto-promotes to `float` in mixed expressions and assignments, and a non-negative integer literal may be compared with an unsigned value if it fits.

```text
pi = 3.14159
third = 1.0/3.0
floatdiv = 10/4.0     // 2.5, int auto-promotes to float
intdiv = 10/4         // 2, integer division
```

### String and error

`string` holds UTF-8 text; `error` is a string-backed type for fallible returns. Strings concatenate with `+` and compare by value with `==`/`!=`.

```text
greeting = "Hello, " + name + "!"
if name == "Molly" println("name matches")
```

Byte length is `len(s)` or `s.len()`. String literals are validated as UTF-8. A rune literal (`'é'`) is one UTF-8 code point of type `rune` (`int32`). `for r=s` iterates code points as `rune` values; `for i,r=s` also binds each rune's byte offset.

```text
count = 0
for r="日本語"
{
	count += 1
}
println(count)   // 3
```

String indexing (`s[i]`) returns a `byte` and is bounds-checked; out-of-range indices abort with a diagnostic.

### Type queries

`type(x)` returns the type name as a string; `.str()` converts strings, numbers and booleans to strings.

```text
t = type(name)            // "string"
s = 42.str()              // "42"
println(type(7).str())    // "int64"
```

### Variables and constants

Variables are declared by assignment; types are inferred unless given, and a variable can only be modified with that type.

```text
x:int64          // zero value
x = 3            // assignment
const answer:int64 = 42
a, b = b, a      // parallel assignment
value, _ = f()   // discard one result
```

Omitting the value zero-initialises a typed variable. The blank identifier `_` discards a value and cannot be read; function and method parameters may use `_` repeatedly to discard arguments while still enforcing their declared ownership rules.

Constants use `const` and cannot be reassigned. At module scope, a typed numeric, Boolean or string constant may omit its initialiser to take its zero value; other module constant types require an explicit constant initialiser (class instances cannot be module constants). A local `const` fixes its binding and may refer to a mutable object.

Variables are lexically scoped. A typed declaration (`x:T = v` or `x:T`) shadows enclosing scopes and is an error if already declared in the same scope (like Go's `var`/`:=`). A bare assignment (`x = v`) reuses the nearest enclosing variable, declaring one only if none is in scope. Blocks (`if`/`else`, `match`/`select` cases, loops) introduce scopes; `for` loop variables end with the loop.

Multiple assignment assigns values left to right, so `a, b = b, a` swaps two variables. Two-target map indexing yields the value and a presence `bool` ([maps](#maps)).

### Structs and classes

Structs are pure value types with fields only (no methods). Classes have fields and methods, live on the heap and are reference-counted ([memory management](#memory-management)).

```text
struct Point { x:int64; y:int64 }
pair = (7, "seven")
x, name = pair
```

A struct is created with `new Point` (zero-initialised) and stored inline: assignment, parameter passing and returns copy fields, and `==`/`!=` compare field by field. Managed fields (`string`, `list` or class references) are retained on copy and released when overwritten or out of scope, keeping copies independent; map, channel and mutex fields copy their pointers and are shared. Structs cannot contain themselves directly or transitively, and cannot be passed to `free()`.

Tuple literals `(a, b)` are anonymous value aggregates whose element types form the tuple type. Tuple elements copy by value and destructure via matching multi-assignment with the same count of names (`_` discards an element).

A bare class declaration (`value:Class`) allocates a distinct object with default-valued fields, calling `init()` automatically only if it takes no arguments and returns nothing; initialisers requiring arguments or returning `error` are **not called**. The same rule applies to local `const` bindings and mutable module globals. Explicit `= nil` and nullable `Class?` declarations stay nil. Class-valued fields stay nil until assigned, so recursive links do not recursively allocate.

Class references may be `nil`; `==`/`!=` compare object identity rather than fields. Dereferencing `nil` (member access, method call or field write) aborts with a diagnostic. Unassigned `string` values read as `""`. Unassigned lists are nil, report `len`/`cap` as 0 and iterate zero times, but indexing them aborts. Unassigned maps are nil; reading, writing or measuring them aborts.

Bare non-nullable `set` bindings and fields receive distinct empty sets; copying a set reference shares its contents. Nullable `set[T]?` bindings and fields default to nil and may be assigned `nil`. A nil set has length 0, contains nothing, iterates zero times and ignores `delete`/`free`, but calling `add` aborts unless `new(set[T])` is assigned first. Missing map entries and closed channels can also yield nil sets with the same safe read behaviour.

Unqualified class fields and container elements own their values. `shared T` marks a shareable managed reference, whereas `weak T` is a persistent, zeroing, non-owning class-field reference that reads as `T?` and does not keep its target alive. Because strong reference cycles are not collected automatically, break them with a `weak` back-edge or explicit lifecycle break; a `borrow` is short-lived access, not a persistent field.

### Methods

Classes may declare methods with an implicit `self` receiver.

```text
class Counter
{
	value:int64
	fn Next() int64 { self.value += 1; ret self.value }
}
```

`new Type` allocates an object, sets field defaults and calls its optional `init` method with the given arguments. `init` may be omitted, return nothing, or return one `error`; other signatures are rejected.

A fallible initialiser requires `value, err = new Type(...)` (calling `value.init()` directly is rejected) and still returns the object if `err` is non-nil, in its state before the error, so the caller must check `err`. A bare `value:Type` skips that initialiser and leaves field defaults without discarding an error.

An optional `deinit` method runs when the last reference disappears—including for bare-declared objects—so it must handle default or partially initialised state. It may make instance or nested calls without extending lifetime, and is called only by the runtime. After `deinit` returns, managed fields are released and storage is freed.

### Extensions

`extend class` adds methods to an existing class from any file without reopening its body. Because classes are sealed (no inheritance), extensions are how new behaviour is attached. Added methods have `self` and behave like ordinary methods.

```text
extend class Counter { fn Reset() { self.value = 0 } }
```

To extend an exported class from an `@inc`-imported module, qualify the class name with its module name:

```text
@inc term/linedit

extend class linedit.Editor
{
	fn setWrapped(prefix:string, body:string)
	{
		self.replace(prefix + ":" + body)
	}
}
```

Unqualified extension of a class from an `@inc`-imported module is rejected, and private (lowercase) classes in other modules cannot be extended unless imported with `@testinc` during `mehc test`.

Extensions may add only methods—not fields, `init` or `deinit`. Method lookup spans the class body and all extensions; duplicate method names are compile-time errors. Structs cannot be extended, and extending an unknown type is a compile-time error.

### Enums and unions

Enums list named constants with optional integer values (defaulting to 0, then incrementing by 1 after each explicit value). An enum name works as a type annotation (currently `int64`), and its constant members can initialise narrower integer types when they fit.

```text
enum Kind { None; Text=3; Binary }
union Number { i:int32; f:float64 }
variant Result { Value(value:int64); Failure(message:string); Pending }
result = Result.Value(42)
```

Members are referenced like a sub-namespace: `Files.Text`.

A `union` is a pure data type whose plain (non-managed) fields share storage sized to the largest field; writing one field alters the bytes read by others.

A `variant` is a safe tagged union whose cases have stable discriminants and zero or more named payloads. Construct cases with qualified calls and inspect them with `match`.

Construction checks payload counts and types at compile time, and `match` must cover every case once (explicitly or via wildcard), binding payloads with their declared types. Variants are value types: copying retains active managed payloads (`string`, `list`, `map`, `set`, class, interface), and replacing or releasing a variant releases only its active managed payload. Variants cannot use union field syntax; their zero value is the first case with zero-valued payloads.

`union` remains the unchecked C/FFI type with no discriminant and cannot replace `variant` where case validation is needed.

### Lists

A list holds one element type (`[]T`), created with `[...]` (element type inferred), `new([]T)` (empty), or pre-allocated with `make([]T, len[, cap])` / `new([]T, len[, cap])`. Pre-allocated lists trap if `len < 0`, `cap < 0`, or `len > cap`; elements are zero-initialised (`0`, `false`, `nil` for classes/errors/collections, and `""` for `[]string`). Non-zero initial lengths are rejected for value structs, tuples, and interfaces (pass `0` as the length to reserve capacity). Lists grow with `append(list, value)` or `list.append(value)`, shrink in place with `truncate(list, n)`/`list.truncate(n)` or `clear(list)`/`list.clear()` (releasing removed managed elements while preserving capacity; `truncate` traps if `n < 0` or `n > len(list)`, and both reject `ro` lists), index with `[ ]` (bounds-checked; out-of-range aborts), and report size/capacity via `len(list)`/`list.len()` and `cap(list)`/`list.cap()`.

```text
numbers = [1, 2, 3]
prealloc = make([]int64, 0, 64)
append(numbers, 4)
println(numbers[0])   // 1
println(len(numbers)) // 4
println(cap(numbers)) // capacity, at least len(numbers)
truncate(numbers, 2)  // [1, 2], capacity preserved
clear(numbers)        // [], capacity preserved
```

Lists iterate with `for x=list` or `for i,x=list` ([loops](#loops)). Slicing `a[lo:hi]` returns a new list of elements from `lo` up to `hi`, clamping bounds safely and retaining managed element copies.

```text
numbers = [1, 2, 3, 4, 5]
middle = numbers[1:3]    // [2, 3]
```

### Maps

A map (`map[K]V`, Go-style with no comma) associates hashable keys (numbers, booleans, strings, enums) with values of any type. Create one with `new(map[K]V)`, read/write with `[ ]`, remove with `delete(m, key)`/`m.delete(key)` or `clear(m)`/`m.clear()` (retaining backing capacity while releasing managed keys and values), measure with `len(m)`/`m.len()`, and iterate with `for k,v=m`.

```text
m = new(map[string]int64)
m["one"] = 1
x = m["one"]           // 1, or the zero value when the key is absent
v, ok = m["one"]       // ok is true when the key is present
delete(m, "one")
for k,v=m
{
	println("{} -> {}", k, v)
}
free(m)
```

A map literal uses the type head and a body, Go-style (no `new`):

```text
m = map[string]int64{ "a": 1, "b": 2, "c": 3 }
```

### Sets

A set (`set[T]`) is an unordered collection of unique hashable values (numbers, booleans, strings, errors). There is no literal form; create one with `new(set[T])`, use `s.add(v)`, `s.delete(v)`, `s.clear()`/`clear(s)` (retaining backing capacity) and `s.contains(v)` (`add` remains usable as a user function name), measure with `len(s)`/`s.len()`, and iterate with `for x=set` (no indexed form).

A bare `words:set[string]` declaration creates a distinct empty set (including local `const` bindings, mutable globals and set fields). Nullable sets default to nil, supporting empty reads, iteration and deletion, whereas `add` on nil reports a diagnostic.

```text
words = new(set[string])
words.add("alpha")
if words.contains("alpha") println("present")
words.delete("alpha")
println(len(words))                  // number of members

for w = words
{
	println(w)
}
```

Sets hold refcounted keys (strings, classes) by reference and release them on deletion or `free`.

### Interfaces

An interface declares method signatures that classes satisfy implicitly by implementing every method with a matching signature; no explicit conformance declaration is used.

```text
interface Shape
{
	fn Area() float64
	fn Name() string
}

class Circle
{
	r: float64
	fn Area() float64 { ret 3.14159 * self.r * self.r }
	fn Name() string { ret "circle" }
}
```

An interface value is a fat pointer holding the concrete class reference and a per-(interface, class) method table. Assigning a conforming class to an interface target or storing it in a collection or channel boxes it; calling a method dispatches through the table at runtime.

The internal method table holds the destructor, method entries and a pointer to immutable conformance metadata shared across the class's interface views (arrays of 64-bit words ordered by qualified interface identity). This leaves class layout and the two-pointer interface value unchanged. Metadata is compatible only between modules compiled together—rebuild affected compilers, binaries and libraries together rather than mixing independently compiled libraries or plugins. No reflection API or runtime registry is exposed.

```text
shape: Shape = new Circle     // implicit conformance
println(shape.Area())         // dynamic dispatch

fn Total(shapes: []Shape) float64
{
	total = 0.0
	for shape=shapes
	{
		total += shape.Area()
	}
	ret total
}
```

An interface may be matched against concrete types with a type pattern in `match`, binding the concrete type ([match](#match)). Methods returning a value and an `error` work with `OK`/`Err` patterns directly on interface calls. Destroying an interface value releases the wrapped class.

### Capabilities and `has`

A capability names a non-empty, positive set of interfaces.

```text
interface Draggable { fn Drag(x:int64, y:int64) }
interface Resizable { fn Resize(width:int64, height:int64) }

capability Windowing
{
	Draggable
	Resizable
}
```

Members must be distinct interface names; qualified imports (`ui.Draggable`) follow normal import visibility. Unknown names, methods, negative requirements and capability-to-capability composition are errors. A capability is a compile-time name, not a value type: it cannot be constructed, stored, extended or used for dispatch.

`value has Interface` and `value has Capability` return `bool`. The left operand must be a class reference, interface value or `nil` (primitives and inline structs are rejected); the right operand must name an interface or capability (not a class, enum, primitive, type expression or runtime value). This restriction is permanent: `has` is not a general reflection or type-query operator.

```text
if value has Windowing
{
	println("supports dragging and resizing")
}
```

For an interface value, membership tests its dynamic concrete class (including methods outside its static interface) using the same structural rules as interface assignment, including extension methods. Every required interface must be satisfied. `nil` always yields `false` (even a non-empty interface table with a nil class pointer), whereas an empty interface is satisfied by any non-nil class reference.

`has` is contextual at comparison precedence (above `==`, `and`, `or`) and must sit on the same line as its left operand; `has` starting the next statement keeps its identifier meaning, and existing variables/functions named `has` remain valid. Normal boolean short-circuiting applies, and the left expression is evaluated once with side effects and ownership preserved even when statically impossible.

A successful check neither narrows the static type nor exposes extra methods—use existing interface methods or a concrete `match` binding ([interfaces](#interfaces)). Statically impossible checks fold to `false`; known-class checks reduce to a nil check unless non-nullness is proven; dynamic checks guard nil before reading shared metadata.

Capabilities also constrain generic arguments:

```text
fn arrange[T:Windowing](value:T)
{
	value.Drag(10, 20)
	value.Resize(640, 480)
}
```

Explicit and inferred arguments must satisfy every required interface: concrete classes are checked structurally, while interface type arguments are accepted only if their declared methods guarantee every requirement (hidden runtime capabilities do not satisfy compile-time constraints). Qualified constraints (`T:ui.Windowing`) are supported, and numeric constraints retain their existing meanings.

Checks create no runtime capability objects, dispatch tables or registry. Shared metadata is private to modules compiled together (rebuild affected binaries and libraries together; do not mix independently compiled libraries or plugins). The script interpreter applies the same structural rules for its supported class and interface values without emulating native metadata.

See the [§13.1 tutorial](tutorial/13.interfaces.md#131-capabilities-and-has) and the [complete example](../meh/examples/types/capabilities.meh).

## 3. Expressions, operators and conversions

### Operands

Primary operands are literals ([literals](#literals)), identifiers, calls, member access (`object.field`), channel receive (`<-c`) and coroutine start (`co fn(...)`).

### Operators and precedence

From highest to lowest precedence:

```text
!  -  ~       unary (negation, logical not, bitwise not)
*  /          multiplicative
+  -          additive (and string concatenation)
<<  >>        bitwise shift
<  <=  >  >=  ordering
==  !=        equality
&            bitwise and
^            bitwise xor
|            bitwise or
and          logical and (short-circuit)
or           logical or (short-circuit)
```

Arithmetic, comparison and logical operators require compatible operand types. Compound assignment (`+=`, `-=`, `*=`, `/=`, `%=`) works on variables, fields and indexed elements when the operator is defined (`+=` also concatenates strings). `%` is integer remainder; integer division or remainder by zero aborts at runtime, while floating-point division follows IEEE-754 (including signed infinities and NaN). String `+` concatenates. Bitwise operators (`&`, `|`, `^`, `<<`, `>>`, `~`) require integer operands (`>>` is logical on unsigned values, arithmetic on signed values), and their compound forms (`&=`, `|=`, `^=`, `<<=`, `>>=`) work on integer targets.

### Calls

A call invokes a function with evaluated arguments ([functions](#functions)); method calls use `.` ([methods](#methods)). Channel receive (`<-c`) and coroutine start (`co fn(...)`) are covered in [coroutines](#coroutines) and [channels](#channels).

List, map and struct literals, and call argument lists, allow comments between items and a trailing comma before the closing delimiter without changing the value or arguments.

### Format strings

`format(format, values...)` builds a string and `print`/`println` render directly, sharing a runtime renderer for `{}` placeholders, `{:spec}` specifications and `{token}` colour/style/date tokens.

```text
name = "Molly"
println("hello {}, you have {} messages", name, 3)   // hello Molly, you have 3 messages
line = format("{:08x} {:.2f}", 255, 3.14159)          // 000000ff 3.14
```

`{}` renders the next value with its default format: decimal integers, `%g` floats, `true`/`false` booleans, and verbatim strings/errors. `{{` and `}}` emit literal braces; `%%` emits a literal `%`.

`{:spec}` accepts flags (`-` left-justify, `+` show sign, ` ` space for positive, `0` zero-pad, `#` alternate form), an optional width, an optional `.precision`, and one verb:

```text
d u     decimal (signed / unsigned)
x X     hexadecimal (lower / upper)
o b     octal, binary
f e E g G   floating point: fixed, scientific, general
c       the value as a character (code point)
s       string
t v     boolean, or the default rendering
```

A spec without a verb (e.g. `{:-8}`) applies width and alignment to the default rendering.

`{token}` emits ANSI escapes matching the [climate `fx`](https://github.com/grimdork/climate) formatter: the eight colours (`{red}` … `{white}`), `{grey}`/`{gray}`, `bright*` and `bg*`/`bgbright*`, styles (`{bold}`, `{dim}`, `{italic}`, `{underline}`, `{blink}`, `{inverse}`, `{hidden}`, `{strike}`), semantic aliases (`{danger}`, `{warning}`, `{info}`, `{success}`, `{muted}`), indexed colours (`{fg:0}` … `{fg:255}`, `{bg:0}` … `{bg:255}`), and `{@}`/`{reset}`. Date/time tokens render the wall clock: `{date}`, `{tzdate}` (local, or UTC with `{tzdate:utc}`), `{time}`, `{stamp}`, `{year}`, `{day}`, `{month}`, `{monthnum}`, `{dow}`, `{hour}`, `{min}`, `{sec}`, `{tzoffset}`, `{tzsecs}`, `{tzname}` and `{logstamp}`.

`print`/`println` strip colour tokens when stdout is not a terminal or `NO_COLOR` is set, whereas `format()` always emits them for predictable output. Literal format strings are checked at compile time: unknown verbs or tokens, unbalanced braces and placeholder count mismatches are errors.

### Conversions

Numeric type names act as explicit conversions: `byte(value)`, `int8(value)`, `int16(value)`, `int32(value)`, `int64(value)`, `rune(value)`, `int(value)`, `uint8(value)`, `uint16(value)`, `uint32(value)`, `uint64(value)`, `uint(value)`, `uintptr(value)`, `float32(value)`, `float64(value)` and `float(value)`. They accept strings, numbers and booleans; strings parse in base 10 and return zero if not a complete number. Integer narrowing keeps low bits and sign-extends signed results, and `float32` rounds via IEEE binary32 (e.g. `byte(-1)` is 255, `byte(256)` is 0, `int8(255)` is -1). `parseInt(s)` and `parseFloat(s)` parse with base-0 rules (accepting `0x` hex and `0` octal) and report failure instead of returning zero.

```text
n, ok = parseInt("0x2A")   // n = 42, ok = true
v, ok = parseFloat("1.5")  // v = 1.5, ok = true
x = int("42")              // x = 42
```

### Built-in functions

Language intrinsics require no imports; higher-level time and formatting APIs are in the [time](reference/time.md) and [text](reference/text.md) references.

- `print(...)` / `println(...)` — print with `{}` formatting for `string`, `error`, `int`, `uint`, `float`, `bool`, lists (`[value1, value2]`, strings quoted/escaped) and maps (`{key: value}`, sorted by rendered key). Literal `%` is escaped automatically; a single non-literal scalar prints directly (`println(value)`), and placeholder and value counts must match.
- `error("message")` — construct an `error` value.
- `new Type` / `new(Type)` — allocate a struct, class, collection or channel; `make([]T, len[, cap])` and `new([]T, len[, cap])` pre-allocate a list ([structs and classes](#structs-and-classes), [lists](#lists), [channels](#channels)).
- `free(obj)` — consume and release a supported class, union value, list, map, set, channel, mutex, waitgroup or buffer handle. Unions use raw value storage rather than reference counting, so freeing a named union consumes that binding while other copies stay independent.
- `move(value)` / `take(value)` — explicitly consume a variable and transfer ownership, invalidating the source ([ownership and transfers](#ownership-and-transfers)).
- `share(value)` — create another managed handle to a shareable reference.
- `detach(id)` — consume a coroutine handle and let it outlive its scope ([coroutines](#coroutines)).
- `close(c)` — close a channel.
- `cancel(id)` — request coroutine cancellation without waiting ([coroutines](#coroutines)).
- `wait(id)` — block until a coroutine finishes; `wait(id, timeout)` waits up to `timeout` ms (non-negative integer; `0` polls immediately) and returns `bool` ([coroutines](#coroutines)).
- `cancel(id, timeout)` — request cancellation and return `true` only if the coroutine finishes within `timeout` ms; `false` leaves the handle available for a later wait.
- `[a, b, c]` — build a list, inferring element type ([lists](#lists)).
- `len(c)` — element count of a list, map or set, or byte length of a string ([lists](#lists)).
- `cap(c)` — capacity of a list ([lists](#lists)).
- `clear(c)` / `c.clear()` — empty a list, map or set in place while keeping its allocated capacity and releasing managed elements ([lists](#lists), [maps](#maps), [sets](#sets)).
- `truncate(list, n)` / `list.truncate(n)` — shrink a list in place to length `n` while keeping its capacity; traps if `n < 0` or `n > len(list)` ([lists](#lists)).
- `type(x)` — type name of `x` as a string ([type queries](#type-queries)).
- `x.str()` — convert string, number or boolean to string.
- `str(bytes)` — convert `[]byte` to string; `str(bytes, start, count)` converts a slice; `str(s)` makes an owned string copy (including from a `strView`).
- `strView(source, offset, count)` — create a zero-copy, non-escaping borrowed `string` view over a named `[]byte` or `string` variable or field; clamps out-of-range bounds safely to an empty view ([ownership and transfers](#ownership-and-transfers)).
- `exit(code)` — terminate with status `code`.
- `argv` — command-line arguments as `[]string`, excluding program name (like Go's `os.Args[1:]`), available without import.
- `Progname()` — program name (`argv[0]`) as string, or `""` if unavailable, available without import (`os.Progname()` remains after importing `os`).
- `build.Time()` — compile time ([compile-time code](#compile-time-code)).
- `build.Version()` — git version of the built source ([compile-time code](#compile-time-code)).

## 4. Functions and control flow

### Functions

Functions use `fn` with zero or more typed parameters (each explicitly typed, e.g. `fn Div(a:int64, b:int64)`) and zero or more return types.

```text
fn Divide(a:int64, b:int64) int64,error
{
	if b == 0 { ret 0, error("division by zero") }
	ret a / b, nil
}
```

Visibility follows Go: lowercase names are module-private, uppercase names are public. Cross-module calls to lowercase functions are compile-time errors (`cannot call 'whatever' from module 'm'`), except for the `runtime` prelude and language intrinsics (`println`, `strbytes`, `atoi`, etc.).

Multi-value returns must be assigned together; using a multi-return call as a single expression is a compile-time error.

Return types follow the parameter list; unspecified return values default to zero or `nil`. `ret` returns values matching the declared return types; `exit(code)` terminates the process with the given status.

### Function values and anonymous functions

Functions are first-class values. A function type is `fn (paramTypes) returnTypes` (parameter names are optional and ignored). A bare function name in value position is a *function reference*; an inline `fn (params) results { body }` is an *anonymous function*.

```text
fn apply(f:fn (int64) int64, x:int64) int64 { ret f(x) }
f = fn (x:int64) int64 { ret x * 2 }
```

Function values are called directly (`f(args)`, `f[i](args)`, `obj.field(args)`), match structurally, are reference-counted and default to `nil`. Calling `nil` aborts with a diagnostic; comparing against `nil` tests the data slot.

Anonymous functions *capture by value*: each referenced outer variable is copied into the closure at creation, so inner writes affect only the copy (shared mutable state passes through copied class references). Captures allow scalars, strings, lists, maps, classes and function values, but reject pooled variables and plain structs. `self` is unavailable inside anonymous functions—pass the object reference explicitly.

Nested anonymous functions copy captures from their enclosing closure's copies, keeping each level's state distinct. A returned closure stays alive until its last reference is released.

Limitations: methods cannot be taken as values (`obj.method`), generic functions cannot be referenced directly (wrap in an anonymous function), and `co` cannot start an indirect call.

### Variadic parameters

Only the final parameter of a function or method may be *variadic* (`nums:...int64`), gathering any trailing arguments into a fresh caller-owned list inside the callee (empty if none are passed). Inside the callee it behaves as an ordinary list (`len`, indexing, iteration).

```text
fn Sum(nums:...int64) int64 { ret len(nums) }
xs = [1, 2]
n = Sum(xs...)
```

Fixed parameters are still required. An existing list followed by `...` (`nums...`) *spreads* through as the final argument instead of packing elements, so a spread call passes exactly fixed + 1 arguments.

Variadic tails combine with methods, [function values](#function-values-and-anonymous-functions) (e.g. `fn (...int64) int64`) and [generic functions](#generic-functions) (inferring a type-parameter element type from the call tail).

### Generic functions

Type parameters in brackets after `fn` name bind at each call site and may appear anywhere a concrete type may.

```text
fn Identity[T](value:T) T { ret value }
fn Width[T:integer](value:T) int64 { ret T.width }
x = Identity[int64](42)
```

A parameter may carry one numeric constraint: `integer` (signed and unsigned integers), `signed`, `unsigned`, or `numeric` (integers plus floats). Aliases (`byte`, `rune`, `int`, `uint`, `uintptr`) use their underlying types. Constraints are checked for both explicit and inferred type arguments.

Inside a constrained body, `T.width` gives the specialised bit width (`int64`), and `T.signed` (`bool`, for `integer`/`signed`/`unsigned`) gives signedness. Both resolve at monomorphisation without runtime reflection.

Calls instantiate one monomorphic copy per distinct tuple of type arguments, shared across identical instantiations (e.g. calling `Identity[int64](1)` twice compiles once). Type arguments are given in brackets or inferred from argument types; every type parameter must be resolvable or compilation fails. Bracket-call syntax is reserved for instantiation (`[xs[0]]` is always a list literal, never a type application). Multiple type parameters, nested type-parameter arguments, self/cross-generic calls and generic variadic tails are supported.

### if / else

`if` needs no parentheses, and single-statement bodies may omit braces.

```text
if x == y { act() } else { other() }
if done break
```

`else` is supported; boolean expressions use short-circuit `and`/`or` and unary `!`.

### Loops

Loops support `break` (exiting the innermost loop or `match`) and `continue` (next iteration).

```text
for i=0; i<5; i+=1 {}  // classic
for count<3 {}          // while
for n {}                // nonzero/non-nil
for {}                  // infinite
for x=0:9 {}            // inclusive range
for x=list {}           // elements
for i,x=list {}         // index and element
for i,c="hello" {}      // byte offset and rune
for key,value=entries {}
for value=channel {}
```

Range loops (`a:b`) step by 1 inclusively. List loops iterate elements (optionally with index); map loops bind key and value; nil list or map loops run zero times. Indexed string loops bind each rune and its byte offset (advancing by rune width). Channel loops receive until closed ([channels](#channels)).

### match

`match` dispatches by value using comma or `|` case lists and never falls through. Statement cases hold blocks with `default` or `?` as wildcard; expression cases yield values with `?` (or `default`) as wildcard.

```text
match x
{
	case 1, 2: act()
	default: other()
}
message = match status { 200: "OK"; 400 | 401: "Bad"; ?: "Other" }
match shape { Circle(c): use(c); ?: other() }
```

At the top level of a case, `|` separates alternatives; bitwise OR remains available in parentheses, e.g. `case (400 | 401):`.

For an interface subject, a case may name a concrete type and binding variable, running when the dynamic type matches and binding that concrete type ([interfaces](#interfaces)).

### Result patterns

Fallible calls returning `(value, error)` can match `OK`/`Err` patterns:

```text
match db.Connect()
{
	OK(conn):
		println("connected with {}", conn)
	Err(e):
		println("connect failed: {}", e)
}
```

One-slot forms bind the value or error; two-slot forms are also accepted with `_` for the unused slot (`OK(value, _)`, `Err(_, problem)`).

### defer

`defer` schedules a call or block to run on function return in reverse registration order (each execution registers another callback, including inside loops). `defer each` inside a loop runs at the end of each iteration.

Free bindings in a deferred action—including function-valued callees—are read when the action executes, so reassignments before cleanup are visible, as are deferred writes to later cleanups. (Ordinary anonymous functions still capture at creation.)

```text
defer file.close()
defer { finish() }
for item=items { defer each item.release() }
```

## 5. Ownership, memory and interoperability

### Ownership and transfers

Parameters borrow by default: the caller keeps ownership and the callee receives non-consuming access without retaining or extending lifetime. Writing `borrow T` makes this contract explicit. Values escaping a borrow must be retained or promoted into an owning destination or managed handle before the borrow ends.

Results are owned by default. `borrow T` declares a result valid only for its source's lifetime, and `borrow(source) T` names the parameter that keeps it valid (including `borrow(self) T` on class methods returning a field, element, or derived local such as a map lookup rooted in `self`; the analyser rejects newly allocated values or values from other sources). While a `borrow(self)` result is live, callers may invoke other read-only methods on the same receiver, while mutating methods and field writes are rejected until after the borrowed local's last use. `strView(source, offset, count)` produces a stack-allocated borrowed `string` view tied to its named source binding; views cannot be returned, assigned to existing variables, passed to owning parameters, or stored in owning containers or literals (copy with `str(view)` to escape).

A consuming parameter is `take T` (consuming the argument at the call). `shared T` marks a shareable managed reference, while `weak T` is a persistent, zeroing, non-owning class field; neither has borrow semantics. Use `move(value)`/`take(value)` to transfer ownership explicitly (invalidating the source; later uses are diagnosed) and `share(value)` to create another managed handle. `free(value)` also consumes its argument for types supporting explicit destruction. Ordinary assignment stays non-consuming in automatic mode.

`@manual` enables explicit ownership checking for a function or module; `@auto` restores automatic cleanup for a function inside a manual module (automatic is the default). See [memory management](#memory-management) and [memory.md](memory.md) for pool lifetime and coroutine ownership rules.

### Memory management

Ownership and transfers follow the parameter, result and storage contracts above.

`@manual` requires accounting for every owned value and coroutine handle (string and function-value local storage remains compiler-managed since they have no `free`). `@auto` overrides manual mode for a function. A lexical `pool { ... }` block defines a lifetime boundary with optional named allocators (`name.new T`) and `heap.new T` for explicit heap allocation. Pooled values cannot escape via returns, fields, closures, channels or detached coroutines. (The function-level `@pool` directive has been removed; use a `pool { ... }` block.) Builds compiled with `--memory=arena` use a bump-pointer arena allocator and may reclaim phase allocations in O(1) via `stdlib/mem` (`mem.Mark()` / `mem.Rewind()` on the active arena, or independent slab-owning arenas via `mem.NewArena()`, `mem.SwitchArena()`, `a.Mark()` / `a.Rewind()`, `a.Reset()`, and `a.Destroy()`), with `mem.Permanent` / `mem.EnterPersistent` / `mem.ExitPersistent` routing long-lived allocations to a persistent tier unaffected by rewinds or destroys:

- **Lifetime contract (`Rewind` vs. `Reset` vs. `Destroy`):** `Rewind(mark)` resets the arena's bump cursor and moves newer chunks to its warm freelist without `munmap` (keeping inner loops zero-syscall); `Reset()` rewinds the arena to empty while keeping at most one 4 MiB chunk warm and unmapping extra chunks and large direct blocks; `Destroy()` unmaps all chunks and direct blocks back to the OS immediately (and automatically reverts the active arena to the global arena if `Destroy()` is called on the currently active arena).
- **Coroutine affinity and precedence:** Active arena selection is stored per coroutine (with a process-global fallback outside coroutines), so `mem.SwitchArena(a)` stays local to the current coroutine and follows it across worker threads without affecting sibling tasks. Allocation routing follows strict precedence: (1) explicit persistent mode (`mem.EnterPersistent()` / `mem.ExitPersistent()` or `mem.Permanent(...)`), (2) an explicitly selected independent `mem.Arena` (`mem.SwitchArena(a)` with `a != nil`), (3) the persistent fallback for spawned `co` coroutines with no independent arena selected (shielding the global bump arena from unsynchronised concurrent bumps), and (4) the global bump arena.
- **Escape hazard:** Any allocation made while an arena is active—including growing a slice, map, or set whose header lives outside that arena (such as a module-level, mutex-protected, or outer-phase container)—places the newly allocated backing buffer inside the currently active arena. Bracket such mutations with `mem.EnterPersistent()` / `mem.ExitPersistent()` (or switch back to the owning arena first), and copy any incoming scratch-arena strings or slices before storing them, so the stored values and backing buffers are not invalidated when the scratch arena is rewound, reset, or destroyed.

See [memory.md](memory.md) for the full model, escape rules and debugging, and [Getting Started](getting-started.md#compiler-options) for nil analysis and diagnostic options.

### Raw memory primitives

Address-based primitives: `rawAlloc(size)`, `rawRealloc(address, newSize)`, `rawFree(address)`, `rawMemset(address, value, count)`, `rawMemcpy(dst, src, count)`, `rawMemcmp(a, b, count)`, `rawCopyToBytes(srcPtr, dstSlice, count)`, `rawCopyFromBytes(dstPtr, srcSlice, count)`, `rawAddr(value)`, `rawWrap(address)`, `rawLoad(address, offset)`, `rawStore(address, offset, value)`, `rawCtz64(value)`, `rawLoad8/16/32/64/U64/Ptr(address, offset)`, `rawStore8/16/32/64/Ptr(address, offset, value)`, `rawLoadVolatile8/16/32/64(address, offset)`, `rawStoreVolatile8/16/32/64(address, offset, value)`, `rawDmb()`, `rawDsb()`, `rawIsb()`, `rawAtomicAdd32/64(address, delta)`, `rawAtomicCAS32(address, expected, replacement)`, `rawAtomicLoad32/64(address)`, `rawCpuRelax()` and `rawCallFn(address, argument)`.

Loads and stores use byte offsets and pair `rawAlloc`/`rawFree`. Atomics use `acq_rel` for read-modify-write and `monotonic` for plain loads. `rawCpuRelax()` relaxes the CPU in spin loops, and barriers are Arm64-only. Volatile accesses model device memory and cannot be coalesced or reordered with other volatile accesses. All primitives require an `unsafe` context (`@unsafe` or `unsafe { ... }`), except code loaded beneath the standard-library root. See [raw memory primitives](raw-memory.md) for full signatures, semantics and examples.

`rawLoad` infers its result type from a typed assignment or return context; `rawStore` infers it from its value. Both accept any concrete storable type except `void` and untyped `nil`, use native layout and alignment, and retain loaded managed values (a typed managed store retains its input, releases the overwritten value, then writes). `rawByteSwapN`, `rawClzN`, `rawCtzN`, `rawPopCountN` and the unsigned arithmetic, shift and checked/saturating helpers in [raw memory primitives](raw-memory.md) operate on lanes `N = 8, 16, 32, 64` as `uint64`.

### Shared-library ABI

Library build and installation commands are in [Getting Started](getting-started.md).

At a C-facing boundary, uppercase functions export as `<library>.<function>`, while lowercase functions stay private. C callers link the archive with the Meh runtime; the build emits `<library>.h` beside the library with lowercase C names (such as `daoloth_hello`) and linker labels. Source inclusion via `@inc` remains the normal Meh-to-Meh reuse mechanism.

**Meh shared-library ABI.** A shared library with ABI-safe public functions embeds a `meh-shared-abi/v1` contract recording its schema, shared ABI version, required runtime ABI version, canonical target, module path, layouts and exported signatures:

- **v1:** `int64`, `float64`, `bool` and plain structs composed recursively of those types. Exported structs have canonical layouts, recursive layout hashes and identities combining module path, type name and shared-ABI version.
- **v2:** Class references as opaque `handle` values (passing a stable type ID, not fields or layout). Parameters default to `borrow` and results to `take`; explicit `borrow`, `take`, `shared` or `sync` qualifiers are recorded and must match the consumer.
- **v3:** `string` values (with the external shared runtime): parameters default to `borrow`, results to `take`, recording `mehfn.strRetain` and `mehfn.strRelease`.
- **v4:** Named interface values (with the external shared runtime), recording a stable type ID and hash of sorted method signatures; values carry the provider's data and method table so callers invoke only matching interfaces. Parameters default to `borrow`, results to `take`.
- **v5:** `error` values (with the external shared runtime): nullable managed strings preserving nil, recording string retain/release routines. Parameters default to `borrow`, results to `take`.
- **v6:** Lists, maps and sets (with the external shared runtime), recording concrete generic types and collection retain/release routines. Parameters default to `borrow`, results to `take`.
- **v7:** Channels (with the external shared runtime), recording concrete channel types and `mehfn.chanFree`. Parameters borrow and results transfer sole ownership (consumer frees after use).
- **v8:** `any` and structs with managed fields (with the external shared runtime). `any` is a two-pointer value (runtime-owned box and provider type table with release callback and stable concrete type ID); assertions compare IDs and succeed across images when the consumer knows the payload type, retaining/transferring managed payloads and releasing once. Managed structs pass as pointers to heap-backed values with per-field offset, size, kind, ownership and retain/release rules (nested structs are pointer fields included in the recursive layout hash); value struct parameters/results deep-copy, borrowed results name their source parameter, `take` transfers ownership, `shared` retains an independent owner, and `sync` keeps synchronisation requirements.

Meh ABI exports also carry a stable linker label `meh.abi.<version>.<library>.<name>`. Consumers declare `@dynlib "path"` (resolved strictly relative to the declaring source file) and matching `extern fn` declarations; `mehc` verifies target, ABI versions, signatures and struct layout hashes before linking, rejecting duplicate exports and unmanaged extern signatures.

Hosted declarative builds default to shared `libmeh_runtime` and `libmeh_std`—checking ABIs and compiler version before runtime init—so dynamic libraries share one allocator and scheduler. Only this shared runtime supports crossing class handles, strings, named interfaces, errors, collections, channels, `any` and managed structs. `libmeh_runtime` holds the runtime closure (allocator, scheduler, channels, collections runtime, syscall/host layer); `libmeh_std` holds hosted standard-library modules outside it.

Contracts also record `runtimeDiagnostics` (`0` automatic policy, `1` focused leak tracking, `3` full diagnostics) and `runtimeOwnership` (`none`, `external`, `embedded`, `unknown`). Builds validate each imported library before recording the consumer's cohort (including adapter-inherited ownership): runtime-free libraries can cross diagnostic cohorts, whereas stateful libraries must share the consumer's diagnostic policy and one runtime owner (`unknown` requires a rebuild). Standalone C-facing libraries may embed the runtime, but hosted Meh builds reject a second embedded owner and suggest a shared-runtime rebuild. `mehc check` and `mehc lib abi` still inspect legacy contracts.

These additive fields preserve existing call signatures and layouts; older compilers do not enforce the new policy fields, and diagnostic provider selection and cohort validation require an updated compiler and compatible runtime sources.

### C/C++/Objective-C and Objective-C++ interop

`@use "header.h"` declares a C, C++, Objective-C or Objective-C++ header (relative paths are checked beside the source file). Headers are not parsed; native functions are declared with `extern fn` for C linkage and compiled through a small bridge so native code can see Meh's owned types.

```text
@use "stdio.h"
extern fn puts(s:string) int32
```

An `extern fn` has a signature and no body. All parameters are borrowed—the C callee must not retain or free them, and `take` is disallowed on raw C extern parameters:

- Numerics and `bool` pass by value.
- `string` passes as `char*`; returned `char*` is copied into a managed string (null becomes `""`).
- `error` behaves like `string`, except a returned null pointer becomes `nil` (preserving `if e != nil`).
- `list` passes as a borrowed `meh_list*` and returns as an adopted `meh_list*` (with the element release stub attached so refcounted element lists release elements when freed).
- Plain `struct` passes and returns **by value**; `meh_bridge.h` emits the matching C `typedef struct` with managed fields (`string`, list, map, class, interface) held as pointers.
- `map` passes as a borrowed `meh_map*` and returns as an adopted `meh_map*`.
- `interface` passes and returns as a two-pointer value (concrete class reference and compile-time method table; C cannot construct an interface, only return one it received).
- Class and channel results are adopted from the returned pointer.
- Channels, mutexes (`void*`), waitgroups (`void*`) and buffers (`void*`) keep explicit-handle ownership (`meh_chan*` for channels): bind fresh handles to a variable and free once after borrowed uses finish. A borrowed explicit-handle result aliases its declared source.

Multi-result `extern fn` declarations (e.g. `extern fn Divide(a:int64, b:int64) int64,error`) compile to a final out-struct pointer in C (`void Divide(int64_t a, int64_t b, meh_ret_Divide *out)`). `meh_bridge.h` defines `meh_ret_<name>` with fields `f0`, `f1`, … in order plus the prototype so C cannot drift from the declaration; Meh allocates the buffer, calls the function and converts each field back.

**Providing native implementations.** Top-level `*.c`, `*.cpp`, `*.cc`, `*.m` and `*.mm` files next to the Meh file (or in the project directory) are compiled and linked automatically (`.m` with `-x objective-c`, `.mm` with `-x objective-c++`). Objective-C input is supported only when the compiler runs on macOS (even for cross targets); `@impl objc` accepts only `.m`, `@impl objcpp` only `.mm`, and Objective-C classes, messaging, ownership and types are outside the Meh ABI. Darwin executables and shared libraries with Objective-C input link `-lobjc` automatically; static archives do not link `-lobjc` or frameworks (consumers must supply them).

`meh_bridge.h` exposes `meh_str`/`meh_list` layouts, opaque `meh_chan` and `meh_map`, `meh_interface` (data/itab pointers), plain-struct C typedefs, map accessors (`meh_map_new`, `meh_map_set`, `meh_map_get`, `meh_map_delete`, `meh_map_len`, `meh_map_iter`, `meh_map_retain`, `meh_map_release`) and allocator routines (`meh_alloc`, `meh_alloc_bytes`, `meh_retain`, `meh_release`, `meh_list_new`, `meh_str_new`, `meh_chan_new`), which native code returning managed values must follow.

Target-specific source files ending in `_<os>.meh`, `_<arch>.meh` or `_<os>_<arch>.meh` are selected for matching builds (combined OS/arch takes precedence over single suffixes, which take precedence over unsuffixed files); non-matching variants are excluded before module analysis.

Sets, unions, `mutex` and `waitgroup` have Meh-owned policies and representations. The remaining C boundary is the native kernel (allocation, context switching, scheduling, parking, stack growth, select bookkeeping and OS calls).

## 6. Concurrency and synchronisation

### Coroutines

`co fn(...)` starts a coroutine with any number of arguments and returns its coroutine id. In automatic code, a coroutine is scoped to its lexical lifetime and joined before the scope exits even if the id is discarded; `wait(id)` joins explicitly.

```text
pool
{
	state = new State
	task = co Process(state)
	wait(task)
}
```

`cancel(id)` requests cancellation: coroutines parked on a channel, `select`, mutex or waitgroup are unlinked and completed by the scheduler, while running ones observe the request at their next scheduling boundary. `cancel` does not wait for arbitrary user cleanup—use `wait(id)` or `cancel(id, timeout)` when a completion barrier is needed, and use `defer` and explicit handles for external resources on cancellation paths.

`detach(id)` consumes a scoped handle so the coroutine can outlive its scope. Detached coroutines may receive moved values, safe shared values and runtime handles, but cannot capture lexical borrows or pooled values. In `@manual` code every coroutine handle must be waited, cancelled, detached or moved explicitly. Detaching removes only the *scope's* join obligation: a running detached coroutine keeps its worker alive, so process shutdown still waits for it.

Lexical `pool` blocks wait for scoped coroutines before releasing pooled values, keeping pooled arguments valid for the child's lifetime (detaching such a child is a compile-time error). (The function-level `@pool` directive has been removed.)

Coroutines use M:N scheduling over a worker thread pool (defaulting to CPU count, configurable via `MEHPROCS`); blocking on a channel, `select` or `wait` parks the coroutine and yields its worker. Raw blocking syscalls occupy a worker until the kernel returns, so `MEHPROCS=1` cannot make progress while a coroutine is blocked that way.

Shallow coroutines start in dense arena slots and migrate to private growable stacks (within a bounded reservation) when needed, supporting deep recursion without upfront stack sizing. The compiler records live stack-address slots so the runtime can relocate them on stack growth. `MEH_STACK_SIZE` (bytes) sets the initial private commit and `MEH_STACK_LIMIT` (bytes) sets the reservation. Stack memory is not scrubbed on ordinary transitions; `MEH_CORO_SECRECY=clear` enables bounded stale-storage clearing (see [Coroutine secrecy](coroutine-security.md)).

### Channels

Channels carry values of one element type (`chan[T]`), unbuffered (`new(chan[T])`) or with an `N`-slot buffer (`new(chan[T], N)`).

```text
c = new(chan[int64])        // unbuffered
b = new(chan[int64], 3)     // buffered, 3 slots
```

Sends block when full or unaccepted; receives block when empty. `close(c)` closes a channel, after which receiving from an empty channel yields the zero value. `for v=c` receives until closed.

`x = <-c` receives into `x`, a bare `<-c` discards the value, and `c <- v` sends `v` ([loops](#loops), [select](#select)). Channel operations participate in ownership: values transfer through channel element storage, pooled values are rejected if the channel can outlive their pool, and `move`/`take` consumes the sender's variable (ordinary sends keep automatic-mode values usable according to their element type).

### select

`select` waits on multiple channel operations, evaluating every case's channel and value on entry, then blocking until a case is ready (choosing ready cases in deterministic round-robin order). A `default` case runs immediately if nothing is ready, making the `select` non-blocking.

```text
select
{
	case c <- x: {}   // send
	case y = <-c: {}  // receive into an existing variable
	case <-c: {}      // receive, discarding the value
	default: {}       // runs only if nothing else is ready
}
```

Each `case` body is a single statement or block.

### Mutex and the memory model

A `mutex` (`new(mutex)`, not reference-counted, released with `free(m)`) protects mutable state shared across coroutines, including across OS threads, and may be stored in structs or passed to functions and coroutines.

- `m.lock()` — acquire the mutex, parking the coroutine if held (re-locking a held mutex triggers deadlock detection).
- `m.unlock()` — release the mutex to one waiting coroutine (unlocking an unheld mutex is undefined behaviour).
- `m.trylock()` — try to acquire without blocking; returns `true` on success (must be paired with `unlock()`, never call `unlock()` on `false`).

There is no lock guard: pair `lock()`/`unlock()` manually, ideally with `defer` ([defer](#defer)).

**Memory model.** Channels, mutexes, waitgroups and coroutines define synchronisation: a successful send synchronises-with its matching receive, `m.unlock()` synchronises-with the next `m.lock()`/`trylock()` acquiring `m`, waitgroup completion synchronises-with `join()`, and a finished coroutine synchronises-with `wait()`. Writes before a synchronising operation are visible after the matching acquisition. Unsynchronised concurrent reads/writes of the same memory are data races with unspecified results; `mehc --race` detects them dynamically on supported native targets without altering semantics. Copying a mutex-bearing struct copies its handle, so copies share the underlying lock.

The contextual qualifier `sync[T]` marks a managed reference for synchronised sharing (validated by the compiler) without creating a lock or guard; `shared T` similarly marks a shareable managed reference. Normal code still pairs `lock()`/`unlock()` explicitly.

**Shared references across coroutines.** Passing a `class`, `map`, `set`, or slice (`[]T`) to `co` shares the underlying reference without implicit deep-copying. Concurrent reads of immutable structures are safe, but any write—including lazy cache population on a shared `class` field or map—without external synchronisation is a data race; clone mutable per-worker maps/slices before spawning workers or protect shared mutations with a `mutex`. Under `--memory=arena`, mutex-protected mutations to globals or outer-scope containers must also bracket the write with `mem.EnterPersistent()` / `mem.ExitPersistent()` and copy any scratch-arena strings or slices before storing them.

### WaitGroup

A `waitgroup` (`new(waitgroup)`, not reference-counted, released with `free(wg)`) coordinates a batch of coroutines like Go's `sync.WaitGroup`:

- `wg.add(n)` — add `n` (`n >= 0`) to the counter.
- `wg.done()` — decrement the counter by 1, resuming all waiters at zero (calling at zero is a runtime error).
- `wg.join()` — park until the counter reaches zero (returns immediately if already zero; uncompleted waits trigger deadlock detection).
- `wg.count()` — return the current outstanding count.

All methods are coroutine-safe (atomic count, scheduler-locked waiter list) and park coroutines rather than blocking OS threads.

### Deadlock detection

When no registered coroutine can make progress, the runtime prints blocked wait reasons (channel send/receive, mutex, waitgroup, scoped coroutine waits) and one current backtrace, then aborts instead of hanging (internal addresses/state of every coroutine are not promised).

```sh
runtime: deadlock detected, 2 coroutine(s) blocked:
  main: sending to a channel
  coroutine 1: waiting to lock a mutex
  ... current backtrace ...
```

Pipeline deadlocks often occur when one thread both produces and drains bounded channels; drain output asynchronously in a dedicated coroutine.

## 7. Modules, directives and compile-time execution

### Programs and modules

A module is a directory of `.meh` files each declaring `@mod` with the same one-word lowercase name (unmarked files belong to `main`). A directory cannot mix a program and a library—libraries live in their own subdirectories.

```text
@mod maths
```

The entry point lives in the program's primary module (explicitly named or `main`); top-level execution order across files is unspecified.

Hosted programs declare `fn main()` (exits 0) or `fn main() int64` (or `int`), returning the process exit status after deferred cleanup, child coroutine joins and runtime shutdown. On Unix, shells observe the low 8 bits (257 becomes 1; -1 becomes 255). `exit(code)` terminates immediately and skips deferred cleanup.

Declaration-only libraries have no entry point and do not run top-level code on import. Top-level executable statements are permitted in the primary program module.

### Including modules

`@inc name` imports a built-in or project-local module (`name/` or `name.meh`) and requires qualified access (`name.Symbol`) for exported (uppercase) functions, types and constants; bare references to imported symbols are compile-time errors.

Bare `@inc name` prefers a standard module of that name; otherwise lookup searches the workspace/project root, then the including directory and its ancestors. Use `@inc ./name` for an explicit path relative to the including file. Duplicate `@inc` directives in one file are compile-time errors.

`@testinc name` uses the same resolution and qualification rules, accepted only by `mehc test`, allowing test suites to access lowercase declarations as `name.privateMember` without exposing them unqualified or changing production visibility or linkage.

Directory builds compile sibling files together; explicit relative imports resolve from the including file. See [module-system.md](module-system.md) for resolution, published identities and locking.

A module's own declarations, language builtins and the runtime prelude require no qualifier. Other modules use `@inc` with qualified names:

```text
@inc maths
@inc helpers
@inc ./local/module
```

Published modules use their full identity (e.g. `@inc example.com/acme/cow`) and are qualified by their `@mod` name (`cow.Name`), even when a local path's final component differs. Rename local variables that shadow a required module qualifier.

`@dot` has been removed: replace `@dot path` with `@inc path` and qualify imported functions, function values, globals, constants, types, enums, capabilities and collection element types (e.g. `new([]records.Record)`). Removed directives fail before path resolution, even when unused.

Sibling files in a project belong to the main module and compile together without `@inc`; `@inc` of a file already in the main module is a no-op.

### Compiler directives

Directives begin with `@` and are handled by the compiler:

```text
@mod name    declare the module name
@inc name    include a module
@testinc name include a module's private declarations for `mehc test` only
@use "path"  import a C, C++, Objective-C or Objective-C++ header for extern fn
@link os ... link target-specific libraries or frameworks
@dynlib "path"
             bind matching ABI-safe extern declarations to a Meh shared library
@impl c|cpp|objc|objcpp name "native-source"
@asm os/arch "path.s"
             include a target-qualified assembly asset from the source directory
@embed ["virtual-path"] "path"
             add an immutable file or recursive directory to the program
@embed file|dir|root "virtual-path" "path"
             select a file or recursive directory mapping explicitly
@embed compression "none"|"gzip"
             choose the stored representation for the manifest
@manual      select explicit ownership checking for the following function or module
@auto        restore automatic ownership for the following function
@unsafe      permit raw operations in the following function
@build       run the following block at compile time
```

`@manual`, `@auto` and `@unsafe` apply to the next function, or to the module when placed before `@mod`. Lexical `pool { ... }` and `unsafe { ... }` blocks scope lifetime and safety boundaries (`@pool` has been removed).

- `@asm` validates target and relative asset paths, selecting and compiling assets only for the active target ([assembly embedding](#assembly-embedding)).
- `@embed` resolves source paths relative to the declaring file to build an immutable embedded filesystem ([embedded filesystems](#embedded-filesystems)).
- `@dynlib` resolves paths relative to the declaring file (no project/library directory search) and is available only in the self-hosted compiler ([shared-library ABI](#shared-library-abi)).
- `@link` applies only to the named target OS. Flat imports have been removed; use qualified `@inc` ([including modules](#including-modules)).

### Compile-time code

`@build` compiles and runs a block of Meh code on the host before linking, using the selected backend and its file's imports (even when cross-compiling).

```text
@build { println("GREETING=hello") }
println(build.GREETING())
```

Each non-empty stdout line from `@build` must be `KEY=VALUE` (`KEY` starts with an ASCII letter or `_`, followed by ASCII letters, digits or `_`; values may be empty), exposed as string constants via `build.KEY()`. Keys must be unique across all `@build` blocks; malformed or duplicate output is a build error. Stderr remains diagnostic output.

`build.OS()` and `build.Arch()` return the target identifiers (`none`, `linux`, `darwin`, `freebsd`, `openbsd`, `netbsd`, `wasi`; `x86_64`, `arm64`, `wasm32`, `wasm64`) even inside `@build` on the host. WASI is a distinct platform (`--target wasi/wasm32` or a raw WASI triple). `build.Time()` is the compile time and `build.Version()` is the git version (highest version tag on clean `HEAD`, otherwise `<tag>-dirty` or `dev-dirty`), embedded as constants.

### Embedded filesystems

`@embed` bundles immutable files into the program, resolving source paths relative to the declaring file at load time:

```text
@embed "config.json"
@embed "static/index.html" "web/index.html"
@embed file "logo.svg" "images/logo.svg"
@embed dir "static" "web"
@embed root "assets" "assets"
@embed compression "none"
@embed compression "gzip"
```

The one-string form uses the same relative path as the virtual path (recursively for directories). Two-string forms put the virtual path first and source path second: `file` maps one regular file, while `dir` and `root` recursively map a directory under the virtual root. Paths must be relative with no empty, `.` or `..` components (an explicit source may be `.`) and must stay within the declaring source directory. Directories are walked in lexical order, ignoring non-regular entries, and duplicate virtual paths across the program are rejected.

`compression` selects `none` (raw bytes) or `gzip` (gzip member). The compiler emits immutable records (virtual path, stored bytes, uncompressed size, codec, CRC-32) copied into process-local immutable state at runtime. Gzip decoding is lazy, capped at 64 MiB of decoded data, and verifies size and CRC-32 on first read; malformed metadata, truncation and unsupported codecs are read errors.

The `embed` module provides `Open`, `Readfile`, `ReadfileBytes`, `Exists`, `Isdir` and `Readdir` strictly over embedded data (never the host filesystem), deriving directories from registered paths in lexical order.

### Assembly embedding

`@asm` declares a target-specific native assembly asset passed to the target toolchain and linked into the program (not inline assembly). Non-matching targets are ignored before linking, so one file can cover multiple targets.

```text
@asm darwin/arm64 "asm/add_darwin_arm64.s"
@asm linux/x86_64 "asm/add_linux_x86_64.s"

extern fn addOne(value:int64) int64
println(addOne(41))
```

Unqualified paths resolve relative to the source file (or project root), must exist and cannot use `..`. Targets use `-T` OS/arch names and aliases (`macos`/`darwin`, `arm64`/`aarch64`, `amd64`/`x86_64`). Matching assets compile and link with target flags and sysroot (`-T os/arch` for cross builds).

Assembly entry points follow the `extern fn` ABI, platform symbol spelling and calling convention without automatic Meh ownership, refcounting or managed conversion; use [C/C++/Objective-C and Objective-C++ interop](#ccobjective-c-and-objective-c-interop) when crossing with managed types.

**Native implementation selection.** An `extern fn` may combine C/C++/Objective-C/Objective-C++ fallbacks with target assembly overrides:

```text
extern fn addOne(value:int64) int64
@impl c addOne "native/add.c"
@impl asm darwin/arm64 addOne "native/add_darwin_arm64.s"
```

`@impl c`, `@impl cpp`, `@impl objc` and `@impl objcpp` provide the fallback when no `@impl asm` matches; when `@impl asm` matches, the fallback is skipped so both may define the same symbol without duplicate-symbol errors. Paths must be relative, regular files within the source directory, providing the C ABI symbol (`extern "C"` in C++ where needed). Path-only `@asm os/arch "path.s"` keeps its original behaviour.

Selection is order-independent: identical mappings coalesce, conflicting providers for a symbol/target are rejected, and a fallback file shared by both an overridden symbol and a retained symbol must be split so retaining it cannot reintroduce the override.

### Freestanding ELF builds

For build flags, output formats, startup and linker scripts, see [freestanding AArch64 kernels](../meh/docs/installation.md#freestanding-aarch64-kernels).

Freestanding mode defaults to `runtime=none`—omitting hosted C `main`, argv/env startup, normal runtime assembly and automatic stack growth—and rejects `fn main()`, top-level statements, hosted modules, native C/C++ sources, `@link`, sanitisers and shared/full runtimes.

- `--runtime basic` links a heap-free Arm64 support object with byte-copy routines and local fatal handlers (no linker-symbol or kernel logging requirements). Documented `brk` codes wait for events after breaking: `0x4d00` abort, `0x4d01` arithmetic overflow, `0x4d02` divide by zero, `0x4d03` nil dereference, `0x4d04` bounds failure. Basic mode allows only plain scalar and nested aggregate fields, rejecting classes, weak/managed fields, strings, collections and interfaces in aggregates.
- `--runtime minimal` links a single-threaded Arm64 object with byte-copy helpers and a 16-byte-aligned bump allocator over the linker script's half-open `__meh_heap_start`/`__meh_heap_end` range (exhaustion aborts; `free` is a no-op). It supports ARC for data-only classes and generated destruction for data-only structs, rejecting weak references and managed object fields.

Native Linux/amd64 also supports compiler-generated startup for a parameterless `fn main()` in minimal mode:

```sh
mehc build main.meh --target linux/amd64 \
  --runtime minimal --linker-script heap.ld -o programme
```

An ELF linker is required (`--linker` selects it), using `__meh_heap_start`/`__meh_heap_end` with the same bump-allocator/no-op-free contract. The compiler aligns the stack, calls `main` and exits with its result (0 for void). Data-only classes, scalar calls and native byte routines are supported; hosted providers and imported module initialisation are not.

Unsafe freestanding Arm64 code provides:

- Cache maintenance (`uint64` address and length, line size from `ctr_el0`, ending with `dsb sy`): `rawCacheClean`, `rawCacheInvalidate`, `rawCacheCleanInvalidate`.
- System/control intrinsics (literal string register/symbol names): `rawReadSysReg`, `rawWriteSysReg`, `rawSetStackPointer`, `rawWaitForInterrupt` (`wfi`), `rawExceptionReturn`, `rawSymbolAddress`.
- Trap calls: `rawSmc(function, arg0, arg1, arg2) uint64` (`smc #0` in `x0`–`x3`, returning `x0`, for SMCCC/PSCI) and `rawSvc(number, arg0, arg1, arg2, arg3) (uint64, uint64)` (`svc #0` with number in `x8` and args in `x0`–`x3`, returning `(x0, x3)`).
- Inline assembly escape hatches: `rawAsm("instruction")` with `asmIn("r", value)`, `asmOut("=r")`, `asmInOut("+r", value)` and `asmClobber("cc" | "xN")` (64-bit integer inputs, one output/in-out result, implicit memory clobber), and `rawAsmBranch("template {{taken}}", asmIn(...)) bool` (via internal `callbr`, `true` if taken). Both reject dynamic, hosted, safe, floating-point, pointer, vector and multi-statement uses. Use `rawWaitForInterrupt()` for `wfi`, and `rawAsm("wfe")` / `rawAsm("sev")` for event wait/notify; typed MMIO, barrier, cache and sysreg ops remain preferred.
- `none/arm64` function directives: `@naked`, `@section("name")`, `@align(bytes)` (positive power of two), `@noreturn` and `@unchecked` (requires `@unsafe`; removes only integer division-by-zero guards).

The linker must resolve all symbols into an AArch64 ELF with no dynamic loader and no undefined symbols. Further kernel facilities are separate milestones rather than implicit compiler support.

### WebAssembly and WASI builds

Selecting `--target wasi/wasm32` (or `-T wasi/wasm32`) emits a binary `.wasm` module directly through `mehc`'s built-in WebAssembly code generator, with no LLVM dependency or external sysroot required.

- **Execution model:** WASI Preview 1 (`wasi_snapshot_preview1`) imports provide console I/O (`fd_write`, `fd_read`), clocks (`clock_time_get`), process exit (`proc_exit`), arguments (`args_sizes_get`, `args_get`) and environment access (`environ_sizes_get`, `environ_get`).
- **Linear memory:** Heap allocations use a linear-memory bump-and-freelist allocator backed by `memory.grow`; `stdlib/mem` arena calls compile as safe no-ops on WASI.
- **Exports:** Top-level public functions can be called from a WASI runtime (such as `wasmtime`) or a browser JavaScript host shim alongside `_start`.
