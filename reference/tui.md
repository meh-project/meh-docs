# tui

## Functions

### fn PackStyle(s:Style) int64
PackStyle packs a Style into a compact integer key for fast cell comparisons.
### fn DefaultStyle() Style
DefaultStyle returns a Style with terminal default colours and no attributes.
### fn BlankCell(style:Style) Cell
BlankCell returns a single space cell styled with style.
### fn NewBuffer(columns:int64, rows:int64) Buffer
NewBuffer constructs a blank terminal cell Buffer of size columns x rows.
### fn DiffInto(previous:Buffer, current:Buffer, full:bool, colour:bool, output:list:byte) list:byte
DiffInto computes the ANSI update stream transforming previous into current
and writes it into output (clearing output in place while keeping capacity).
### fn Diff(previous:Buffer, current:Buffer, full:bool, colour:bool) string
Diff returns the ANSI update string transforming previous into current.
### fn CellWidth(value:int64) int64
CellWidth reports the number of terminal cells occupied by one Unicode rune.
### fn TextWidth(value:string) int64
TextWidth reports the terminal-cell width of validated UTF-8 text.
### fn ClipText(value:string, cells:int64) string
ClipText returns the longest UTF-8 prefix that fits in cells.
### fn DisplayGlyph(value:int64, original:string) string
DisplayGlyph returns safe terminal text for a decoded rune.
### fn IsWouldBlock(message:string) bool
IsWouldBlock reports whether an os.Read/os.Write error string represents
EAGAIN / EWOULDBLOCK on macOS, BSD, or Linux.
### fn NewDecoder() Decoder
NewDecoder constructs an input stream Decoder.
### fn NewKey(code:int64, text:string) Event
NewKey constructs a keyboard input Event.
### fn NewMouse(column:int64, row:int64, button:int64, action:int64, shift:bool, alt:bool, ctrl:bool) Event
NewMouse constructs a 0-based terminal mouse input Event.
### fn NewKey(code:int64, text:string) UIMessage
NewKey creates a keyboard input UIMessage with key code and UTF-8 text.
### fn NewResize(columns:int64, rows:int64) UIMessage
NewResize creates a terminal resize UIMessage with the new grid dimensions.
### fn NewTick(at:int64) UIMessage
NewTick creates a periodic timer tick UIMessage stamped at timestamp at.
### fn NewQuit(reason:string) UIMessage
NewQuit creates a termination UIMessage with an explanatory reason.
### fn NewFileChange(path:string) UIMessage
NewFileChange creates a filesystem change UIMessage for path.
### fn NewMouse(column:int64, row:int64, button:int64, action:int64, shift:bool, alt:bool, ctrl:bool) UIMessage
NewMouse creates a mouse event UIMessage at (column, row) with button, action, and modifiers.
### fn FromInputEvent(event:input.Event) UIMessage
FromInputEvent converts a decoded input.Event into a UIMessage.
### fn NewProgram(model:Model, inputFd:int64, outputFd:int64) Program
NewProgram constructs a Program driving model on inputFd and outputFd.
### fn RunTicker(t:Tracker, stopCh:chan:int64, doneCh:chan:int64)
RunTicker drives 100 ms TTY spinner updates until stopCh receives a value.
It exits immediately when t is nil or not attached to a TTY.
### fn NewTracker(verb:string, doneVerb:string, unit:string, totalItems:int64, totalBytes:int64, workerCount:int64) Tracker
NewTracker constructs a progress Tracker.
### fn SpinnerFrame(frame:int64) string
SpinnerFrame returns the braille spinner glyph for frame.
### fn SpinnerFrameStyle(frame:int64, ascii:bool) string
SpinnerFrameStyle returns either a braille or ASCII spinner glyph for frame.
### fn RenderBar(done:int64, total:int64, width:int64) string
RenderBar renders a fixed-width Unicode progress bar with percentage.
### fn RenderBarStyle(done:int64, total:int64, width:int64, ascii:bool) string
RenderBarStyle renders a fixed-width Unicode or ASCII progress bar with percentage.
### fn FormatBytes(n:int64) string
FormatBytes formats a byte count in human-readable IEC units (B, KiB, MiB, GiB).
### fn FormatDuration(secs:int64) string
FormatDuration formats an elapsed duration in seconds as e.g. "0s", "3s", or "1m 12s".
### fn WatchSignals(tracker:Tracker, note:string) SignalGuard
WatchSignals restores terminal state if the process receives a termination
signal while tracker is active.
### fn Termination() list:int64
Termination returns the signals that ask an interactive programme to exit.
### fn Name(sig:int64) string
Name returns the conventional name of sig, or its number when unknown.
### fn ExitCode(sig:int64) int64
ExitCode returns the shell convention for a process ended by sig.
### fn Watch(sigs:list:int64, grace:int64, fallback:fn:int64>error) Watcher, error
Watch forwards each signal in sigs to the returned Watcher's channel. Pass a
nil fallback to rely solely on the owner draining Signals.
### fn NewField(value:string) Field
NewField constructs a Field with value and the cursor placed at the end.
### fn FieldWordLeft(field:Field)
FieldWordLeft moves field's cursor left by one word.
### fn FieldWordRight(field:Field)
FieldWordRight moves field's cursor right by one word.
### fn FieldView(field:Field, cells:int64) string, int64
FieldView returns a clipped slice of field.Value that fits within cells
alongside the 0-based cursor cell offset within that slice.
### fn FieldSetCursorAtCell(field:Field, cells:int64, cell:int64)
FieldSetCursorAtCell places field's cursor at the UTF-8 boundary nearest a
visible 0-based cell offset within a viewport of width cells.
### fn HandleFieldKey(field:Field, code:int64, text:string) bool
HandleFieldKey applies conventional cursor movement, deletion, and text
insertion controls to field. Returns true when the key was handled.
### fn HandleFieldEvent(field:Field, event:input.Event) bool
HandleFieldEvent applies a keyboard input.Event to field.
### fn DrawField(buf:buffer.Buffer, column:int64, row:int64, width:int64, field:Field, style:buffer.Style, placeCursor:bool) int64
DrawField renders field into buf at (column, row) within width cells and
optionally places and shows the terminal cursor at the active cell.
Returns the 0-based cursor cell offset within the field.
## Methods

### Valid(Buffer, column:int64, row:int64) bool
### At(Buffer, column:int64, row:int64) Cell, bool
At returns the Cell at (column, row) and true, or a blank cell and false
if out of bounds.
### Glyph(Buffer, value:int64) string
### Reset(Buffer)
Reset marks the buffer to be cleared lazily on the next draw or diff,
resets cursor position to (1, 1), and hides the cursor.
### Set(Buffer, column:int64, row:int64, glyph:string, width:int64, style:Style)
Set writes a single cell at (column, row), cleaning up orphaned halves
when overwriting part of a wide glyph.
### SetASCII(Buffer, column:int64, row:int64, asciiByte:int64, style:Style, packedStyle:int64)
SetASCII writes a single ASCII cell using a pre-packed style key.
### Fill(Buffer, column:int64, row:int64, width:int64, height:int64, style:Style)
Fill fills a rectangle with blank cells using style.
### PlaceCursor(Buffer, column:int64, row:int64)
PlaceCursor positions the 1-based terminal cursor and makes it visible.
### HideCursor(Buffer)
HideCursor hides the terminal cursor for the current frame.
### Text(Buffer, column:int64, row:int64, value:string, style:Style) int64
Text writes UTF-8 text starting at (column, row) and returns the ending column.
### TextPadded(Buffer, column:int64, row:int64, width:int64, value:string, style:Style) int64
TextPadded fills a 1-row band and writes clipped text into it.
### Border(Buffer, column:int64, row:int64, width:int64, height:int64, style:Style)
Border draws a single-line Unicode box border around a rectangle.
### CentredRect(Buffer, width:int64, height:int64, reservedTop:int64, reservedBottom:int64) Rect
CentredRect centres a bounded panel between reservedTop and reservedBottom rows.
### Panel(Buffer, rect:Rect, fill:Style, border:Style)
Panel clears and borders a rectangular overlay.
### Flush(Decoder) list:Event
Flush emits a bare Escape event if a lone ESC byte is pending.
### Feed(Decoder, value:int64) list:Event
Feed processes one input byte and returns any completed events.
### Poll(Decoder, fd:int64) list:Event, error
Poll performs a non-blocking read from fd and returns any decoded events.
### EventKind(Event) int64
### InputCode(Event) int64
### InputText(Event) string
### InputModifiers(Event) int64
### MouseColumn(Event) int64
### MouseRow(Event) int64
### MouseButton(Event) int64
### MouseAction(Event) int64
### MouseShift(Event) bool
### MouseAlt(Event) bool
### MouseCtrl(Event) bool
### MessageKind(UIMessage) int64
### InputCode(UIMessage) int64
### InputText(UIMessage) string
### Width(UIMessage) int64
### Height(UIMessage) int64
### MouseColumn(UIMessage) int64
### MouseRow(UIMessage) int64
### MouseButton(UIMessage) int64
### MouseAction(UIMessage) int64
### MouseShift(UIMessage) bool
### MouseAlt(UIMessage) bool
### MouseCtrl(UIMessage) bool
### FilePath(UIMessage) string
### Update(Model, message:UIMessage) bool
### View(Model, buf:buffer.Buffer)
### RenderVersion(Model) int64
### Close(Program)
Close releases the Program's inbox channel.
### Messages(Program) chan:MessageBox
Messages returns the channel used to push external messages into Run.
### Send(Program, message:UIMessage)
Send enqueues message onto the Program's inbox.
### Run(Program) error
Run enters raw alternate-screen mode, drives the event loop until the
Model stops or a termination signal arrives, and restores the terminal.
### IsTTY(Tracker) bool
IsTTY reports whether stdout is a terminal receiving live progress updates.
### Start(Tracker)
Start begins rendering progress. On a TTY it hides the cursor and draws
the initial footer; otherwise it prints a plain header line.
### SetWorker(Tracker, slot:int64, name:string, size:int64, phase:string, attempt:int64)
SetWorker updates the active task and phase for a worker slot.
### Skip(Tracker, slot:int64, name:string, size:int64, reason:string)
Skip records an item that did not need work (e.g. an already-present blob).
### Complete(Tracker, slot:int64, name:string, size:int64, err:error)
Complete records a finished or failed task and prints its permanent log line.
### Tick(Tracker)
Tick advances the spinner animation frame and redraws the live footer.
### AbortForSignal(Tracker)
AbortForSignal restores terminal state from a signal handler without
blocking on self.lock or a flow-controlled stdout descriptor.
### Abort(Tracker)
Abort clears the live footer and restores terminal state without printing
a completion summary.
### Finish(Tracker)
Finish clears the live footer, restores the cursor, and prints a concise
completion summary.
### Cancel(SignalGuard)
Cancel removes the installed signal handlers.
### Acknowledge(Watcher)
Acknowledge reports that the owner received a signal and is acting on it.
### Stop(Watcher)
Stop cancels every registration. It is safe to call more than once. The
channels stay allocated because a delivery copied before cancellation
may still run once.
## Constants

### const EventKey:int64
### const EventMouse:int64
### const ModShift:int64
### const ModAlt:int64
### const ModCtrl:int64
### const ModSuper:int64
### const ModMeta:int64
### const MouseLeft:int64
### const MouseMiddle:int64
### const MouseRight:int64
### const MouseWheelUp:int64
### const MouseWheelDown:int64
### const MousePress:int64
### const MouseRelease:int64
### const MouseDrag:int64
### const MouseWheel:int64
### const KeyNone:int64
### const KeyEnter:int64
### const KeyBackspace:int64
### const KeyTab:int64
### const KeyEscape:int64
### const KeyUp:int64
### const KeyDown:int64
### const KeyLeft:int64
### const KeyRight:int64
### const KeyHome:int64
### const KeyEnd:int64
### const KeyDelete:int64
### const KeyPageUp:int64
### const KeyPageDown:int64
### const KeyCtrlPageUp:int64
### const KeyCtrlPageDown:int64
### const KeyF12:int64
### const KeyF11:int64
### const KeyF10:int64
### const KeyF9:int64
### const KeyF8:int64
### const KeyF7:int64
### const KeyF6:int64
### const KeyAltLeft:int64
### const KeyAltRight:int64
### const KeyAltUp:int64
### const KeyAltDown:int64
### const KeyAltBackspace:int64
### const KeyAltDelete:int64
### const KeyCtrlBackspace:int64
### const KeyCtrlDelete:int64
### const KeyCtrlShiftS:int64
### const KeyCtrlShiftD:int64
### const KeyCtrlJ:int64
### const KeyCtrlShiftJ:int64
### const KeyCtrlC:int64
### const KeyCtrlD:int64
### const KeyCtrlL:int64
### const KeyCtrlT:int64
### const KeyCtrlQ:int64
### const KeyCtrlS:int64
### const KeyCtrlF:int64
### const KeyCtrlR:int64
### const KeyCtrlG:int64
### const KeyCtrlV:int64
### const KeyCtrlX:int64
### const KeyCtrlZ:int64
### const KeyCtrlY:int64
### const KeyCtrlO:int64
### const KeyCtrlP:int64
### const KeyCtrlW:int64
### const KeyShiftEnter:int64
### const KeyAltEnter:int64
### const KeyCtrlShiftZ:int64
### const KeyShiftLeft:int64
### const KeyShiftRight:int64
### const KeyShiftUp:int64
### const KeyShiftDown:int64
### const KeyShiftHome:int64
### const KeyShiftEnd:int64
### const KeyShiftAltLeft:int64
### const KeyShiftAltRight:int64
### const KeyboardProtocolEnable:string
### const KeyboardProtocolDisable:string
### const MouseProtocolEnable:string
### const MouseProtocolDisable:string
### const MessageKey:int64
### const MessageResize:int64
### const MessageTick:int64
### const MessageQuit:int64
### const MessageMouse:int64
### const MessageFileChange:int64
### const MessageCustom:int64
### const MouseLeft:int64
### const MouseMiddle:int64
### const MouseRight:int64
### const MouseWheelUp:int64
### const MouseWheelDown:int64
### const MousePress:int64
### const MouseRelease:int64
### const MouseDrag:int64
### const MouseWheel:int64
### const KeyNone:int64
### const KeyEnter:int64
### const KeyBackspace:int64
### const KeyTab:int64
### const KeyEscape:int64
### const KeyUp:int64
### const KeyDown:int64
### const KeyLeft:int64
### const KeyRight:int64
### const KeyHome:int64
### const KeyEnd:int64
### const KeyDelete:int64
### const KeyPageUp:int64
### const KeyPageDown:int64
### const KeyCtrlPageUp:int64
### const KeyCtrlPageDown:int64
### const KeyF12:int64
### const KeyF11:int64
### const KeyF10:int64
### const KeyF9:int64
### const KeyF8:int64
### const KeyF7:int64
### const KeyF6:int64
### const KeyAltLeft:int64
### const KeyAltRight:int64
### const KeyAltUp:int64
### const KeyAltDown:int64
### const KeyAltBackspace:int64
### const KeyAltDelete:int64
### const KeyCtrlBackspace:int64
### const KeyCtrlDelete:int64
### const KeyCtrlShiftS:int64
### const KeyCtrlShiftD:int64
### const KeyCtrlJ:int64
### const KeyCtrlShiftJ:int64
### const KeyCtrlC:int64
### const KeyCtrlD:int64
### const KeyCtrlL:int64
### const KeyCtrlT:int64
### const KeyCtrlQ:int64
### const KeyCtrlS:int64
### const KeyCtrlF:int64
### const KeyCtrlR:int64
### const KeyCtrlG:int64
### const KeyCtrlV:int64
### const KeyCtrlX:int64
### const KeyCtrlZ:int64
### const KeyCtrlY:int64
### const KeyCtrlO:int64
### const KeyCtrlP:int64
### const KeyCtrlW:int64
### const KeyShiftEnter:int64
### const KeyAltEnter:int64
### const KeyCtrlShiftZ:int64
### const KeyShiftLeft:int64
### const KeyShiftRight:int64
### const KeyShiftUp:int64
### const KeyShiftDown:int64
### const KeyShiftHome:int64
### const KeyShiftEnd:int64
### const KeyShiftAltLeft:int64
### const KeyShiftAltRight:int64
### const KeyboardProtocolEnable:string
### const KeyboardProtocolDisable:string
### const MouseProtocolEnable:string
### const MouseProtocolDisable:string
### const ProgramSignalGrace:int64
ProgramSignalGrace bounds how long a termination signal waits for the main
loop before the terminal is restored from the signal callback instead.
## Types

### Style
Style describes terminal cell colours and text attributes.
Foreground and Background use -1 for the terminal default colour, or a
256-colour palette index (0-255).
### Cell
Cell holds one rendered terminal cell. Width is 1 for normal glyphs, 2 for
the leading cell of a wide rune, and 0 for the trailing continuation cell.
### Rect
Rect describes a rectangular screen region in 0-based cell coordinates.
### Buffer
Buffer is an off-screen terminal cell grid with cursor state and fast cell
signatures for differential rendering.
### Decoder
Decoder incrementally decodes raw terminal byte streams into keyboard and
SGR mouse events, including Kitty keyboard protocol, xterm modifyOtherKeys,
bracketed paste, and multi-byte UTF-8 sequences.
### Event
Event represents one decoded terminal keyboard or SGR mouse input event.
### UIMessage
UIMessage carries keyboard, mouse, resize, tick, signal, or application events
into a Model's Update loop.
### Model
Model is the Elm-style application interface driven by Program.
### MessageBox
MessageBox wraps a UIMessage for delivery over Program.Inbox.
### Program
Program owns the terminal lifecycle, raw input loop, differential buffer
rendering, and termination signal recovery for a full-screen Model.
### Tracker
Tracker renders live multi-worker progress on a TTY (overall progress bar +
per-worker braille/ASCII spinners + permanent completion log) and falls back
to plain line-by-line output when stdout is not a TTY.
### SignalGuard
SignalGuard cancels signal handlers installed during a tracked operation.
### Watcher
Watcher forwards delivered signals to Signals so the owner handles them in
its own loop instead of in a callback running concurrently with it. When a
fallback is set and the owner does not Acknowledge within the grace period,
the fallback runs in the delivery callback; this covers an owner that is
stuck and can no longer drain the channel.
### Field
Field is a reusable, UTF-8-safe single-line text input widget.
