# tab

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
