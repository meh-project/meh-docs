# test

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
### fn MedianBounds(values:list:int64) MedianInterval
MedianBounds gives a distribution-free confidence interval for the median
of independent observations. Two 97.5% intervals have joint coverage of
at least 95%. Short series can have an unbounded interval.
### fn Compare(before:list:int64, after:list:int64) string
Compare reports a direction only for disjoint median confidence intervals.
### fn Cases[T](t:Tester, values:list:T, name:fn:T>string, body:fn:Tester;T>)
Cases runs a named assertion body for each supplied value in order.
### fn Property(t:Tester, label:string, iterations:int64, predicate:fn:int64>bool)
Property checks a deterministic sequence of case seeds.
### fn Fuzz(t:Tester, label:string, iterations:int64, maxBytes:int64, predicate:fn:list:byte>bool)
Fuzz generates bounded byte inputs reproducibly from each case seed.
## Types

### Bench
A Bench times named steps. The runner constructs one per benchmark
function; report() prints the collected table.
Step spans use the runtime's monotonic nanosecond counter.
timeCommand returns [elapsed nanoseconds, peak RSS in KiB, exit status].
### MedianInterval
MedianInterval represents a distribution-free confidence interval for a median.
### Tester
A Tester records the results of one test run. The runner constructs one per
test function and calls summary() at the end; the returned failure count is
the test's exit code contribution.
