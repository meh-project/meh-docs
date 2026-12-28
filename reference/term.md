# term

## Functions

### fn Token(name:string) string, error
Token returns an SGR sequence by formatter-token name. Compatibility
spellings are accepted so existing format strings keep their byte output.
### fn Foreground(index:int64) string, error
Foreground returns the 256-colour foreground SGR sequence for index.
### fn Background(index:int64) string, error
Background returns the 256-colour background SGR sequence for index.
### fn ForegroundRGB(red:int64, green:int64, blue:int64) string, error
ForegroundRGB returns a 24-bit foreground colour sequence.
### fn BackgroundRGB(red:int64, green:int64, blue:int64) string, error
BackgroundRGB returns a 24-bit background colour sequence.
### fn CursorUp(n:int64) string
CursorUp moves the cursor n rows upward.
### fn CursorDown(n:int64) string
CursorDown moves the cursor n rows downward.
### fn CursorForward(n:int64) string
CursorForward moves the cursor n columns to the right.
### fn CursorBack(n:int64) string
CursorBack moves the cursor n columns to the left.
### fn CursorNextLine(n:int64) string
CursorNextLine moves n lines down and to column one.
### fn CursorPreviousLine(n:int64) string
CursorPreviousLine moves n lines up and to column one.
### fn CursorColumn(column:int64) string
CursorColumn moves the cursor to the one-based column.
### fn CursorPosition(row:int64, column:int64) string
CursorPosition moves the cursor to a one-based row and column.
### fn ScrollUp(n:int64) string
ScrollUp scrolls the viewport upward by n lines.
### fn ScrollDown(n:int64) string
ScrollDown scrolls the viewport downward by n lines.
### fn InsertLines(n:int64) string
InsertLines inserts n lines at the cursor.
### fn DeleteLines(n:int64) string
DeleteLines deletes n lines at the cursor.
### fn InsertCharacters(n:int64) string
InsertCharacters inserts n blank characters at the cursor.
### fn DeleteCharacters(n:int64) string
DeleteCharacters deletes n characters at the cursor.
### fn New() Editor
### fn IsTerminal(fd:int64) bool
IsTerminal reports whether fd is attached to a terminal.
### fn Size(fd:int64) int64, int64, error
Size returns the terminal dimensions in columns and rows.
### fn Get(fd:int64) State, error
Get captures the current terminal State for file descriptor fd.
### fn Set(fd:int64, state:State) error
Set applies terminal state to file descriptor fd.
### fn Raw(state:State) State, error
Raw returns an independent state with canonical input, echo, translations
and terminal-generated signals disabled.
### fn Configure(state:State, canonical:bool, echo:bool, signals:bool, input:bool, output:bool) State, error
Configure returns an independent state with semantic terminal controls.
### fn Control(state:State, name:string) int64, error
Control returns a named terminal control character: interrupt, quit, erase,
kill, eof, min or time.
### fn WithControl(state:State, name:string, character:int64) State, error
WithControl returns an independent state with one named control character.
## Constants

### const Reset:string
Canonical SGR escape sequences. These values contain raw ANSI bytes and do
not inspect the terminal or NO_COLOR; print and println own that policy.
### const Black:string
Black selects the normal black foreground.
### const Red:string
Red selects the normal red foreground.
### const Green:string
Green selects the normal green foreground.
### const Yellow:string
Yellow selects the normal yellow foreground.
### const Blue:string
Blue selects the normal blue foreground.
### const Magenta:string
Magenta selects the normal magenta foreground.
### const Cyan:string
Cyan selects the normal cyan foreground.
### const White:string
White selects the normal white foreground.
### const Grey:string
Grey selects the bright-black foreground.
### const BrightBlack:string
BrightBlack selects the bright black foreground.
### const BrightRed:string
BrightRed selects the bright red foreground.
### const BrightGreen:string
BrightGreen selects the bright green foreground.
### const BrightYellow:string
BrightYellow selects the bright yellow foreground.
### const BrightBlue:string
BrightBlue selects the bright blue foreground.
### const BrightMagenta:string
BrightMagenta selects the bright magenta foreground.
### const BrightCyan:string
BrightCyan selects the bright cyan foreground.
### const BrightWhite:string
BrightWhite selects the bright white foreground.
### const BackgroundBlack:string
BackgroundBlack selects the black background.
### const BackgroundRed:string
BackgroundRed selects the red background.
### const BackgroundGreen:string
BackgroundGreen selects the green background.
### const BackgroundYellow:string
BackgroundYellow selects the yellow background.
### const BackgroundBlue:string
BackgroundBlue selects the blue background.
### const BackgroundMagenta:string
BackgroundMagenta selects the magenta background.
### const BackgroundCyan:string
BackgroundCyan selects the cyan background.
### const BackgroundWhite:string
BackgroundWhite selects the white background.
### const BackgroundGrey:string
BackgroundGrey selects the bright-black background.
### const BackgroundBrightBlack:string
BackgroundBrightBlack selects the bright black background.
### const BackgroundBrightRed:string
BackgroundBrightRed selects the bright red background.
### const BackgroundBrightGreen:string
BackgroundBrightGreen selects the bright green background.
### const BackgroundBrightYellow:string
BackgroundBrightYellow selects the bright yellow background.
### const BackgroundBrightBlue:string
BackgroundBrightBlue selects the bright blue background.
### const BackgroundBrightMagenta:string
BackgroundBrightMagenta selects the bright magenta background.
### const BackgroundBrightCyan:string
BackgroundBrightCyan selects the bright cyan background.
### const BackgroundBrightWhite:string
BackgroundBrightWhite selects the bright white background.
### const Bold:string
Bold enables bold text.
### const Dim:string
Dim enables dim text.
### const Italic:string
Italic enables italic text.
### const Underline:string
Underline enables underlined text.
### const Blink:string
Blink enables slow blinking text.
### const FastBlink:string
FastBlink enables fast blinking text.
### const Inverse:string
Inverse exchanges foreground and background colours.
### const Hidden:string
Hidden conceals text.
### const Strike:string
Strike enables strikethrough text.
### const ResetBoldDim:string
ResetBoldDim disables bold and dim intensity.
### const ResetItalic:string
ResetItalic disables italic text.
### const ResetUnderline:string
ResetUnderline disables underlining.
### const ResetBlink:string
ResetBlink disables blinking.
### const ResetInverse:string
ResetInverse disables inverse video.
### const ResetHidden:string
ResetHidden disables concealed text.
### const ResetStrike:string
ResetStrike disables strikethrough.
### const ResetForeground:string
ResetForeground restores the default foreground colour.
### const ResetBackground:string
ResetBackground restores the default background colour.
### const Danger:string
Danger selects bold red text.
### const Warning:string
Warning selects bold yellow text.
### const Info:string
Info selects blue text.
### const Success:string
Success selects green text.
### const Muted:string
Muted selects dim text.
### const CursorHome:string
Common terminal-control sequences. ansi only constructs byte sequences;
terminal capability, size and mode policy belong to the term module.
### const SaveCursor:string
### const RestoreCursor:string
### const HideCursor:string
### const ShowCursor:string
### const AlternateScreen:string
### const MainScreen:string
### const ClearScreen:string
### const ClearScreenAndScrollback:string
### const ClearToScreenEnd:string
### const ClearToScreenStart:string
### const ClearLine:string
### const ClearToLineEnd:string
### const ClearToLineStart:string
### const BracketedPaste:string
### const NoBracketedPaste:string
### const RequestCursorPosition:string
## Types

### Editor
Editor uses byte offsets at UTF-8 code-point boundaries. Terminal presentation and
input decoding intentionally remain outside this state container.
### State
State is an opaque, portable terminal configuration snapshot.
