# syntax

## Functions

### fn PrepareParallelParse()
PrepareParallelParse marks the shared read-only empty slice sentinels
immortal so concurrent SyntaxParser workers do not contend on their
reference counts.
### fn NewParsedNode(kind:int64) Node
NewParsedNode constructs a Node whose optional child lists share empty
sentinels until populated via AddExtra/AddMore/AddTail/AddTparam/AddComment
or assigned a fresh slice.
### fn DumpAst(source:string) string, error
DumpAst parses Meh source with the syntax module's own lexer and parser and
returns the canonical AST dump that `mehc dump-ast` prints. The two are
intended to be byte-for-byte identical across compiler and library callers.
### fn Emit(out:list:string, depth:int64, text:string)
Emit appends text to out indented by depth tab characters.
### fn Hex2(c:int64) string
Hex2 returns the two lowercase hex digits for the byte value c.
### fn CopyEditorNodes(nodes:list:Node) list:Node
CopyEditorNodes deep-copies parsed AST nodes so each analysis pass can
mutate bindings without affecting the cached EditorSource.
### fn ShapeParsed(source:string) string, list:Node, error
ShapeParsed parses Meh source once and returns both the canonical formatted
text and the parsed top-level items, or an error when the source does not parse.
### fn Shape(source:string) string, error
Shape parses Meh source and returns it in canonical form, or an error when
the source does not parse. This is the entry point tools call. (Named shape
rather than format, which is a built-in string formatter.)
### fn Lex(source:string) list:text.Token
Lex turns Meh source into a token list for the parser, including comments
as Tok.Comment tokens so formatters and doc tools can reproduce trivia.
### fn LexCode(source:string) list:text.Token
LexCode turns Meh source into a token list for compilation, skipping comment
trivia while preserving unterminated block-comment diagnostics.
### fn CountLines(src:string) int64, int64, int64
CountLines classifies each physical line as blank, comment or code. It
recognises the same comment, quote and escape boundaries as Lex without
constructing tokens. A trailing newline does not add a line.
### fn DecodeString(text:string) string
DecodeString unescapes the \e, \n, \r, \t, \\ and \" escape sequences in the
quoted string literal text, returning the raw contents.
### fn StrHasPrefix(s:string, p:string) bool
StrHasPrefix reports whether the string s starts with the prefix p.
### fn DeclaredNames(items:list:Node) list:string
DeclaredNames returns the top-level names a parsed file declares.
## Methods

### AddExtra(Node, child:Node)
### AddMore(Node, child:Node)
### AddTail(Node, child:Node)
### AddTparam(Node, child:Node)
### AddComment(Node, text:string)
## Types

### Tok
Token kinds assigned by the lexer to the text module's Token values.
### N
Node kinds. Comments/blank-line trivia live on the node itself (line,
endLine, comments, trailing); the printer renders from these tags.
### Node
Node is a tagged AST node. The meaning of text/text2/value/fvalue/flag and
the three child lists depends on kind (see parser.meh and printer.meh).
### Diagnostic
Diagnostic preserves a compiler message independently of its presentation.
### EditorSource
EditorSource retains a pristine parse for one document revision. Each
analysis receives independent nodes because name resolution rewrites them.
### LineKind
### SyntaxParser
### Printer
Printer emits canonical Meh source for a parsed item list.
