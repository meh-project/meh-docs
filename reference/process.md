# process

## Functions

### fn New(args:list:string) Command
### fn ForegroundGroup(fd:int64) int64, error
### fn SetForegroundGroup(fd:int64, group:int64) error
### fn Ignore(sig:int64) error
### fn Default(sig:int64) error
### fn ContinueSignal() int64
### fn LookPath(name:string) string, error
### fn IsExecutable(path:string) bool
## Constants

### const Hangup:int64
### const Interrupt:int64
### const Kill:int64
### const Terminate:int64
### const WaitNoHang:int64
### const WaitStopped:int64
### const WaitContinued:int64
## Types

### Status
### Process
### Command
Command is reusable. Start borrows all values retained by the command.
