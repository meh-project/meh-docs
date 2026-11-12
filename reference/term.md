# term

## Functions

### fn IsTerminal(fd:int64) bool
IsTerminal reports whether fd is attached to a terminal.
### fn Size(fd:int64) int64, int64, error
Size returns the terminal dimensions in columns and rows.
### fn Get(fd:int64) State, error
### fn Set(fd:int64, state:State) error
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
## Types

### State
State is an opaque, portable terminal configuration snapshot.
