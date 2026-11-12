# syntax

## Functions

### fn DumpAst(source:string) string, error
DumpAst parses Meh source with the syntax module's own lexer and parser and
returns the canonical AST dump that `mehc dump-ast` prints. The two are
intended to be byte-for-byte identical across compiler and library callers.
### fn Emit(out:list:string, depth:int64, text:string)
Emit appends text to out indented by depth tab characters.
### fn DecodeString(text:string) string
DecodeString unescapes the \e, \n, \r, \t, \\ and \" escape sequences in the
quoted string literal text, returning the raw contents.
### fn Hex2(c:int64) string
Hex2 returns the two lowercase hex digits for the byte value c.
### fn DeclaredNames(items:list:Node) list:string
DeclaredNames returns the top-level names a parsed file declares.
### fn CountLines(src:string) int64, int64, int64
CountLines classifies each line of a source file using the real Meh lexer,
so quoted strings (including multi-line ones) and comments are handled
exactly as the compiler sees them. A line with at least one non-comment
token is code; a line made up of a comment alone is comment; the rest are
blank. Line counting mirrors cloc: a trailing newline does not add a line.
### fn StrHasPrefix(s:string, p:string) bool
StrHasPrefix reports whether the string s starts with the prefix p.
### fn Lex(source:string) list:text.Token
Lex turns Meh source into a token list for the parser. It configures the
text module's Tokenizer for Meh's operators, strings and comments, then
classifies keywords and integer/float literals. Comments come out as
Tok.Comment tokens (including the marker) so a formatter can reproduce them.
### fn Shape(source:string) string, error
Shape parses Meh source and returns it in canonical form, or an error when
the source does not parse. This is the entry point tools call. (Named shape
rather than format, which is a built-in string formatter.)
## Types

### Diagnostic
Diagnostic preserves a compiler message independently of its presentation.
### SyntaxParser
SyntaxParser is the Meh-written recursive-descent parser over a token
stream, producing a top-level item list or a list of errors.
### Tok
Token kinds, mirroring the seed token definitions with Comment appended. The lexer
assigns these to the text module's Token values.
### N
Node kinds. Comments/blank-line trivia live on the node itself (line,
endLine, comments, trailing); the printer renders from these tags.
### Node
Node is a tagged AST node. The meaning of text/text2/value/fvalue/flag and
the three child lists depends on kind (see parser.meh and printer.meh).
### Printer
Printer emits canonical Meh source for a parsed item list.
