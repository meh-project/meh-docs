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
DebugLog emits a log entry at Debug severity via the default logger.
### fn InfoLog(message:string)
InfoLog emits a log entry at Info severity via the default logger.
### fn WarnLog(message:string)
WarnLog emits a log entry at Warn severity via the default logger.
### fn ErrorLog(message:string)
ErrorLog emits a log entry at Error severity via the default logger.
## Methods

### WriteLog(Sink, level:int64, line:string)
## Constants

### const Debug:int64
Log severity level constants ordered from most to least verbose.
### const Info:int64
### const Warn:int64
### const Error:int64
## Types

### Sink
Sink receives formatted log lines from the module logger.
