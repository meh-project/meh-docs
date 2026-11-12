# event

## Functions

### fn Wait(fd:int64, events:int64, timeoutMs:int64) int64, error
Wait waits for fd and returns its observed readiness bits.
### fn Poll(fds:list:int64, events:list:int64, timeoutMs:int64) list:int64, error
Poll waits over fds and returns one readiness mask for each input fd.
## Constants

### const Read:int64
Poll event bits. Error, Hangup and Invalid are always reported when present.
### const Priority:int64
### const Write:int64
### const Error:int64
### const Hangup:int64
### const Invalid:int64
