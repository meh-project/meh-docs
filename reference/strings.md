# strings

## Functions

### fn IsSpace(b:byte) bool
IsSpace reports whether b is a space, tab, line feed or carriage return.
### fn IsAlpha(b:byte) bool
IsAlpha reports whether b is an ASCII letter.
### fn IsDigit(b:byte) bool
IsDigit reports whether b is an ASCII decimal digit.
### fn Trim(s:string) string
Trim removes spaces, tabs and newlines from both ends of s.
### fn TrimLeft(s:string) string
TrimLeft removes spaces, tabs and newlines from the start of s.
### fn TrimRight(s:string) string
TrimRight removes spaces, tabs and newlines from the end of s.
### fn TrimCut(s:string, cutset:string) string
TrimCut removes any byte in cutset from both ends of s.
### fn TrimCutLeft(s:string, cutset:string) string
TrimCutLeft removes any byte in cutset from the start of s.
### fn TrimCutRight(s:string, cutset:string) string
TrimCutRight removes any byte in cutset from the end of s.
### fn TrimPrefix(s:string, prefix:string) string
TrimPrefix returns s with the leading prefix removed, or s unchanged when
the prefix is absent.
### fn TrimSuffix(s:string, suffix:string) string
TrimSuffix returns s with the trailing suffix removed, or s unchanged when
the suffix is absent.
### fn ToLower(s:string) string
ToLower lowercases ASCII letters in s.
### fn ToUpper(s:string) string
ToUpper uppercases ASCII letters in s.
### fn ToTitle(s:string) string
ToTitle upper-cases the first letter of each word, leaving the rest as-is.
### fn EqualFold(s:string, t:string) bool
EqualFold reports whether s and t are equal ignoring ASCII case.
### fn Replace(s:string, old:string, replacement:string) string
Replace returns s with every non-overlapping occurrence of old replaced by
replacement. An empty old and a no-match input return s unchanged; an
overflowing result length returns an empty string.
### fn Repeat(s:string, n:int64) string
Repeat returns s repeated n times. A negative or overflowing length returns
an empty string.
### fn Quote(value:string) string
Quote returns a double-quoted, lossless string literal. It uses familiar
short escapes for common controls and \xNN for every other control byte.
Non-ASCII UTF-8 bytes are preserved unchanged.
### fn Unquote(value:string) string, error
Unquote decodes the string-literal form emitted by Quote. Other quote
styles, malformed escapes and unescaped control bytes are rejected.
### fn Substring(s:string, lo:int64, count:int64) string
Substring returns count bytes of s starting at byte offset lo, clamped to
the string bounds.
### fn ByteAt(s:string, i:int64) int64
ByteAt returns the byte at index i of s, or -1 when out of range.
### fn DropPrefix(s:string, p:string) string
DropPrefix returns s with the leading p removed (the caller checks hasPrefix).
### fn ParseHex(s:string) int64, bool
ParseHex parses an ASCII hexadecimal string via parseInt's 0x handling.
### fn Cut(s:string, sep:string) string, string, bool
Cut splits s at the first occurrence of sep, returning the parts before and
after and whether sep was found at all.
### fn CutPrefix(s:string, prefix:string) string, bool
CutPrefix removes a leading prefix when present, reporting whether it was.
### fn CutSuffix(s:string, suffix:string) string, bool
CutSuffix removes a trailing suffix when present, reporting whether it was.
### fn Contains(s:string, sub:string) bool
Contains reports whether s contains sub.
### fn HasPrefix(s:string, p:string) bool
HasPrefix reports whether s starts with p.
### fn HasSuffix(s:string, p:string) bool
HasSuffix reports whether s ends with p.
### fn IndexOf(s:string, needle:string) int64
IndexOf returns the byte offset of the first occurrence of needle in s, or
-1 when it is absent.
### fn RindexOf(s:string, needle:string) int64
RindexOf returns the byte offset of the last occurrence of needle in s, or
-1 when it is absent.
### fn ContainsAny(s:string, chars:string) bool
ContainsAny reports whether s contains any of the bytes in chars.
### fn ContainsByte(s:string, b:byte) bool
ContainsByte reports whether s contains the byte b.
### fn Count(s:string, sub:string) int64
Count returns the number of non-overlapping occurrences of sub in s. An
empty sub counts every byte boundary.
### fn IndexAny(s:string, chars:string) int64
IndexAny returns the byte offset of the first byte of s that appears in
chars, or -1 when none does.
### fn IndexByte(s:string, b:byte) int64
IndexByte returns the byte offset of the first occurrence of b in s, or -1.
### fn LastIndexAny(s:string, chars:string) int64
LastIndexAny returns the byte offset of the last byte of s that appears in
chars, or -1 when none does.
### fn LastIndexByte(s:string, b:byte) int64
LastIndexByte returns the byte offset of the last occurrence of b in s, or
-1.
### fn Split(s:string, sep:string) list:string
Split splits s on every occurrence of sep. An empty sep returns the whole
string as one element.
### fn SplitLines(input:string) list:string
SplitLines splits input at line feeds and removes carriage returns from CRLF
line endings. Empty lines and a trailing empty line are preserved.
### fn SplitN(s:string, sep:string, n:int64) list:string
SplitN splits s into at most n pieces on sep. A negative n means no limit;
n == 0 or n == 1 returns the whole string as one element.
### fn SplitAfter(s:string, sep:string) list:string
SplitAfter splits s on every occurrence of sep, keeping the separator at
the end of each piece.
### fn SplitAfterN(s:string, sep:string, n:int64) list:string
SplitAfterN splits s into at most n pieces on sep, keeping the separator at
the end of each piece. A negative n means no limit; n == 0 or n == 1
returns the whole string as one element.
### fn Join(xs:list:string, sep:string) string
Join concatenates xs with sep between elements. An overflowing result
length returns an empty string.
### fn Fields(s:string) list:string
Fields splits s on runs of whitespace, dropping empty fields.
### fn Match(pattern:string, subject:string) bool, error
Match is the compatibility spelling for regex.Match.
### fn Find(pattern:string, subject:string) string, error
Find is the compatibility spelling for regex.Find.
### fn FindAll(pattern:string, subject:string) list:string, error
FindAll is the compatibility spelling for regex.FindAll.
### fn RegexReplace(pattern:string, subject:string, replacement:string) string, error
RegexReplace is the compatibility spelling for regex.Replace.
### fn Strlen(s:string) int64
Strlen returns the byte length of s.
### fn Strcmp(s:string, t:string) int32
Strcmp compares s and t byte-wise, returning -1, 0 or 1.
## Methods

### Grow(Builder, additional:int64) error
Grow reserves room for additional bytes.
### Len(Builder) int64
Len reports the number of accumulated bytes.
### Cap(Builder) int64
Cap reports the backing buffer's byte capacity.
### String(Builder) string
String returns an independent snapshot.
### Reset(Builder)
Reset clears the content and retains the backing buffer.
### Append(Builder, value:string) error
Append adds text without a separator.
### AppendBytes(Builder, value:list:byte) error
AppendBytes adds exact bytes without text conversion.
### AppendValues(Builder, values:...any) error
AppendValues renders adjacent values without separators between them.
### AppendFormat(Builder, template:string, values:...any) error
AppendFormat renders a template directly into a byte buffer.
### ListSeparator(Builder, value:string) Builder
ListSeparator changes the delimiter between list elements.
### MapSeparator(Builder, value:string) Builder
MapSeparator changes the delimiter between map entries.
### KeyValueSeparator(Builder, value:string) Builder
KeyValueSeparator changes the delimiter between a map key and value.
### ListBrackets(Builder, open:string, close:string) Builder
ListBrackets changes the opening and closing text around lists.
### MapBrackets(Builder, open:string, close:string) Builder
MapBrackets changes the opening and closing text around maps.
### QuoteStrings(Builder, enabled:bool) Builder
QuoteStrings controls quoting of strings inside collections.
## Types

### Builder
Builder accumulates bytes and renders values with configurable collections.
