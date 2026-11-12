# slog

## Functions

### fn SetLevel(level:int64)
SetLevel changes the minimum level emitted by the module logger.
### fn Enabled(level:int64) bool
Enabled reports whether level would currently be emitted.
### fn Log(level:int64, message:string)
Log emits message at level. Errors go to stderr; lower levels go to stdout.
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
## Constants

### const Debug:int64
Debug identifies a standard-library constant.
### const Info:int64
Info identifies a standard-library constant.
### const Warn:int64
Warn identifies a standard-library constant.
### const Error:int64
Error identifies a standard-library constant.
