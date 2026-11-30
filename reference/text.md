# text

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
