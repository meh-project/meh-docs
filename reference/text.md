# text

## Functions

### fn Tabulate(input:string, twoColMode:bool) string
tabulate splits input into whitespace-separated columns and aligns them.
With twoColMode the first word forms the first column and the rest of the
line forms the second, for command lists and label-description layouts.
### fn TabulateTSV(input:string) string
tabulateTSV aligns tab-separated input, keeping empty cells as columns.
### fn SplitColumns(input:string, twoColMode:bool) list:list:string
splitColumns returns the rows of input as whitespace-separated cells,
skipping blank lines. In twoColMode the first word is the first cell and
the remaining words are joined into the second.
### fn SplitColumnsTSV(input:string) list:list:string
splitColumnsTSV returns the rows of input split on tabs, preserving empty
cells. Blank lines are skipped.
### fn TabulateCSV(input:string) string
tabulateCSV parses comma-separated input and aligns it, separating the
header from the data with a dashed line. Fields may be quoted; a "" inside
a quoted field is a literal quote, and records end on newlines (CRLF
included). Blank records are skipped.
## Types

### Parser
Parser is a cursor over a list of Token values for recursive-descent
parsing. Token kinds are plain int64 codes, so it works with any tokeniser.
The token list is expected to end with an end-of-input token (kind 0), which
current() returns once the list is exhausted.
### Checkpoint
Checkpoint is a Scanner position that can be restored later, giving lookahead
and backtracking without re-scanning the source.
### Scanner
Scanner is a low-level cursor over a string, tracking line, column and byte
offset. It is the foundation for any hand-rolled text parser: tokenisers,
JSON, CSV, config files, templates. Lines and columns are 1-based; peek and
peekAt return 0 past the end of input.
### Token
Token is one item produced by a Tokenizer: a kind code the caller
interprets, the matched text (exactly as it appears in the source), and its
position. Kind 0 is reserved for the end-of-input token.
### Tokenizer
Tokenizer turns text into a stream of Token values using a small set of
rules: an operator table matched longest-first, identifiers, numbers
(decimal, hexadecimal, binary, octal and floats), quoted strings with
backslash escapes and raw-quoted runs (no escapes), with whitespace and
line comments skipped between tokens.
Token kinds are int64 codes chosen by the caller; the defaults are 1..4 and
kind 0 always marks the end of input. Configure with addOperator, addQuote,
addRawQuote and addComment before the first scan(). C-style block comments
are opt-in through setBlockComments; their error token uses kind -1.
