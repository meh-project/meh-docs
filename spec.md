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

Meh source files use the `.meh` extension and are UTF-8 text.

- Parentheses are used only to force operator precedence and for function-call argument lists; they are not required around conditions.
- A statement ends at a line break. Semicolons are optional, and when present allow several statements on one line.
- Blocks are delimited by braces. The opening brace may sit at the end of a line or on its own line.
- Like Go, no headers are required: every exported name has a single source of truth.

Comments are C/C++ style.

```text
// line comment
/* block comment */
```

### Documentation comments

A documentation comment is the block of `//` lines immediately above a
top-level declaration. It describes the exported function, method, constant,
type or interface that follows it, and is collected by documentation tooling
(`mehc docs`, `docs.Generate`).

```text
// Adds two integers.
fn Add(a:int64, b:int64) int64 { ret a + b }
```

- The block must be contiguous: every line directly above the declaration is
  part of the documentation comment, and nothing else may sit between the block
  and the declaration. Blank lines separate a documentation comment from the
  declaration, disconnecting it.
- The `//` marker (and one following space) is stripped when the comment is
  read.
- A comment trailing on the same line as a declaration is not a documentation
  comment.
- A `//` line containing only the marker is treated as a paragraph break.

### Identifiers

Identifiers are alphanumeric words starting with a letter or underscore. The first letter of a function name controls visibility ([functions](#functions)).

### Keywords

The authoritative keyword list is maintained in
[Reserved words](reserved-words.md).

Ownership words are contextual rather than globally reserved: `take`,
`borrow`, `shared`, `weak`, `sync`, `pool` and `unsafe` are recognised
where a type, allocator or safety boundary is expected. The directives
`@manual`, `@auto` and `@unsafe` likewise do not reserve their bare spellings as
identifiers.

### Literals

- Integer literals default to `int64`, and may use `0x`/`0X` (hex), `0o`/`0O` (octal) or `0b`/`0B` (binary) prefixes: `0xFF`, `0o644`, `0b1010`.
- Float literals contain a decimal point or exponent and default to `float64`. Decimal values round to binary64 using nearest, ties-to-even rounding, including subnormals and zero on underflow and infinity on overflow.
- String literals are double-quoted and support the escapes `\e`, `\n`, `\r`, `\t`, `\\`, `\"`; `\e` is the ESC byte.
- Rune literals are single-quoted and contain exactly one Unicode code point after decoding escapes. They support the string escapes plus `\'` for an apostrophe, and have type `rune` (`int32`). Empty and multiple-code-point rune literals are errors.
- The keywords `true`, `false` and `nil` are boolean and null literals.

A declared type is range-checked against the literal: `small:int8 = 7` is accepted, `tooBig:int8 = 300` is a compile-time error.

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

The grammar uses an EBNF-like notation. Alternation is written `|`, optional elements as `[ ... ]`, repetition as `{ ... }`, and grouping as `( ... )`. Terminal tokens are quoted. The productions below are representative rather than exhaustive; they describe the constructs this specification covers, and the compiler is the final authority on accepted syntax.

The document uses the terms *program*, *module*, *declaration*, *statement* and *expression* in their conventional sense. A *module* is a unit of source code organised into files; a *program* is a set of modules, one of which — the main module — contains the entry point.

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

`string` holds UTF-8 text; `error` is a string-backed type used for fallible returns. Strings concatenate with `+` and compare with `==`/`!=` by value.

```text
greeting = "Hello, " + name + "!"
if name == "Molly" println("name matches")
```

The byte length of a string is `len(s)` or `s.len()`. String literals are validated as UTF-8. A rune literal (`'é'`) is a single UTF-8 code point and has type `rune` (`int32`). A `for r=s` loop over a string iterates its code points, yielding each as a `rune`; with an index variable (`for i,r=s`) it also yields each rune's byte offset.

```text
count = 0
for r="日本語"
{
	count += 1
}
println(count)   // 3
```

Indexing a string (`s[i]`) returns the byte at that position (`byte`) and is bounds-checked; an out-of-range index aborts with a diagnostic.

### Type queries

`type(x)` returns the type name of a value as a string, and `.str()` converts strings, numbers and booleans to strings.

```text
t = type(name)            // "string"
s = 42.str()              // "42"
println(type(7).str())    // "int64"
```

### Variables and constants

A variable is declared by assignment. The type is inferred unless declared, and a variable is modifiable only with that type.

```text
x:int64          // zero value
x = 3            // assignment
const answer:int64 = 42
a, b = b, a      // parallel assignment
value, _ = f()   // discard one result
```

Omit the value to declare a zero-initialised variable of the declared type, and use the name `_` as a blank identifier to discard a value.

The blank identifier cannot be read as a value. Function and method parameters
may use `_` repeatedly to discard arguments; each argument still follows its
declared ownership rules.

Constants use the `const` keyword and cannot be assigned after declaration.
At module scope, a typed numeric, Boolean or string constant may omit its
initialiser and takes the corresponding zero value. Other module constant types
require an explicit constant initialiser; class instances are not module
constants. A local `const` fixes its binding and may refer to a mutable object.

Variables are lexically scoped. A typed declaration (`x:T = v` or `x:T`) shadows any variable of the same name in an enclosing scope and is an error if one already exists in the same scope, following Go's `var`/`:=` rule. A bare assignment (`x = v`) reuses the nearest existing variable and never shadows; it only declares when no variable of that name is in scope. Blocks — an `if`/`else` body, a `match` or `select` case, or a loop body — introduce a scope, and the variables of a collection or range `for` loop vanish when the loop ends.

A multiple assignment accepts a list of values and assigns them to the listed names left to right, so `a, b = b, a` swaps two variables. Indexing a map in a multiple assignment with two names yields the value and a `bool` telling whether the key is present ([maps](#maps)).

### Structs and classes

Structs are pure value types holding fields only; they cannot define methods. Classes hold fields and methods, live on the heap and participate in reference counting. Memory management is described in [memory management](#memory-management).

```text
struct Point { x:int64; y:int64 }
pair = (7, "seven")
x, name = pair
```

A struct is created with `new Point`, which zero-initialises it. A struct value is stored inline: assigning it copies the fields, passing it to a function or returning it goes by value, and `==`/`!=` compare field by field. Managed fields (a `string`, `list` or class reference) are retained on copy and released when a copy is overwritten or goes out of scope, so the copies are independent; map, channel and mutex fields are shared between copies, as their pointers are copied. Structs cannot contain themselves, directly or transitively, because they are embedded rather than referenced, and a struct value cannot be passed to `free()`.

Tuple literals `(a, b)` are anonymous value aggregates. Their element types are
part of the tuple type, and a tuple can be destructured with a matching
multi-assignment.

Tuple elements are copied with value semantics. Destructuring requires the same
number of names as elements; `_` discards an element.

A bare class variable declaration, `value:Class`, creates a distinct object with
default-valued fields. It calls `init()` automatically only when that method
takes no arguments and returns nothing. An initialiser requiring arguments or
returning `error` is **not called** by a bare declaration. This rule also applies
to local constant bindings and mutable module globals. Explicit `= nil` and
nullable `Class?` declarations retain a nil reference. Class-valued fields remain
nil until assigned; a recursive link does not recursively allocate objects.

Class references may be `nil`; `==`/`!=` compare object identity, so separate instances remain unequal even when all their fields match. Dereferencing a nil reference (member access, method call or field write) aborts with a diagnostic rather than crashing. An un-assigned `string` resolves to the empty string, so it is always safe to read or measure. An un-assigned list is nil but behaves as empty for `len`, `cap` and iteration: its length and capacity are zero, and its loop body runs zero times. Indexing a nil list aborts with a diagnostic. An un-assigned map is nil; reading, writing or measuring a nil map aborts with a diagnostic.

Bare non-nullable set bindings and set fields receive distinct, usable empty
sets. Copying a set reference shares its contents. Nullable `set[T]?` bindings
and fields remain nil until assigned, and may explicitly receive `nil`.
A nil set has length zero, contains no members and iterates zero times;
deleting a member or freeing it is harmless. Adding to nil aborts with a
diagnostic: assign `new(set[T])` before adding. Missing map entries and closed
channels can also produce nil set values with the same safe read behaviour.

Unqualified class fields and container elements own their values. `shared T`
documents a shareable managed reference, while `weak T` is the persistent,
zeroing, non-owning class-field reference and reads as `T?`. A weak field does
not keep its target alive; strong reference cycles are not collected
automatically, so use a weak back-edge or an explicit lifecycle break. A borrow
is shorter-lived access and is not a substitute for a persistent field.

### Methods

Classes may declare methods with an implicit `self` receiver.

```text
class Counter
{
	value:int64
	fn Next() int64 { self.value += 1; ret self.value }
}
```

`new Type` allocates the object, establishes its field defaults and calls its
optional `init` method with the supplied arguments. A class may omit `init`,
define an `init` returning nothing, or define an `init` returning exactly one
`error`. Other initialiser return signatures are rejected.

Running a fallible initialiser requires `value, err = new Type(...)`; a direct
`value.init()` call to that initialiser is rejected. The object
is returned even if `err` is non-nil, with the state reached before the error;
the caller must check the error before relying on successful setup. A bare
`value:Type` is permitted for the same class, but skips that initialiser entirely
and provides only the field defaults. It does not silently discard an error.

An optional `deinit` method runs when the last reference goes away, including
for an object made by a bare declaration. It must therefore handle default or
partially initialised state. It may call instance methods during cleanup,
including nested calls; these calls do not extend the object's lifetime. Its
managed fields are released and its storage is freed after `deinit` returns.
It is called only by the runtime, not directly by source code.

### Extensions

`extend class` adds methods to an existing class from any file, without reopening the class body. Classes are sealed — there is no inheritance — so extending is how new behaviour is attached to a type. `self` is available and the added methods are ordinary methods.

```text
extend class Counter { fn Reset() { self.value = 0 } }
```

An extension may only add methods: no fields, and no `init`/`deinit`, which belong to the class body. Methods are looked up across the class body and all of its extensions; a duplicate method name is a compile-time error. Only classes can be extended — structs are pure data containers. Extending an unknown type is a compile-time error.

### Enums and unions

Enums are lists of keywords with optional values. Without an explicit first value the members start at 0; after an explicit value they continue by one. An enum name can be used as a type annotation; its current representation is `int64`. Constant members can initialise narrower integer types when their values fit.

```text
enum Kind { None; Text=3; Binary }
union Number { i:int32; f:float64 }
variant Result { Value(value:int64); Failure(message:string); Pending }
result = Result.Value(42)
```

Referencing a member works like a sub-namespace: `Files.Text`.

A `union` is a pure data type whose fields share the same storage, sized to the largest field. Fields are plain (non-managed) types, accessed like struct fields; writing one field changes the bytes the others read.

A `variant` is a safe tagged union. Each case has a stable discriminant and
may carry zero or more named payload values. Construct a case with a qualified
case call and use `match` to inspect it.

Variant construction checks the payload count and types at compile time, and
`match` must cover every case exactly once, explicitly or through a wildcard
arm. A case binding has the declared
payload type. Variants are value types: copying one copies its active payload,
retaining managed payloads such as strings, lists, maps, sets, classes and
interfaces; replacing or releasing a variant releases only its active managed
payload. A variant may not be accessed through ordinary union field syntax.
Its zero value is the first declared case with zero-valued payload fields.

`union` remains the unchecked C/FFI representation described above. It has no
discriminant and is therefore not a substitute for `variant` when the active
case must be validated.

### Lists

A list holds a single element type. It is created with the `[...]` literal, which infers the element type from its elements, or with `new([]T)` for an empty typed list. The element type is written `[]T`. Lists grow with `append(list, value)` or the method form `list.append(value)`, are indexed with `[ ]`, and `len(list)` / `list.len()` returns the number of elements and `cap(list)` / `list.cap()` its capacity. Indexing is bounds-checked; an out-of-range index aborts with a diagnostic.

```text
numbers = [1, 2, 3]
append(numbers, 4)
println(numbers[0])   // 1
println(len(numbers)) // 4
println(cap(numbers)) // capacity, at least len(numbers)
```

Lists iterate with `for x=list` or, with an index, `for i,x=list` ([loops](#loops)). A list may be sliced with `a[lo:hi]`, returning a new list of the elements from `lo` up to (but not including) `hi`; the bounds are clamped to the list so an out-of-range slice is safe, and managed element copies are retained in the result.

```text
numbers = [1, 2, 3, 4, 5]
middle = numbers[1:3]    // [2, 3]
```

### Maps

A map associates keys with values and is created with `new(map[K]V)`. The key and value types are written `map[K]V`, Go-style with no comma. Keys must be hashable: numbers, booleans, strings and enums. Values may be any type. Entries are read and written with `[ ]` indexing, removed with `delete(m, key)` or `m.delete(key)`, sized with `len(m)` / `m.len()`, and iterated with a key/value `for` loop.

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

A map with entries is written as a literal with the type head and a body, Go-style (no `new`).

```text
m = map[string]int64{ "a": 1, "b": 2, "c": 3 }
```

### Sets

A set is an unordered collection of unique values, created with `new(set[T])` and populated with `add`; there is no literal form, so a set literal is written as `new(set[T])` followed by `add` calls. Element types must be hashable — numbers, booleans, strings and errors, the same rule as map keys. Members are added and removed with the method forms `s.add(v)`, `s.delete(v)` and `s.contains(v)` — `add` stays an ordinary name so user functions may still be called `add`. Sizes use the established `len(s)` / `s.len()`, and sets iterate with `for x=set` (sets are unordered, so there is no indexed form).

A bare `words:set[string]` declaration also creates a distinct empty set;
this applies to local constant bindings, mutable globals and set fields.
Nullable sets default to nil. Nil sets support empty reads, iteration and
deletion, but `add` requires an allocated set and otherwise reports a diagnostic.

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

Sets hold refcounted keys (strings, classes) by reference and release them when
the member is deleted or the set freed.

### Interfaces

An interface declares a set of method signatures that other types implement. A class satisfies an interface implicitly when it defines every method the interface declares with a matching signature; there is no explicit declaration of conformance.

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

A value of an interface type is a fat pointer holding the concrete class reference and a per-(interface, class) method table. Assigning a conforming class to an interface variable, parameter or return, or storing one in a list, map or channel, boxes it; calling an interface method dispatches through the table at runtime.

The internal method table contains the destructor, the existing method entries,
then a pointer to immutable conformance metadata shared by the concrete class's
interface views. Metadata uses arrays of 64-bit words ordered by qualified
interface identity. This does not change class layout or the two-pointer
interface value. Rebuild affected compilers, binaries and libraries together:
metadata is compatible only between modules compiled together, not independently
compiled libraries or plugins. It exposes no reflection API or runtime registry.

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

An interface may be tested against its concrete types with a type pattern in `match`; the bound variable has the concrete type ([match](#match)). A method that returns a value and an `error` may be consumed with `OK`/`Err` result patterns directly on the interface call, exactly as on a concrete class. Destroying an interface value releases the wrapped class.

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

Members must be distinct interface names. Qualified imported names, such as
`ui.Draggable`, follow the usual import visibility rules. Unknown
names, methods, negative requirements and capability-to-capability composition
are errors. A capability is a compile-time name, not a value type: it cannot be
constructed, stored in a variable, extended with methods or used for dispatch.

`value has Interface` and `value has Capability` produce `bool`. The left operand
must be a class reference, an interface value or literal `nil`; primitives and
inline structs are rejected. The right operand must name an interface or
capability. It cannot be a class, enum, primitive, arbitrary type expression or
runtime value. This restriction is permanent: `has` is not a general reflection
or type-query operator.

```text
if value has Windowing
{
	println("supports dragging and resizing")
}
```

For an interface value, membership describes its dynamic concrete class,
including methods absent from its static interface. Conformance uses the same
structural method-signature rules as interface assignment and includes extension
methods. Every required interface must be satisfied. Nil always yields false,
including a non-empty interface table paired with a nil class pointer. An empty
interface is satisfied by every non-nil class reference.

`has` is contextual at comparison precedence, above `==`, `and` and `or`. Write
the operator on the same line as its left operand; an identifier `has` starting
the next statement retains its ordinary meaning. Existing variables and
functions named `has` remain valid. Normal boolean short-circuiting applies.
The left expression is evaluated exactly once, with its side effects and
ownership preserved even when membership is statically impossible.

A successful check neither narrows the value's static type nor exposes more
methods. Use its existing interface methods, or a concrete `match` binding
([interfaces](#interfaces)), as appropriate. Statically impossible checks fold to
false; successful checks of known classes reduce to a nil check unless
non-nullness is proven. Dynamic checks guard nil before reading the shared
class metadata described above.

Capabilities also constrain generic arguments.

```text
fn arrange[T:Windowing](value:T)
{
	value.Drag(10, 20)
	value.Resize(640, 480)
}
```

Both explicit and inferred arguments must satisfy every required interface.
Concrete classes are checked structurally. An interface type argument is accepted
only when its declared methods guarantee every requirement; hidden capabilities
of a particular runtime object cannot satisfy a compile-time constraint.
Qualified constraints such as `T:ui.Windowing` are supported. Numeric constraints
and generic numeric type properties retain their existing meanings.

These checks create no runtime capability objects, dispatch tables or registry.
Shared metadata is private to modules compiled together: rebuild affected
binaries and libraries together, and do not exchange it with independently
compiled libraries or plugins. The script interpreter applies the same
structural class-membership rules for its supported class and interface values;
it does not emulate native metadata.

See the [§13.1 tutorial](tutorial/13.interfaces.md#131-capabilities-and-has) and
the [complete example](../meh/examples/types/capabilities.meh).

## 3. Expressions, operators and conversions

### Operands

The primary operands are literals ([literals](#literals)), identifiers, calls, member access (`object.field`), channel receive (`<-c`), and coroutine start (`co fn(...)`).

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

Arithmetic, comparison and logical operators require compatible operand types. Compound assignment (`+=`, `-=`, `*=`, `/=`, `%=`) works on variables, fields and indexed elements when the corresponding operator is defined; `+=` also concatenates strings. `%` is the integer remainder. Integer division and remainder by zero abort at runtime; floating-point division follows IEEE-754, including signed infinities and NaN. String `+` concatenates. The bitwise operators (`&`, `|`, `^`, `<<`, `>>`, `~`) require integer operands; `>>` on an unsigned value is a logical shift, on a signed value an arithmetic shift. Their compound-assignment forms (`&=`, `|=`, `^=`, `<<=`, `>>=`) work on integer targets.

### Calls

A call invokes a function with evaluated arguments ([functions](#functions)). Method calls use the `.` form ([methods](#methods)). Channel receive (`<-c`) and coroutine start (`co fn(...)`) are described in [coroutines](#coroutines) and [channels](#channels).

List, map and struct literals, and call argument lists, may contain comments
between items and may end with a trailing comma before the closing delimiter.
This supports one-item-per-line formatting without changing the value or
arguments produced.

### Format strings

`format(format, values...)` builds a string and the `print`/`println` family renders one directly. Both share a runtime renderer that processes `{}` placeholders, `{:spec}` format specifications, and `{token}` colour/style/date tokens.

```text
name = "Molly"
println("hello {}, you have {} messages", name, 3)   // hello Molly, you have 3 messages
line = format("{:08x} {:.2f}", 255, 3.14159)          // 000000ff 3.14
```

A placeholder `{}` renders the next value with its default representation: integers as decimal, floats with `%g`, booleans as `true`/`false`, and strings/errors verbatim. `{{` and `}}` produce literal braces, and `%%` produces a literal `%`.

The `{:spec}` form takes flags (`-` left-justify, `+` always show a sign, ` ` space for positive signs, `0` zero-pad, `#` alternate form), an optional width, an optional `.precision`, and one verb.

```text
d u     decimal (signed / unsigned)
x X     hexadecimal (lower / upper)
o b     octal, binary
f e E g G   floating point: fixed, scientific, general
c       the value as a character (code point)
s       string
t v     boolean, or the default rendering
```

A spec without a verb (e.g. `{:-8}`) applies only width and alignment with the default rendering.

`{token}` emits ANSI escape sequences for colour and style, matching the vocabulary of the [climate `fx`](https://github.com/grimdork/climate) formatter: the eight colours (`{red}` … `{white}`), `{grey}`/`{gray}`, `bright*` and `bg*`/`bgbright*` variants, styles (`{bold}`, `{dim}`, `{italic}`, `{underline}`, `{blink}`, `{inverse}`, `{hidden}`, `{strike}`), semantic aliases (`{danger}`, `{warning}`, `{info}`, `{success}`, `{muted}`), indexed colours (`{fg:0}` … `{fg:255}` and `{bg:0}` … `{bg:255}`), and `{@}`/`{reset}` to clear attributes. Date and time tokens render the wall clock: `{date}`, `{tzdate}` (local, or UTC with `{tzdate:utc}`), `{time}`, `{stamp}`, `{year}`, `{day}`, `{month}`, `{monthnum}`, `{dow}`, `{hour}`, `{min}`, `{sec}`, `{tzoffset}`, `{tzsecs}`, `{tzname}` and `{logstamp}`.

`print`/`println` suppress colour tokens when standard output is not a terminal or `NO_COLOR` is set; `format()` always includes the escape sequences, so a caller writing to a file gets predictable bytes. Literal format strings are validated at compile time: unknown verbs and tokens, unbalanced braces and placeholder count mismatches are errors.

### Conversions

Numeric type names are explicit conversions: `byte(value)`, `int8(value)`,
`int16(value)`, `int32(value)`, `int64(value)`, `rune(value)`, `int(value)`,
`uint8(value)`, `uint16(value)`, `uint32(value)`, `uint64(value)`,
`uint(value)`, `uintptr(value)`, `float32(value)`, `float64(value)` and
`float(value)`. They accept strings, numbers and booleans. Strings use base-10
parsing and return zero when the input is not a complete number. Integer
narrowing keeps the low bits and sign-extends a narrowed signed result;
`float32` rounds through IEEE binary32. For example, `byte(-1)` is 255,
`byte(256)` is 0 and `int8(255)` is -1. `parseInt(s)` and `parseFloat(s)` parse
with base-0 rules (so `0x` hexadecimal and `0` octal prefixes are accepted)
and report failure instead of silently returning zero.

```text
n, ok = parseInt("0x2A")   // n = 42, ok = true
v, ok = parseFloat("1.5")  // v = 1.5, ok = true
x = int("42")              // x = 42
```

### Built-in functions

Language intrinsics are available without imports. Runtime time and formatting
APIs are documented in the [runtime reference](reference/runtime.md).

- `print(...)` / `println(...)` — print with `{}` formatting. `{}` placeholders are filled from `string`, `error`, `int`, `uint`, `float`, `bool`, lists and maps. Lists render recursively as `[value1, value2]`; string elements are quoted and escaped. Maps render as `{key: value}` entries sorted by their rendered key, making output independent of hash-table order. A literal `%` is escaped automatically. A non-literal single scalar value is printed directly (`println(value)`), and the number of placeholders must match the number of values.
- `error("message")` — construct an `error` value.
- `new Type` / `new(Type)` — allocate a struct/class or channel ([structs and classes](#structs-and-classes), [channels](#channels)).
- `free(obj)` — consume and release a supported class, union value, list, map, set, channel, mutex, waitgroup or buffer handle. A union uses raw value storage rather than a class reference count; freeing a named union consumes that binding, while other copies remain independent.
- `move(value)` / `take(value)` — explicitly consume a variable and transfer ownership; the source is invalid afterwards ([ownership and transfers](#ownership-and-transfers)).
- `share(value)` — create another managed handle to a shareable reference.
- `detach(id)` — consume a coroutine handle and let the task outlive its current scope ([coroutines](#coroutines)).
- `close(c)` — close a channel.
- `cancel(id)` — request coroutine cancellation without waiting for completion ([coroutines](#coroutines)).
- `wait(id)` — block until a coroutine finishes. `wait(id, timeout)` performs a bounded wait and returns `bool`; the timeout is a non-negative integer number of milliseconds, and zero checks immediately ([coroutines](#coroutines)).
- `cancel(id, timeout)` — request cancellation and return `true` only when the coroutine finishes before the non-negative integer timeout in milliseconds; `false` leaves a still-running handle available for a later wait.
- `[a, b, c]` — build a list, inferring the element type ([lists](#lists)).
- `len(c)` — the element count of a list or map, or the length of a string ([lists](#lists)).
- `cap(c)` — the capacity of a list ([lists](#lists)).
- `type(x)` — the type name of `x` as a string ([type queries](#type-queries)).
- `x.str()` — string conversion for strings, numbers and booleans.
- `str(bytes)` — convert an entire `[]byte` to a string; `str(bytes, start, count)` converts the selected slice.
- `exit(code)` — terminate the program with a status.
- `argv` — the program's command-line arguments as a `[]string`, excluding the program name (like Go's `os.Args[1:]`), available unqualified and without any import.
- `Progname()` — the program name (`argv[0]`) as a string, or `""` when unavailable. It is available unqualified and without an import; `os.Progname()` remains as a compatibility spelling after importing `os`.
- `build.Time()` — the compile time ([compile time code](#compile-time-code)).
- `build.Version()` — the git version of the built source ([compile time code](#compile-time-code)).

## 4. Functions and control flow

### Functions

Functions are declared with `fn` and may have zero or more typed arguments and zero or more return types. Each parameter needs its own type, as in `fn Div(a:int64, b:int64)`.

```text
fn Divide(a:int64, b:int64) int64,error
{
	if b == 0 { ret 0, error("division by zero") }
	ret a / b, nil
}
```

Visibility follows Go: a lowercase first letter makes a function private to its module, an uppercase first letter makes it public.

A call from another module is checked for visibility: a call from a different module to a lowercase function is a compile-time error (`cannot call 'whatever' from module 'm'`). The runtime prelude (module `runtime`) and the language intrinsics are exempt, so `println`, `strbytes`, `atoi` and friends stay callable from any module.

A multi-value result must be assigned together; using a multi-return function as a single expression is a compile-time error.

Return types follow the closing parenthesis, and unspecified return variables are zero or `nil` as appropriate. `ret` returns from a function with zero or more values matching the declared return types. `exit(code)` terminates the program with the given status.

### Function values and anonymous functions

Functions are first-class values. A function type is written `fn` followed by its parameter types in parentheses and its result types after them (parameter names are optional and ignored); a bare function name used where a value is expected is a *function reference*, and an inline `fn (params) results { body }` is an *anonymous function*.

```text
fn apply(f:fn (int64) int64, x:int64) int64 { ret f(x) }
f = fn (x:int64) int64 { ret x * 2 }
```

A value of function type is called like any function: `f(args)`, `f[i](args)` for a function stored in a list, or `obj.field(args)` for a function stored in a field. Function types match structurally: `fn (int64) int64` written by the user and the type produced by a reference to a function with that signature are the same type. Function values are reference counted, default to `nil`, and calling a `nil` value aborts with a diagnostic; comparing one against `nil` tests the data slot.

An anonymous function *captures by value* the enclosing variables it references: each captured variable is copied into the closure when it is created, so reads see the copy and writes inside the anonymous function affect only the copy, never the outer variable. Shared mutable state flows through captured class references (copied as references). Captures may be scalars, strings, lists, maps, classes and other function values; capturing a pooled variable or a plain `struct` value is rejected. `self` is not available inside an anonymous function, even one written in a method; pass the object reference explicitly instead.

Anonymous functions may nest: an inner anonymous function's captures are copied from the enclosing closure's copies, so each level carries its own state. A closure returned from a function stays alive as long as any reference to it does, and is released when the last reference dies.

Limitations: a method cannot be taken as a value (`obj.method`), a reference cannot be taken to a generic function (wrap it in an anonymous function), and a coroutine (`co`) cannot start an indirect call.

### Variadic parameters

The last parameter of a function or method may be *variadic*: the declaration writes an ellipsis before the element type (`nums:...int64`), and calls may pass any number of trailing arguments, which the compiler gathers into a list of that element type. Inside the callee the parameter is an ordinary list, so `len`, indexing and iteration work as usual.

```text
fn Sum(nums:...int64) int64 { ret len(nums) }
xs = [1, 2]
n = Sum(xs...)
```

A variadic call passes at least the fixed (non-variadic) parameters; the tail is packed at the call site into a fresh caller-owned list. A call with no tail arguments still passes an empty list.

An argument followed by an ellipsis (`nums...`) *spreads* an existing list into a variadic call, passing it through as the final argument rather than packing its elements. A spread is only valid against a variadic parameter and must be the last argument, so a spread call passes exactly fixed + 1 arguments.

Variadic parameters combine with the other function features: methods may declare a variadic tail, a variadic function may be used as a [function value](#function-values-and-anonymous-functions) (its encoded type carries the marker, e.g. `fn (...int64) int64`), and a [generic function](#generic-functions) may declare a variadic parameter whose element type is a type parameter, inferred from the tail of the call. Only the final parameter may be variadic.

### Generic functions

A function may declare type parameters in brackets after its name. Each parameter names a type that is bound at each call site and may appear anywhere a concrete type may.

```text
fn Identity[T](value:T) T { ret value }
fn Width[T:integer](value:T) int64 { ret T.width }
x = Identity[int64](42)
```

A parameter may carry one numeric constraint: `integer` accepts signed and
unsigned integers, `signed` accepts signed integers, `unsigned` accepts
unsigned integers, and `numeric` additionally accepts floating-point types.
The aliases `byte`, `rune`, `int`, `uint`, and `uintptr` use their underlying
types. A constraint is checked for both explicit and inferred type arguments.

Within a constrained generic body, `T.width` is the specialised width in bits
as an `int64`. `T.signed` is a `bool` and is available only for `integer`,
`signed`, and `unsigned` parameters. Both are compile-time values replaced
during monomorphisation; they do not provide runtime type reflection.

Calling a generic function instantiates a concrete copy of the body per distinct combination of type arguments, so the compiled code is fully monomorphic. Type arguments may be given explicitly in brackets, or inferred from the argument types.

Bracket-call syntax is reserved for instantiation; a bare `[xs[0]]` is always a list literal, never a type application, because collection types cannot be called. Multiple type parameters and type-parameter-bearing parameter types are supported.

Every type parameter must be determinable from an explicit type argument or from the argument types; an inference failure is a compile-time error.

The body of a generic function may call other generic functions, and may call itself, so long as each call's type arguments can be resolved. Instantiations are shared: calling `Identity[int64](1)` twice compiles one copy.

A type parameter may appear as the element type of a [variadic parameter](#variadic-parameters); the concrete element type is inferred from the tail of the call and the whole tail is packed into a list of the instantiated type:

### if / else

`if` needs no parentheses, and a single-statement body may omit braces.

```text
if x == y { act() } else { other() }
if done break
```

An `else` branch is supported. Boolean expressions combine with the short-circuit `and`/`or` operators; `!` negates.

### Loops

Loops come in several forms, with `break` and `continue`.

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

The optimised 1-increment range loop walks every number from `a` to `b`, inclusive.

A loop over a list iterates its elements, optionally binding the index ([lists](#lists)).

Map loops bind each entry's key and value. Loops over nil lists or maps have no
iterations.

An indexed string loop binds each rune and its byte offset (so multibyte runes advance the index by their width).

A loop over a channel receives until the channel is closed ([channels](#channels)).

`break` exits the innermost loop or `match`; `continue` skips the rest of the current iteration.

### match

`match` selects by value with comma or `|` case lists and never falls through. As a statement its cases hold blocks, and the wildcard may be written `default` or `?`.

```text
match x
{
	case 1, 2: act()
	default: other()
}
message = match status { 200: "OK"; 400 | 401: "Bad"; ?: "Other" }
match shape { Circle(c): use(c); ?: other() }
```

At the top level of a match case, `|` separates alternatives; bitwise OR is
still available inside parentheses, for example `case (400 | 401):`.

As an expression the cases yield values, with `?` as the wildcard (`default` is also accepted).

When the subject is an interface value, a case may name a concrete type with a binding; the case runs when the subject's dynamic type matches, and the binding has that concrete type. A `default` or `?` case catches any other type ([interfaces](#interfaces)):

### Result patterns

A fallible call returning a value and an `error` can be matched with `OK`/`Err` patterns that bind the result.

```text
match db.Connect()
{
	OK(conn):
		println("connected with {}", conn)
	Err(e):
		println("connect failed: {}", e)
}
```

The one-slot forms bind the successful value or error respectively. Two-slot
forms are also accepted when the unused result is written as `_`, for example
`OK(value, _)` and `Err(_, problem)`.

### defer

`defer` runs a call or block when the function returns, in reverse registration order. Each execution of an ordinary `defer` registers another callback, including executions inside a loop. `defer each` inside a loop runs when the current iteration exits.

Free bindings in a deferred call or block are read when the action runs, including
a function-valued callee. Reassigning a binding before cleanup changes the value
seen by the action. Deferred writes are visible to later cleanup actions.
Ordinary anonymous functions continue to capture values when created.

```text
defer file.close()
defer { finish() }
for item=items { defer each item.release() }
```

## 5. Ownership, memory and interoperability

### Ownership and transfers

Parameters borrow by default: the caller retains ownership, while the callee
gets non-consuming access for the call. A borrow does not itself retain the
value or extend its lifetime. Writing `borrow T` makes this parameter contract
explicit. If the value must escape the borrow, an owning destination or another
managed handle must retain or promote it before the borrow ends.

Results are owned by default. `borrow T` declares a result valid only for the
lifetime of its source, and `borrow(source) T` names the particular parameter
that keeps that result valid. The analyser requires a source-qualified borrowed
result to return a value from that parameter; newly allocated values and values
from another source are rejected.

A consuming parameter is written `take T`; calling it consumes the argument.
`shared T` describes a shareable managed reference that can be retained
independently, while `weak T` is a persistent, zeroing, non-owning class field.
Neither is the same contract as a borrow. Use `move(value)` or `take(value)`
for an explicit consuming transfer and `share(value)` to create another managed
handle. The source of a move or take is invalid afterwards, and the compiler
diagnoses later uses. `free(value)` also consumes its argument for the runtime
types that support explicit destruction. Ordinary assignment remains
non-consuming in automatic mode.

`@manual` selects explicit ownership checking for a function or module;
`@auto` restores automatic cleanup for a function inside a manual module. The
default is automatic mode. See [memory management](#memory-management) and
[memory.md](memory.md) for pool lifetime and coroutine ownership rules.

### Memory management

Ownership and transfers follow the parameter, result and storage contracts above.

`@manual` requires every owned value and coroutine handle to be accounted for;
String and function-value local storage remains compiler-managed because these
types have no explicit `free` operation. `@auto` overrides manual mode for a
function. A lexical `pool { ... }` block is a
lifetime boundary with optional named allocators (`name.new T`) and
`heap.new T` for an explicit heap allocation. Pooled values cannot escape via a
return, field, closure, channel or detached coroutine. The function-level
`@pool` directive has been removed; use a lexical `pool { ... }` block.

See [memory.md](memory.md) for the full model, escape rules and debugging.

Nil analysis and diagnostic options are described in [Getting Started](getting-started.md#compiler-options).

### Raw memory primitives

`rawAlloc(size)`, `rawFree(address)`, `rawAddr(value)`, `rawWrap(address)`,
`rawLoad(address, offset)`, `rawStore(address, offset, value)`,
`rawCtz64(value)`, `rawLoad8(address, offset)`, `rawLoad16(address, offset)`,
`rawLoad32(address, offset)`, `rawLoad64(address, offset)`,
`rawLoadU64(address, offset)`, `rawLoadPtr(address, offset)`,
`rawStore8(address, offset, value)`, `rawStore16(address, offset, value)`,
`rawStore32(address, offset, value)`, `rawStore64(address, offset, value)`,
`rawStorePtr(address, offset, value)`, `rawLoadVolatile8/16/32/64(address, offset)`,
`rawStoreVolatile8/16/32/64(address, offset, value)`, `rawDmb()`, `rawDsb()`,
`rawIsb()`, `rawAtomicAdd32(address, delta)`,
`rawAtomicAdd64(address, delta)`,
`rawAtomicCAS32(address, expected, replacement)`,
`rawAtomicLoad32(address)`, `rawAtomicLoad64(address)`, `rawCpuRelax()` and
`rawCallFn(address, argument)` read and write memory by address. Loads and
stores use byte offsets, allocate pairing is `rawAlloc`/`rawFree`, the atomic
operations are `acq_rel` for read-modify-write and `monotonic` for their plain
loads, `rawCpuRelax()` relaxes the CPU inside a spin loop, and the barriers are
available on Arm64 only. Volatile accesses are device accesses and cannot be
coalesced or reordered with other volatile accesses. Every primitive requires
an `unsafe` context (`@unsafe` or an `unsafe { ... }` block), except code whose
loaded source is beneath the configured standard-library root. See [raw memory primitives](raw-memory.md) for the full
signatures, semantics and examples.

`rawLoad` obtains its result type from a typed assignment or return context;
`rawStore` obtains it from its value. They accept every concrete storable type
except `void` and untyped `nil`, use its native layout and alignment, and retain
loaded managed values. A typed managed store retains its input, releases the
overwritten value, then writes the replacement. `rawByteSwapN`, `rawClzN`,
`rawCtzN`, `rawPopCountN`, the unsigned arithmetic and shift helpers, and the
checked/saturating variants described in the raw-memory reference operate on
lanes `N = 8, 16, 32, 64`; their values are `uint64`.

### Shared-library ABI

Library build and installation commands are in [Getting Started](getting-started.md).

At a C-facing library boundary, uppercase functions are exported with symbols of the form `<library>.<function>`, while functions whose names begin with a lowercase letter remain private implementation details. C programs can call exported functions by linking the archive together with the Meh runtime. The build emits a matching `<library>.h` header beside the archive or shared library; it uses lowercase C names such as `daoloth_hello` and the correct linker labels. Source inclusion through `@inc` remains the ordinary Meh-to-Meh reuse mechanism.

**Meh shared-library ABI.** A shared library with ABI-safe public functions embeds a `meh-shared-abi/v1` contract. ABI-safe values are `int64`, `float64`, `bool`, and plain structs composed recursively from those values. Each exported struct has a canonical layout and recursive layout hash, and its identity includes the module path, type name and shared-ABI version. Version 2 also permits a class reference as an opaque `handle`: its stable type ID crosses the boundary, but its fields and layout do not. Handle parameters default to `borrow`; handle results default to `take`; an explicit `borrow`, `take`, `shared` or `sync` qualifier is recorded and must agree with the consumer declaration. Version 3 permits `string` values when producer and consumer use the external shared runtime: parameters default to `borrow`, results to `take`, and the contract records the `mehfn.strRetain` and `mehfn.strRelease` routines. Version 4 permits named interface values with the external shared runtime. Their contract records a stable type ID and a hash of the sorted method signatures; the value carries the provider's data and method table, so callers can invoke only a matching interface. Interface parameters default to `borrow` and results to `take`. Version 5 permits `error` values with the external shared runtime. An error is a nullable managed string: its contract records that nil is preserved together with the string retain and release routines; parameters default to `borrow` and results to `take`. Version 6 permits lists, maps and sets with the external shared runtime. Their contracts record the concrete generic type and the collection-specific retain and release routines; parameters default to `borrow` and results to `take`. Version 7 permits channels with the external shared runtime. Their contracts record the concrete channel type and `mehfn.chanFree`; parameters borrow and results transfer the sole ownership, so a consumer frees a returned channel after use. Version 8 permits `any` and structs with managed fields when both images use the external shared runtime. An `any` is a two-pointer value containing a runtime-owned box and the provider's type table. The table supplies the box release callback and a stable concrete type identity; an assertion compares identities, so it succeeds across images when the consumer knows the payload type. The box retains or transfers every managed payload and releases it exactly once. A struct crosses as a pointer to a heap-backed value. Its contract records each emitted field's offset, size, kind, ownership, retain and release rule. A nested struct is a pointer field, and its recursive layout hash includes these details. Value struct parameters and results are deep copies; a borrowed result names its source parameter, `take` transfers an owner, `shared` retains an independent owner, and `sync` keeps the language's synchronisation requirement. The contract records its schema, shared ABI version, required runtime ABI version, canonical target, module path, layouts and exported function signatures.

A Meh ABI export has a stable linker label of the form `meh.abi.<version>.<library>.<name>` in addition to its C-facing label. A consumer declares the library with `@dynlib "path"` and an `extern fn` with the matching name and ABI-safe signature. `mehc` checks the target, ABI versions, function signature and every struct layout hash before linking; duplicate exports and unmanaged extern signatures are rejected. The path is resolved only relative to the source file containing `@dynlib`; Meh does not search the project root or library directories.

Hosted declarative builds use shared `libmeh_runtime` and `libmeh_std` by default and check their ABIs and compiler version before runtime initialisation. This gives dynamic libraries one allocator and scheduler instance. Class handles, strings, named interfaces, errors, collections, channels, `any` and managed structs cross only with this shared runtime. The runtime library holds the runtime module closure — the allocator, coroutine scheduler, channels, collections runtime, syscall and host layer. The standard-library library holds hosted module implementations outside that closure.

Shared-library contracts also record `runtimeDiagnostics` (`0` for automatic
policy, `1` for focused leak tracking, `3` for full diagnostics) and
`runtimeOwnership` (`none`, `external`, `embedded` or `unknown`). A build checks
each imported Meh library before recording its own effective cohort, including
ownership inherited through an adapter. Runtime-free primitive libraries can
cross diagnostic cohorts. Libraries requiring runtime state must share the
consumer's diagnostic policy and one runtime owner; an unknown cohort requires
a rebuild. A standalone C-facing library may embed its runtime, but hosted Meh
integration must reject a second embedded owner and give shared-runtime rebuild
guidance. `mehc check` and `mehc lib abi` can still inspect legacy contracts.

These additive fields do not change existing call signatures or layouts.
Compatibility entries preserve ordinary older runtime ABI calls, but older
compilers do not enforce the new policy fields. Diagnostic provider selection
and cohort validation require an updated compiler and compatible runtime
sources.

### C/C++/Objective-C and Objective-C++ interop

`@use "header.h"` declares that a program uses a C, C++, Objective-C or Objective-C++ header; a header path that is relative is checked to exist beside the source file. The header itself is not parsed — native functions are declared with `extern fn`, which gives them C linkage so calls resolve against the system library at link time. The requested headers are compiled in through a small bridge so native code that provides them can see Meh's owned types.

```text
@use "stdio.h"
extern fn puts(s:string) int32
```

An `extern fn` takes a signature but no body. Parameters may be numeric, `bool`, `string`, `error`, a class reference, a channel, a list, a plain struct, a map or an interface; results may be numeric, `bool`, `string`, `error`, a channel, a class, a plain struct, a map, an interface or a list. A `string` parameter is passed as its `char*` data, so C string functions can be called directly, and a `string` result is taken from the returned `char*` and copied into a managed string (a null pointer becoming an empty string). An `error` result behaves like a `string` result except that a null pointer becomes a *nil* error, preserving the `if e != nil` idiom. A `list` parameter is passed as a borrowed `meh_list*`; a `list` result is adopted from the returned `meh_list*`, and the compiler attaches the element type's release stub so a list of refcounted elements (`[]string`, a class list, ...) releases each element when the list is freed. A plain struct parameter is passed **by value** and a plain struct result is returned by value; `meh_bridge.h` emits the matching C `typedef struct` so both sides share the layout, with managed fields (a `string`, list, map, class or interface) held as pointers. A `map` parameter is passed as a borrowed `meh_map*` and a `map` result is adopted from the returned `meh_map*`. An interface parameter and result cross as a two-pointer value holding the concrete class reference and its per-(interface, class) method table; the table is built at compile time in Meh, so a C implementation cannot construct an interface and can only return one it was passed. Class, channel, map and interface results are adopted from the returned pointer. All parameters are borrowed — the C callee must not retain or free them, and Meh does not transfer ownership of an argument across the call.

An `extern fn` may declare **several results** (`extern fn Divide(a:int64, b:int64) int64,error`). The C side implements it by filling an out-struct passed as the final argument, `void Divide(int64_t a, int64_t b, meh_ret_Divide *out)`, rather than returning a struct: `meh_bridge.h` declares `meh_ret_<name>` with one field per result in order (`f0`, `f1`, …), so the ABI never has to classify a mixed-field aggregate return. Meh allocates the buffer, calls the function, and reads the fields back, applying the same per-field conversions as single results. The bridge also declares the prototype so the C implementation cannot drift from the declaration.

Channels, mutexes, waitgroups and buffers keep their explicit-handle ownership
across a C call. Mutexes, waitgroups and buffers cross as opaque `void *` values;
channels use `meh_chan *`. Bind a fresh handle to a variable and free it exactly
once after its borrowed uses finish. A borrowed explicit-handle result aliases
its declared source and does not create another owner. Raw C extern
parameters cannot use `take`: their arguments remain borrowed.

**Providing native implementations.** Top-level `*.c`, `*.cpp`, `*.cc`, `*.m` and `*.mm` sources next to the Meh file (or in the project directory) are compiled and linked into the program, so `extern fn` declarations can be implemented through the C-style bridge. `.c` sources are compiled as C; `.cpp`/`.cc` as C++; `.m` as Objective-C with `-x objective-c`; and `.mm` as Objective-C++ with `-x objective-c++`. Objective-C input is supported only when the compiler runs on macOS, even for a cross target. `@impl objc` accepts only `.m`, and `@impl objcpp` only `.mm`. Objective-C classes, messaging, ownership and types are not part of the Meh ABI. Darwin executable and shared-library links containing Objective-C input automatically add `-lobjc`.

Generated native code can consume the owned types through a header the compiler makes available on the include path (`meh_bridge.h`), which exposes the `meh_str`/`meh_list` layouts, opaque `meh_chan` and `meh_map`, a `meh_interface` holding the data/itab pointers, C typedefs for every plain struct that crosses the boundary, the map accessors (`meh_map_new`, `meh_map_set`, `meh_map_get`, `meh_map_delete`, `meh_map_len`, `meh_map_iter`, `meh_map_retain`, `meh_map_release`), and the allocator (`meh_alloc`, `meh_alloc_bytes`, `meh_retain`, `meh_release`, `meh_list_new`, `meh_str_new`, `meh_chan_new`). Native functions returning managed values must follow those allocation rules. Static archives do not link `-lobjc` or frameworks; consumers must supply the Objective-C runtime and required frameworks.

Project source files may be target-specific: a file ending in `_<os>.meh`,
`_<arch>.meh` or `_<os>_<arch>.meh` is selected for matching builds. The
combined OS/architecture form has precedence over the separate forms, which
have precedence over an unsuffixed file with the same base name. Non-matching
variants are excluded before module analysis.

Sets, unions, `mutex` and `waitgroup` have Meh-owned policies and representations. The remaining C boundary is the native kernel: allocation, context switching, scheduling, parking, stack growth, select bookkeeping and operating-system calls.

## 6. Concurrency and synchronisation

### Coroutines

`co fn(...)` starts a function as a coroutine with any number of arguments and
returns its coroutine id. A coroutine started in automatic code is scoped to the
current lexical lifetime: the scope joins unfinished children before it exits,
even when the id was discarded. `wait(id)` joins explicitly.

```text
pool
{
	state = new State
	task = co Process(state)
	wait(task)
}
```

`cancel(id)` requests cancellation. A coroutine parked on a channel, `select`,
mutex or waitgroup is unlinked and completed by the scheduler; a running one
observes the request at its next scheduling boundary. `cancel` itself does not
wait for arbitrary user cleanup; call `wait(id)` when the caller needs a
completion barrier, or use `cancel(id, timeout)` for a bounded barrier. Code
that owns external resources should use `defer` and explicit handles on
cancellation paths.

`detach(id)` consumes a scoped handle and lets the coroutine outlive its current
scope. Detached coroutines may receive moved values, safe shared values and
runtime handles, but cannot capture lexical borrows or values allocated in a
lexical pool. In `@manual` code every coroutine handle must be waited, cancelled,
detached or moved explicitly; automatic mode performs the scope join.

Detaching removes the *scope's* join obligation, not the process's. A detached
coroutine that is still running keeps its worker alive, so process shutdown
waits for it to finish; `detach` must not be relied on to let the process exit
immediately.

Lexical `pool` blocks wait for their scoped coroutines before releasing pooled
values. A pooled value passed to a scoped coroutine is therefore valid for the
child's lifetime, but detaching that child is a compile-time error. The former
function-level `@pool` directive has been removed.

Coroutines are scheduled M:N: many coroutines run concurrently on a pool of worker threads, and a coroutine that blocks on a channel, `select` or `wait` parks and yields its thread to a runnable coroutine. The worker count defaults to the number of CPUs and can be set with the `MEHPROCS` environment variable.

Raw blocking system calls consume one worker until the kernel returns. A
multi-worker configuration can continue on another worker, but `MEHPROCS=1`
cannot make progress when one coroutine blocks its only worker this way.

Shallow coroutines start in dense arena slots and migrate to private growable
stacks when they need more space. Private stacks grow on demand within a bounded
reservation, so deep recursion works without sizing a stack up front.
The compiler records the live frame slots that can contain stack addresses;
the runtime uses those precise records to relocate them when a stack moves.
`MEH_STACK_SIZE` (in bytes) changes the initial private commit, and
`MEH_STACK_LIMIT` (in bytes) changes the reservation. Coroutine memory secrecy
and its explicit application-level policies are documented in [Coroutine
secrecy](coroutine-security.md); ordinary transitions do not scrub stack memory,
while `MEH_CORO_SECRECY=clear` enables bounded stale-storage clearing.

### Channels

A channel carries values of one element type, synchronously or over a bounded buffer.

```text
c = new(chan[int64])        // unbuffered
b = new(chan[int64], 3)     // buffered, 3 slots
```

The element type of a channel is written `chan[T]`. `new(chan[T], N)` creates a buffer of `N` slots sized to the element type. Sending blocks while the channel is full or has a pending value, and receiving blocks while it is empty. `close(c)` closes a channel; receiving from a closed, empty channel yields the zero value. A `for v=c` loop receives until the channel is closed.

`x = <-c` receives a value into the existing variable `x`; a bare `<-c` discards the value. `c <- v` sends value `v` on channel `c`. Sends and receives in `for` loops and `select` are covered in [loops](#loops) and [select](#select).

Channel operations participate in the ownership model: the runtime transfers
the value through the channel's element storage, and the compiler rejects a
pooled value when the channel could outlive its pool. Use `move`/`take` when a
send must consume the sender's variable; an ordinary send keeps automatic-mode
values usable according to their element type.

### select

`select` waits on any of several channel operations. Every case's channel and value are evaluated when the select is reached, then it blocks until a case can run, choosing ready cases in deterministic round-robin order. A `default` case runs immediately when nothing else is ready, so a select with a `default` never blocks.

```text
select
{
	case c <- x: {}   // send
	case y = <-c: {}  // receive into an existing variable
	case <-c: {}      // receive, discarding the value
	default: {}       // runs only if nothing else is ready
}
```

A `case` body is a single statement or a block.

### Mutex and the memory model

A mutex protects mutable state shared between coroutines. It is created with `new(mutex)`, is not reference-counted, and is released with `free(m)`. A mutex may be stored in a struct field, passed to functions and coroutines, and used from multiple coroutines running on different OS threads. The three methods are:

- `m.lock()` — acquires the mutex, blocking (parking the coroutine) until it is free. Locking a mutex the calling coroutine already holds is a programming error: the runtime reports it through deadlock detection.
- `m.unlock()` — releases the mutex, handing it to one waiting coroutine. Unlocking a mutex that is not held is undefined behaviour.
- `m.trylock()` — attempts to acquire the mutex without blocking; returns `true` on success, in which case the caller holds the mutex and must unlock it.

A failed `trylock` must not be followed by `unlock`. There is no lock guard: `lock()` and `unlock()` must be paired by hand, ideally with `defer` ([defer](#defer)).

**Memory model.** Channels and mutexes are the synchronisation primitives. Every `c <- v` (or a successful send) synchronises-with a matching receive, and every `m.unlock()` synchronises-with the subsequent `m.lock()` (or a successful `m.trylock()`) that acquires the same mutex. Waitgroup completion synchronises-with a returning `join()`, and a completed coroutine synchronises-with `wait`. All writes before a synchronising operation become visible to the coroutine that acquires after it. Reads and writes of a value accessed from more than one coroutine concurrently must be guarded by a mutex or ordered by a channel; a plain concurrent read/write of the same memory without synchronisation is a data race and its result is unspecified. On supported native targets, `mehc --race` diagnoses these races dynamically without changing the language semantics. A struct containing a mutex is copied by value like any struct; copies share the underlying lock, so copying a mutex-bearing struct while it is locked does not duplicate the lock.

The contextual qualifier `sync[T]` marks a managed reference intended for
synchronised sharing and is validated by the compiler. It does not create a
lock or an automatic guard: use a mutex, channel or another runtime primitive
to establish the ordering. `shared T` similarly documents a shareable managed
reference. Bare mutexes remain the primitive used by the runtime and by normal
low-level code; `lock()` and `unlock()` must still be paired explicitly.

### WaitGroup

A `waitgroup` coordinates a batch of coroutines that must all finish before the program proceeds, like Go's `sync.WaitGroup`, and can be inspected to see how many additions are still outstanding. It is created with `new(waitgroup)` (no arguments), is not reference-counted, and is released with `free(wg)`. The methods are:

- `wg.add(n)` — add `n` to the outstanding counter (`n` must be non-negative).
- `wg.done()` — decrement the counter by one. When it reaches zero, every coroutine waiting on the waitgroup is resumed. Calling `done()` when the counter is already zero is a runtime error.
- `wg.join()` — park the calling coroutine until the counter reaches zero; returns immediately when it already is zero. A coroutine waiting on a waitgroup that is never completed is reported by deadlock detection.
- `wg.count()` — return the current outstanding count, so a coroutine can inspect how much work remains.

`add`/`done`/`join`/`count` are safe to call from more than one coroutine: the count is atomic and the waiter list is protected by the scheduler lock. `waitgroup` is an intrinsic: `wait` never blocks an OS thread, parking the coroutine instead.

### Deadlock detection

The runtime detects scheduler-wide coroutine quiescence: when no registered coroutine can make progress, it reports the blocked coroutines' broad wait reasons, prints one current backtrace, and aborts instead of hanging. Wait reasons include channel send and receive, mutex acquisition, waitgroups and scoped coroutine waits; the diagnostic does not promise every blocked coroutine's internal address or state.

```sh
runtime: deadlock detected, 2 coroutine(s) blocked:
  main: sending to a channel
  coroutine 1: waiting to lock a mutex
  ... current backtrace ...
```

Bounded channels in a pipeline are a common cause: if one thread both produces and drains a series of bounded channels, the buffers can fill with nobody left to consume. Have a dedicated coroutine drain the output asynchronously.

## 7. Modules, directives and compile-time execution

### Programs and modules

A module is a directory of one or more `.meh` files, each declaring its module with `@mod` and a one-word lowercase name. Every file in a module directory must declare the **same** name (Go-style); unmarked files count as `main`. A module may not mix a program and a library in one directory — a library lives in its own subdirectory.

```text
@mod maths
```

The entry point belongs to the program's primary source module, which may have an explicit name or default to `main`. The order of execution of top-level code across several files is not guaranteed.

A hosted program may declare `fn main()` or `fn main() int64` (also `int`). A void
entry point exits with status zero. An integer result supplies the process exit
status after deferred cleanup, child coroutine joins and runtime shutdown. On
Unix, the shell observes its low eight bits: returning 257 gives status 1, and
returning -1 gives status 255. `exit(code)` terminates immediately and skips
deferred cleanup.

A declaration-only library has no entry point; its top-level code does not execute when imported.

Top-level executable statements are permitted in the primary programme module.

### Including modules

`@inc name` includes a built-in or project-local module and makes its exported functions, **types** and **constants** available **qualified**: every exported (uppercase) symbol is reached as `name.Symbol`. A bare reference to an `@inc`-imported module's exported symbol is a compile-time error, so the qualifier cannot be forgotten by accident. The import resolves to a subdirectory module (`name/`) or a single `name.meh` file.

A bare `@inc name` selects the standard module when one has that name.
Project lookup searches the workspace or project root first, then the including
directory and its ancestors. Use `@inc ./name` to select a path explicitly
relative to the including file.

Repeating the same `@inc` in one source file is a compile-time error.

`@testinc name` has the same resolution and qualification rules, but is accepted
only by `mehc test`. It lets that test suite refer to lowercase declarations in
the imported module as `name.privateMember`; it never makes them available
unqualified and does not alter their production visibility or linkage.

Directory builds compile sibling files together. Explicit relative imports resolve
from the including source file. Resolution, published identities and locking
are described in the [module guide](module-system.md).

A module's own declarations are usable without a qualifier inside that module,
as are language builtins and the always-loaded runtime prelude. Use `@inc` for
other modules and qualify their exported names:

```text
@inc maths
@inc helpers
@inc ./local/module
```

For a published module, use its full identity, such as
`@inc example.com/acme/cow`. Its exported declarations are qualified by the
module's `@mod` name (`cow.Name` in this example), including when a local path's
last component differs from that name. Rename local variables that would hide
a required module qualifier.

`@dot` has been removed. Replace `@dot path` with `@inc path` and qualify
imported functions, function values, globals, constants, types, enums and
capabilities with their declaring module's name. Collection constructors also
require qualification, including types nested inside collections. For example,
use `new([]records.Record)` rather than `new([]Record)` after importing records.
Removed directives fail before their paths are resolved, even when unused.
Maintained sources, tools and scaffolds use qualified imports.

In a project, sibling files are all part of the main module and are compiled together, so no `@inc` is needed between them. An `@inc` of a file that is already part of the main module is a no-op.

### Compiler directives

Directives start with `@` and are handled by the compiler.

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

`@manual`, `@auto` and `@unsafe` apply to the next function, or to a module when
placed before `@mod`. A lexical `pool { ... }` or `unsafe { ... }` block scopes
the corresponding lifetime and safety boundaries. `@pool` has been removed; use
a lexical pool instead.

`@asm` validates that the target and relative asset path are safe, selects the
asset only for the active target, and compiles it with that target's flags.
The full asset, ABI and linking contract is described in
[assembly embedding](#assembly-embedding).
`@embed` resolves source paths relative to the declaring file and emits an
immutable embedded filesystem; its manifest and runtime rules are described
in [embedded filesystems](#embedded-filesystems).
`@dynlib` likewise resolves its path relative to its declaring source file and
does not search project or library directories. It is available only in the
self-hosted compiler; its ABI contract and restrictions are described in
[shared library abi](#shared-library-abi).
`@link` applies only to the named target OS. Use qualified `@inc` imports for
all modules; flat imports have been removed as described in
[Including modules](#including-modules).

### Compile-time code

`@build` compiles and runs a block of Meh code on the host at compile time,
before the programme is linked. It uses the selected backend and its source
file's imports; the surrounding programme's target may differ from the host.

```text
@build { println("GREETING=hello") }
println(build.GREETING())
```

Each non-empty line written to standard output by an `@build` block must be a
`KEY=VALUE` pair. `KEY` starts with an ASCII letter or underscore and continues
with ASCII letters, digits or underscores. The captured values are available to
the program as string constants through `build.KEY()`; values may be empty.
Keys must be unique across all `@build` blocks. Malformed or duplicate output is
a build error. Standard error remains diagnostic output and is not captured.

`build.OS()` and `build.Arch()` return the effective target identifiers
(`none`, `linux`, `darwin`,
`freebsd`, `openbsd`, `netbsd` or `wasi`, and an architecture such as
`x86_64`, `arm64`, `wasm32` or `wasm64`). WASI is a distinct platform, not
Linux; it can be selected with `--target wasi/wasm32` or a raw WASI triple.
Inside an `@build` block these identifiers still describe the programme's target,
even though the block executes on the host.
`build.Time()` is the compile time and `build.Version()`
is the git version of the source being built — the highest version tag when it
is on a clean `HEAD`, otherwise that tag with `-dirty` appended (or
`dev-dirty` without a version tag). These values are embedded as constants, so a program can
print its target and source version:

### Embedded filesystems

The `@embed` directive adds immutable application files to the generated
program. It is resolved while the declaring source file is loaded, so source
paths are relative to that file rather than the process working directory.
Each line below illustrates a separate accepted form:

```text
@embed "config.json"
@embed "static/index.html" "web/index.html"
@embed file "logo.svg" "images/logo.svg"
@embed dir "static" "web"
@embed root "assets" "assets"
@embed compression "none"
@embed compression "gzip"
```

The one-string form uses the source-relative path as the virtual path too,
recursively mapping directories. In two-string forms, the virtual path comes
first and the source path second. `file` maps one regular file; `dir` and
`root` recursively map a directory beneath the named virtual root. Source and
virtual paths must be relative and contain no empty, `.` or `..` components;
an explicitly mapped source may be `.`. Source paths must remain within the
declaring source directory. Directories are
walked in lexical order; non-regular entries are ignored in a recursive walk,
and duplicate virtual paths are rejected across the complete program.

`compression` selects the representation for the entries in the manifest:
`none` stores the bytes directly and `gzip` stores a gzip member. The compiler
emits immutable records containing the virtual path, stored bytes, uncompressed
size, codec and CRC-32 checksum. The runtime copies the records into
process-local immutable state. Gzip decoding is lazy; it is bounded to 64 MiB
of decoded data and validates the size and checksum on the first read.
Malformed metadata, truncation and unsupported codecs are read errors.

The `embed` module exposes embedded-only `Open`, `Readfile`, `ReadfileBytes`,
`Exists`, `Isdir` and `Readdir` operations. It never consults the host
filesystem. Embedded directories are derived from their registered file paths
and listings are returned in lexical order.

### Assembly embedding

`@asm` embeds a target-specific native assembly asset in the final program. It
is a source-level object declaration, not inline assembly: the compiler passes
the selected asset to the target toolchain, then links the resulting object
with the Meh program.

The directive names an operating system, an architecture and exactly one asset
path. Non-matching directives are ignored before the program is linked, so one
source file can provide the implementations for several targets.

```text
@asm darwin/arm64 "asm/add_darwin_arm64.s"
@asm linux/x86_64 "asm/add_linux_x86_64.s"

extern fn addOne(value:int64) int64
println(addOne(41))
```

An unqualified asset path is resolved relative to the source file (or project
root), must name an existing file, and may not escape that directory with a
`..` path component. The target spelling uses the same OS and architecture
names as `-T`, with the compiler's normal aliases such as `macos`/`darwin`,
`arm64`/`aarch64` and `amd64`/`x86_64`. The selected assembly is compiled with
the target's flags and sysroot, then linked with the target's linker settings;
use `-T os/arch` when building for a non-host target.

Assembly entry points use the ABI declared by the matching `extern fn`. The
assembly must use the platform's symbol spelling and calling convention; it
does not receive automatic Meh ownership, reference-counting or managed-value
conversion. Use the native bridge rules in [C and Objective-C interop](#ccobjective-c-and-objective-c-interop) when a
native boundary needs managed strings, lists, maps, classes or interfaces.

**Native implementation selection.** An `extern fn` may have an explicit C,
C++, Objective-C or Objective-C++ fallback and target-specific assembly overrides.

```text
extern fn addOne(value:int64) int64
@impl c addOne "native/add.c"
@impl asm darwin/arm64 addOne "native/add_darwin_arm64.s"
```

`@impl c`, `@impl cpp`, `@impl objc` and `@impl objcpp` select the fallback source when no matching assembly
implementation exists. A matching `@impl asm` takes priority and the fallback
source is not compiled for that target, so both files may define the same
external symbol without a duplicate-symbol link error. Paths are relative to
the source file, must stay within its source directory, and must name regular
files. The mapped source should provide the C ABI symbol named by the `extern
fn`; C++ implementations must use `extern "C"` where necessary. Existing
path-only `@asm os/arch "path.s"` directives remain supported and retain their
original behaviour.

Selection is independent of directive order. Identical mappings are coalesced;
conflicting providers for the same symbol and target are rejected. A fallback
file explicitly mapped to both an overridden symbol and a retained symbol must
be split into separate files, so retaining it cannot reintroduce the override.

### Freestanding ELF builds

For build flags, output formats, startup and linker scripts, see
[freestanding AArch64 kernels](../meh/docs/installation.md#freestanding-aarch64-kernels).

Freestanding mode defaults to `runtime=none` and emits no hosted C `main`, process
argument/environment startup, normal runtime assembly or automatic stack-growth
calls. It rejects `fn main()`, top-level executable statements, hosted modules,
native C/C++ sources, `@link`, sanitizers and shared or full runtime options.
`--runtime basic` links a heap-free Arm64 support object with byte-copy routines
and local fatal handlers. It has no linker-symbol or kernel logging requirement.
Its documented `brk` codes are `0x4d00` abort, `0x4d01` arithmetic overflow,
`0x4d02` divide by zero, `0x4d03` nil dereference and `0x4d04` bounds failure;
each waits for events after breaking. Basic mode accepts only plain scalar and
nested aggregate fields, and rejects classes, weak/managed fields, strings,
collections and interfaces in aggregates. `--runtime minimal` instead links a small single-threaded Arm64 object providing
byte-copy helpers and the raw allocator. Its linker script must define the
half-open `__meh_heap_start`/`__meh_heap_end` range; allocation is 16-byte-
aligned bump allocation, exhaustion aborts, and free is intentionally a no-op.
It supports ARC for data-only classes and generated destruction for data-only
structs; weak references and managed object fields are rejected.

Native Linux/amd64 also supports compiler-generated startup for a parameterless
`fn main()` in minimal mode:

```sh
MEH_BACKEND=amd64-native mehc build main.meh --target linux/amd64 \
  --runtime minimal --linker-script heap.ld -o programme
```

An ELF linker is required; `--linker` selects it explicitly. The script defines
`__meh_heap_start` and `__meh_heap_end` with the same bump-allocation and no-op-free
contract above. The compiler aligns the process stack, calls `main`, exits with
its integer result (zero for a void result), and publishes the named executable.
Data-only classes, scalar calls and native byte routines are supported. Hosted
providers and imported module initialisation remain unsupported in this slice.

Freestanding unsafe Arm64 code may use `rawCacheClean`, `rawCacheInvalidate`
and `rawCacheCleanInvalidate` with `uint64` addresses and lengths. The compiler
derives the cache-line size from `ctr_el0` and finishes each operation with
`dsb sy`. It also provides typed `rawReadSysReg`, `rawWriteSysReg`,
`rawSetStackPointer`, `rawWaitForInterrupt`, `rawExceptionReturn` and
`rawSymbolAddress`; register and linker-symbol names must be literal strings.
`rawSmc(function, arg0, arg1, arg2) uint64` issues `smc #0` with its function
and arguments in `x0` through `x3`, returning `x0`; it is for SMCCC calls such
as PSCI and is restricted to unsafe freestanding Arm64 code.
`rawSvc(number, arg0, arg1, arg2, arg3) (uint64, uint64)` issues `svc #0`
with the number in `x8` and arguments in `x0` through `x3`. It returns
`(x0, x3)` after the exception handler. It is restricted to unsafe
freestanding Arm64 code; the caller defines the syscall number and result
semantics.
`rawAsm("instruction")` is the narrow escape hatch for one non-empty literal
assembly statement. Its structured GPR descriptors are `asmIn("r", value)`,
`asmOut("=r")`, `asmInOut("+r", value)` and `asmClobber("cc" | "xN")`; it
permits 64-bit integer inputs and one output/in-out result while retaining the
implicit memory clobber. `rawAsmBranch("template {{taken}}", asmIn(...)) bool`
uses an internal `callbr` label; `true` reports that the branch was taken.
Both reject dynamic, hosted, safe, floating-point, pointer, vector and
multi-statement uses. Use `rawWaitForInterrupt()` for interrupt waits
(`wfi`); event waits and notifications use `rawAsm("wfe")` and
`rawAsm("sev")` respectively. Typed MMIO, barrier, cache and system-register
operations remain preferred.
`@naked`, `@section("name")`, `@align(bytes)`, `@noreturn` and `@unchecked`
apply to the following `none/arm64` function. Alignment is a positive power of
two; `@unchecked` needs `@unsafe` and only removes that function's integer
division-by-zero guards.

The linker must resolve every symbol and the final ELF must be AArch64, have no
dynamic loader and contain no undefined symbols. Further kernel facilities are
separate milestones rather than implicit compiler support.
