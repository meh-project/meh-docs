# kernel

## Functions

### fn Initialise(platform:Platform)
Initialise forwards the explicit platform lifecycle call.
### fn Idle(platform:Platform)
Idle forwards one idle wait. It returns after a wake or spurious event.
### fn Wake(platform:Platform, cpu:uint64)
Wake forwards a wake request for cpu.
### fn Clock(platform:Platform) uint64
Clock returns platform's monotonic nanosecond counter.
### fn StartCPU(platform:Platform, cpu:uint64, entry:uint64, stack:uint64) bool
StartCPU forwards a secondary CPU start request and its success result.
## Methods

### Initialise(Platform)
Initialise prepares the platform before its caller starts higher-level
kernel work.
### Idle(Platform)
Idle waits until a wake or spurious event, then returns to its caller.
### Wake(Platform, cpu:uint64)
Wake requests that cpu leave Idle. The platform defines CPU numbering and
delivery guarantees.
### Clock(Platform) uint64
Clock returns a monotonically increasing nanosecond counter. Unsigned
wraparound is ordinary arithmetic.
### StartCPU(Platform, cpu:uint64, entry:uint64, stack:uint64) bool
StartCPU requests a secondary CPU begin at entry with stack. It returns
false when the request cannot be started; address validation is platform
responsibility.
## Types

### Platform
Platform provides the freestanding kernel lifecycle boundary. Startup
assembly, linker scripts, interrupt handling, CPU topology and lifecycle
ordering and platform ownership remain platform responsibilities; this
module installs no global platform and dispatches nothing automatically.
