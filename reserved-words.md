# Reserved words

This is the authoritative list of words that cannot be used as identifiers.
It mirrors the keyword table in the compiler lexer; punctuation and compiler
directives are not reserved words.

```text
const mut fn struct class union interface new if else for break continue
ret true false nil and or enum match case default select extend extern defer
each co
```

The words `true`, `false` and `nil` are also literals. See the
[lexical-elements section of the language specification](spec.md#keywords)
for their use in context. Ownership qualifiers (`take`, `borrow`, `shared`,
`weak` and `sync`) and the `pool`/`unsafe` block forms are contextual,
so they remain available as ordinary names outside those positions.
