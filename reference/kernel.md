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

## Types

### Platform

Platform is the explicit freestanding kernel lifecycle boundary. Its caller
chooses callback order, while startup assembly, linker scripts, interrupt
handling, CPU topology, cache policy and physical-address validation remain
platform responsibilities. `Idle` returns after a wake or spurious event.
`Clock` returns monotonic nanoseconds, with normal unsigned wraparound.
`StartCPU` returns false when a start request cannot be made.

The kernel, rather than the standard library, owns UART, mailbox, framebuffer,
GPIO and Raspberry Pi board policy. Unsafe freestanding Arm64 code may use
`rawAsm` for one literal instruction when no typed primitive applies.
