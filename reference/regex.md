# regex

## Functions

### fn Match(pattern:string, subject:string) bool, error
Match reports whether pattern matches anywhere in subject.
### fn Find(pattern:string, subject:string) string, error
Find returns the first leftmost-longest match.
### fn FindAll(pattern:string, subject:string) list:string, error
FindAll returns all non-overlapping leftmost-longest matches.
### fn FindIndex(pattern:string, subject:string) list:int64, error
FindIndex returns byte offsets of the first match.
### fn FindAllIndex(pattern:string, subject:string) list:list:int64, error
FindAllIndex returns byte offsets of all matches.
### fn FindSubmatch(pattern:string, subject:string) list:string, error
FindSubmatch returns the first match and capture strings.
### fn FindAllSubmatch(pattern:string, subject:string) list:list:string, error
FindAllSubmatch returns all matches and capture strings.
### fn FindSubmatchIndex(pattern:string, subject:string) list:int64, error
FindSubmatchIndex returns byte offsets of the first match and captures.
### fn FindAllSubmatchIndex(pattern:string, subject:string) list:list:int64, error
FindAllSubmatchIndex returns byte offsets of all matches and captures.
### fn Compile(pattern:string) Regexp, error
Compile parses pattern as a POSIX extended regular expression.
### fn Replace(pattern:string, subject:string, replacement:string) string, error
Replace replaces every non-overlapping match with literal replacement.
### fn Split(pattern:string, subject:string) list:string, error
Split divides subject around every non-overlapping match.
### fn QuoteMeta(text:string) string
QuoteMeta escapes regular-expression metacharacters so text is matched
literally.
## Methods

### Match(Regexp, subject:string) bool
Match reports whether the expression matches anywhere in subject.
### Find(Regexp, subject:string) string
Find returns the first leftmost-longest match, or an empty string.
### FindAll(Regexp, subject:string) list:string
FindAll returns non-overlapping leftmost-longest matches.
### FindIndex(Regexp, subject:string) list:int64
FindIndex returns the byte offsets of the first match, or an empty list.
### FindAllIndex(Regexp, subject:string) list:list:int64
FindAllIndex returns byte offsets for all non-overlapping matches.
### FindSubmatch(Regexp, subject:string) list:string
FindSubmatch returns the first match followed by its capture strings.
### FindAllSubmatch(Regexp, subject:string) list:list:string
FindAllSubmatch returns all matches followed by their capture strings.
### FindSubmatchIndex(Regexp, subject:string) list:int64
FindSubmatchIndex returns byte offsets for the first match and captures.
### FindAllSubmatchIndex(Regexp, subject:string) list:list:int64
FindAllSubmatchIndex returns byte offsets for all matches and captures.
### Replace(Regexp, subject:string, replacement:string) string
Replace replaces every non-overlapping match with literal replacement.
### Split(Regexp, subject:string) list:string
Split divides subject around every non-overlapping match.
### String(Regexp) string
String returns the expression used to compile the value.
## Types

### Regexp
Regexp is a compiled POSIX extended regular expression.
