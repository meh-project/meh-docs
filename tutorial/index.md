# Meh tutorial

This tutorial teaches Meh by building up small programs one idea at a time. It
follows the order of [the language specification](../spec.md), from a first
expression to modules, concurrency and the build system.

## Before you begin

Install the compiler and check that it runs by following
[Getting started](../getting-started.md). Save complete programmes as `.meh`
files and use `mehc check file.meh`, then `mehc build file.meh`. Several files
can be checked together. Continuation fragments use declarations or values
introduced earlier in the lesson; signatures, directory trees and deliberate
rejections illustrate syntax rather than standalone programmes. Examples with
imports, embedded assets or foreign code need the accompanying files described
in their lesson. Compile-time code needs a build to evaluate its `@build` block.

The lessons are deliberately shorter and friendlier than the specification.
Use the specification for exact rules, and [the memory guide](../memory.md)
when you need the full ownership and pooling model.

## The language

1. [Introduction](1.introduction.md)
2. [Source code](2.source-code.md)
   - [Documentation comments](2.1.documentation-comments.md)
3. [Variables and constants](3.variables-and-constants.md)
4. [Functions](4.functions.md)
   - [Function values and anonymous functions](4.1.function-values-and-anonymous-functions.md)
   - [Variadic parameters](4.2.variadic-parameters.md)
   - [Ownership and transfers](4.3.ownership-and-transfers.md)
5. [Control flow](5.control-flow.md)
   - [if and else](5.1.if-and-else.md)
   - [Loops](5.2.loops.md)
   - [match](5.3.match.md)
   - [defer](5.4.defer.md)
6. [Types](6.types.md)
   - [Boolean](6.1.boolean.md)
   - [Numeric types](6.2.numeric-types.md)
   - [String and error](6.3.string-and-error.md)
   - [Type queries](6.4.type-queries.md)
7. [Formatting and conversions](7.formatting-and-conversions.md)
   - [Format strings](7.1.format-strings.md)
   - [String-to-number conversions](7.2.string-to-number-conversions.md)
8. [Environment, time, system and processes](8.environment-time-system-and-processes.md)
9. [Structs and classes](9.structs-and-classes.md)
   - [Methods](9.1.methods.md)
   - [Extensions](9.2.extensions.md)
10. [Enums and unions](10.enums-and-unions.md)
11. [Lists](11.lists.md)
12. [Maps](12.maps.md)
   - [Sets](12.1.sets.md)
13. [Interfaces](13.interfaces.md)
14. [Result patterns](14.result-patterns.md)
15. [Generic functions](15.generic-functions.md)
16. [Expressions and operators](16.expressions-and-operators.md)
   - [Operands](16.1.operands.md)
   - [Operators and precedence](16.2.operators-and-precedence.md)
   - [Calls](16.3.calls.md)
17. [Built-in functions](17.built-in-functions.md)
18. [Coroutines](18.coroutines.md)
19. [Channels](19.channels.md)
20. [select](20.select.md)
21. [Mutex and the memory model](21.mutex-and-the-memory-model.md)
22. [WaitGroup](22.waitgroup.md)
23. [Deadlock detection](23.deadlock-detection.md)
24. [Memory management](24.memory-management.md)
   - [Raw memory primitives](24.1.raw-memory-primitives.md)
25. [Compile-time code](25.compile-time-code.md)
26. [Programs and modules](26.programs-and-modules.md)
   - [Standard library tiers](26.1.standard-library-tiers.md)
27. [Modules and the build system](27.modules-and-the-build-system.md)
   - [Project layout](27.1.project-layout.md)
   - [Workspaces and the build cache](27.2.workspaces-and-the-build-cache.md)
   - [Including modules](27.3.including-modules.md)
   - [Testing and benchmarking](27.4.testing-and-benchmarking.md)
   - [The os module](27.5.the-os-module.md)
   - [Libraries](27.6.libraries.md)
   - [C/C++/Objective-C interop](27.7.c-cpp-interop.md)
   - [Embedded filesystems](27.8.embedded-filesystems.md)
   - [Assembly embedding](27.8.asm-embedding.md)
   - [Toolchains and plugins](27.9.toolchains-and-plugins.md)
   - [Declarative builds](27.10.declarative-builds.md)
   - [Scripting and plugins](27.11.scripting-and-plugins.md)
   - [Freestanding ELF builds](27.12.freestanding-elf-builds.md)
   - [WebAssembly and WASI](27.13.webassembly-and-wasi.md)
28. [Lexical elements](28.lexical-elements.md)
   - [Identifiers](28.1.identifiers.md)
   - [Keywords](28.2.keywords.md)
   - [Literals](28.3.literals.md)
   - [Operators and punctuation](28.4.operators-and-punctuation.md)
   - [Compiler directives](28.5.compiler-directives.md)
29. [Notation and grammar](29.notation-and-grammar.md)

The specification also includes [Appendix A: keywords and operators](../reserved-words.md)
and [Appendix B: grammar summary](../spec.md#grammar).
Next: [1. Introduction](1.introduction.md)
