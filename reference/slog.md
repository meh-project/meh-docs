# slog

## Functions

### fn SetLevel(level:int64)
SetLevel changes the minimum level emitted by the module logger.
### fn SetScrubber(policy:scrub.Policy)
SetScrubber installs a scrub.Policy applied to all emitted log messages.
Pass nil to disable scrubbing.
### fn ClearScrubber()
ClearScrubber disables automatic log scrubbing.
### fn SetSink(sink:Sink)
SetSink routes formatted log lines to sink instead of stdout/stderr.
Pass nil to restore default stdout/stderr output.
### fn Enabled(level:int64) bool
Enabled reports whether level would currently be emitted.
### fn FormatLine(prefix:string, level:int64, message:string) string
FormatLine formats a log line, scrubbing prefix and message when a scrubber policy is active.
### fn Log(level:int64, message:string)
Log emits message at level. Errors go to stderr; lower levels go to stdout unless a Sink is installed.
### fn LogPrefix(prefix:string, level:int64, message:string)
LogPrefix emits a message with a caller-supplied prefix.
### fn DebugLog(message:string)
DebugLog provides a standard-library operation.
### fn InfoLog(message:string)
InfoLog provides a standard-library operation.
### fn WarnLog(message:string)
WarnLog provides a standard-library operation.
### fn ErrorLog(message:string)
ErrorLog provides a standard-library operation.
## Methods

### WriteLog(Sink, level:int64, line:string)
## Constants

### const Debug:int64
Debug identifies a standard-library constant.
### const Info:int64
Info identifies a standard-library constant.
### const Warn:int64
Warn identifies a standard-library constant.
### const Error:int64
Error identifies a standard-library constant.
## Types

### Sink
Sink receives formatted log lines from the module logger.
