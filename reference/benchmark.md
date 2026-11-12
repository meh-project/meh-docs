# benchmark

## Functions

### fn CoroPoolStart() int64
CoroPoolStart starts the configured coroutine worker pool.
### fn CoroPoolWake() int64
CoroPoolWake wakes and acknowledges every idle background worker.
### fn CoroDisableNativeWorkers()
CoroDisableNativeWorkers permanently restricts this process to worker zero.
### fn CoroForcePublication() int64
CoroForcePublication enables scheduler-batch publication and returns the old threshold.
### fn CoroRestorePublication(previous:int64)
CoroRestorePublication restores the threshold returned by CoroForcePublication.
### fn CoroWorkerIdentity() int64
CoroWorkerIdentity returns the current scheduler worker's stable ordinal.
### fn CoroTaskCount(defaultCount:int64) int64
CoroTaskCount returns BENCH_TASKS when it is a positive integer, otherwise
the workload's stable default count.
### fn FormatDuration(ns:int64) string
FormatDuration formats benchmark durations without losing the nanosecond
value used for comparisons. Sub-millisecond values remain integral; longer
values use a fixed three-decimal millisecond representation.
## Types

### Bench
A Bench times named steps. The runner constructs one per benchmark
function; report() prints the collected table.
Step spans use the runtime's monotonic nanosecond counter.
timeCommand returns [elapsed nanoseconds, peak RSS in KiB, exit status].
