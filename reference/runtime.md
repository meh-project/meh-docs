# runtime

## Functions

### fn RuntimeMeasureAllocations(body:fn:>) int64, int64
RuntimeMeasureAllocations measures raw allocation requests made by body.
### fn RuntimeMeasureAllocations(_body:fn:>) int64, int64
Hosted allocation observations require a native harness.
### fn BuilderReserve(data:list:byte, need:int64) error
BuilderReserve grows an existing byte list while preserving its length.
### fn BuilderClear(data:list:byte)
BuilderClear preserves the backing allocation.
### fn BuilderValues(out:list:byte, values:list:any, listSeparator:string, mapSeparator:string, keyValueSeparator:string, listOpen:string, listClose:string, mapOpen:string, mapClose:string, quoteStrings:bool) error
BuilderValues appends adjacent values to a fresh byte buffer.
### fn BuilderFormat(out:list:byte, template:string, values:list:any, listSeparator:string, mapSeparator:string, keyValueSeparator:string, listOpen:string, listClose:string, mapOpen:string, mapClose:string, quoteStrings:bool) error
BuilderFormat renders a template directly into out.
### fn CopyBytes(destination:list:byte, destinationOffset:int64, source:list:byte, sourceOffset:int64, count:int64) bool
CopyBytes copies count bytes between bounded ranges with snapshot semantics,
including overlapping views. Invalid ranges return false without writing.
### fn WorkerCount() int64
WorkerCount returns the configured total of scheduler workers, including the
calling worker. Native blocking services should reserve a worker for accepts.
The policy is available before scheduler initialisation as well.
### fn DispatchPending()
DispatchPending publishes this worker's runnable tasks and pending wakeups
before a native blocking operation. It does not make that operation async.
### fn RuntimeBenchmarkPoolStart() int64
BenchmarkPoolStart starts the configured background pool and waits up to
five seconds for every requested worker. It returns newly-created workers,
or -1 if creation or readiness is incomplete.
### fn RuntimeBenchmarkPoolWake() int64
BenchmarkPoolWake wakes an idle, ready pool and waits up to five seconds for
one acknowledged condition-variable dispatch generation from every worker.
### fn RuntimeBenchmarkDisableNativeWorkers()
BenchmarkDisableNativeWorkers permanently disables worker creation in this process.
### fn RuntimeBenchmarkForcePublication() int64
BenchmarkForcePublication temporarily makes each eligible enqueue publish.
### fn RuntimeBenchmarkRestorePublication(previous:int64)
### fn RuntimeBenchmarkWorkerIdentity() int64
BenchmarkWorkerIdentity returns the stable scheduler-worker ordinal.
### fn RuntimeProfileEnter(site:string)
### fn RuntimeProfileLeave()
### fn PrintDestinationAnsi(fd:int64) bool
PrintDestinationAnsi reports the print colour policy for a file descriptor.
### fn RenderTemplate(format:string, count:int64, strip:bool, render:fn:int64;FmtSpec>string) string
RenderTemplate adapts shared format traversal to host-defined argument values.
### fn RenderScalar(kind:string, integer:int64, floating:float64, text:string, spec:FmtSpec, quoted:bool) string
RenderScalar renders a host scalar with the native format rules.
### fn DefaultFormatSpec() FmtSpec
DefaultFormatSpec returns the default scalar format specification.
### fn PrintLiteral(fd:int64, text:string)
PrintLiteral writes already rendered bytes completely, without interpreting them.
### fn Format(layout:string, epoch:int64) string
Format renders a strftime layout against the local clock, mirroring
meh_os_format.
### fn FormatUTC(layout:string, epoch:int64) string
FormatUTC renders a strftime layout against the UTC clock, mirroring
meh_os_formatutc.
### fn Progname() string
Progname provides a standard-library operation.
### fn MehRuntimeAmd64BootstrapFrames() uint64
MehRuntimeAmd64BootstrapFrames identifies matching stack-preparation
providers. A bounded callback entry and its root registration fit two
native margins; callers reserve a third margin for the assembly bridge.
Callbacks check their own body and subsequent calls before growth.
Keep this distinct from the release/list callback capability so older
providers cannot silently satisfy the new startup contract.
Capability queries run before caller growth checks: keep them tiny leaves.
### fn MehRuntimeAmd64CallbackFrames() uint64
MehRuntimeAmd64CallbackFrames identifies providers whose release/list
callback paths preserve the frame chain and fit the compiler's callback
margin. Native recursive cleanup requires this symbol and matching margin.
Runtime code uses heap/raw scalar state, not movable user-frame addresses.
The query itself runs before caller growth checks and must stay a tiny leaf.
### fn RegexReplace(pattern:string, subject:string, replacement:string) string, error
RegexReplace is the exported runtime bridge for the regex module's normal
Replace wrapper.
### fn RegexMatch(pattern:string, subject:string) bool, error
RegexMatch is an exported compatibility bridge for the strings module.
### fn RegexFind(pattern:string, subject:string) string, error
RegexFind is an exported compatibility bridge for the strings module.
### fn RegexFindAll(pattern:string, subject:string) list:string, error
RegexFindAll is an exported compatibility bridge for the strings module.
### fn RegexFindIndex(pattern:string, subject:string) list:int64, error
RegexFindIndex is an exported compatibility bridge for the regex module.
### fn RegexFindAllIndex(pattern:string, subject:string) list:list:int64, error
RegexFindAllIndex is an exported compatibility bridge for the regex module.
### fn RegexFindSubmatch(pattern:string, subject:string) list:string, error
RegexFindSubmatch is an exported compatibility bridge for the regex module.
### fn RegexFindAllSubmatch(pattern:string, subject:string) list:list:string, error
RegexFindAllSubmatch is an exported compatibility bridge for the regex module.
### fn RegexFindSubmatchIndex(pattern:string, subject:string) list:int64, error
RegexFindSubmatchIndex is an exported compatibility bridge for the regex module.
### fn RegexFindAllSubmatchIndex(pattern:string, subject:string) list:list:int64, error
RegexFindAllSubmatchIndex is an exported compatibility bridge for the regex module.
### fn RegexSplit(pattern:string, subject:string) list:string, error
RegexSplit is the exported runtime bridge for the regex module's normal
Split wrapper.
### fn MehRuntimeABI() int64
MehRuntimeABI identifies the process-wide runtime ABI used by external
shared-library builds. It stays separate from the language and compiler
versions so the loader can reject an incompatible runtime.
## Constants

### const AllocHeaderSize:uint64
### const AllocChunkSize:uint64
### const AllocLargeLimit:uint64
### const DirectFlag:uint64
### const ChanSendHeadOffset:int64
Channel policy, ported from meh_runtime.cpp. Meh owns the channel state and
all sender and receiver waiter lists. Select waiters share those queues with
ordinary operations, just as they do in the Go runtime. The native side only exposes
opaque coroutine park/wake transitions whose layout is architecture-
dependent. The channel struct is stable: element_size at offset 0, capacity
at 8, count at 16, head at 24, tail at 32, closed at 40, slot at 48,
buffer at 56, and Meh waiter-list heads at 64/72 with matching tails at
80/88. The final word is the channel's independent lock. Channel state
and waiter-list mutation use this lock; scheduler state is not involved in
ordinary send/receive operations.
### const ChanRecvHeadOffset:int64
### const ChanSendTailOffset:int64
### const ChanRecvTailOffset:int64
### const ChanLockOffset:int64
### const ChanSize:int64
### const ChanStatsLockRetries:int64
### const ChanStatsWaiterScans:int64
### const ChanStatsSelectCriticalTotal:int64
### const ChanStatsSelectCriticalCount:int64
### const ChanStatsSelectCriticalMax:int64
### const ChanStatsSelectDirectCommits:int64
### const ChanStatsSelectDirectAttempts:int64
### const ChanNodeSelectFlag:int64
### const ChanNodeRemovedFlag:int64
### const ChanNodeDirectFlag:int64
### const CoroCounterSlotStride:int64
### const CoroCounterMaxSlots:int64
### const CoroPoolGlobalMax:int64
CoroPoolGlobalMax identifies a standard-library constant.
### const CoroArenaPrivateStackOffset:int64
### const CoroWorkerDiscoveryGroupOffset:int64
### const CoroWorkerDiscoveryCreditOffset:int64
### const CoroDescriptorReturnContextOffset:int64
The coroutine descriptor layout is stable across the supported 64-bit
targets; the execution sidecar remains architecture-specific below it.
### const CoroDescriptorFunctionOffset:int64
CoroDescriptorFunctionOffset identifies a standard-library constant.
### const CoroDescriptorArgumentOffset:int64
CoroDescriptorArgumentOffset identifies a standard-library constant.
### const CoroDescriptorScheduleNextOffset:int64
CoroDescriptorScheduleNextOffset identifies a standard-library constant.
### const CoroDescriptorWakeNextOffset:int64
CoroDescriptorWakeNextOffset identifies a standard-library constant.
### const CoroDescriptorIDOffset:int64
CoroDescriptorIDOffset identifies a standard-library constant.
### const CoroDescriptorMetaIDOffset:int64
CoroDescriptorMetaIDOffset identifies a standard-library constant.
### const CoroDescriptorStateOffset:int64
CoroDescriptorStateOffset identifies a standard-library constant.
### const CoroDescriptorWakePendingOffset:int64
CoroDescriptorWakePendingOffset identifies a standard-library constant.
### const CoroDescriptorWaiterSlotOffset:int64
CoroDescriptorWaiterSlotOffset identifies a standard-library constant.
### const CoroDescriptorUseArenaOffset:int64
CoroDescriptorUseArenaOffset identifies a standard-library constant.
### const CoroDescriptorFromSlabOffset:int64
CoroDescriptorFromSlabOffset identifies a standard-library constant.
### const CoroCancelRequestedFlag:int64
CoroCancelRequestedFlag marks a registered descriptor whose cancellation
request is already visible to the worker. It shares the descriptor flags
word with slab ownership and trace sampling state.
### const CoroCapturePendingFlag:int64
Only inspected for a stopped descriptor whose wrapper has never started.
### const CoroDescriptorCaptureReleaseOffset:int64
### const CoroDescriptorInlineArgsOffset:int64
CoroDescriptorInlineArgsOffset identifies a standard-library constant.
### const CoroDescriptorOwnedArgumentOffset:int64
CoroDescriptorOwnedArgumentOffset identifies a standard-library constant.
### const CoroDescriptorScopeGroupOffset:int64
Scoped coroutine bookkeeping lives in the descriptor so discarded scoped
tasks do not need a registry-array slot. These fields are only live while a
descriptor is attached to a lexical scope. ScopeRoot points to the combined
lexical record; ScopeGroup points to the owning record for a scoped child.
### const CoroDescriptorScopeRootOffset:int64
### const CoroDescriptorChannelTransferOffset:int64
Reserve offset 168 for the TSan fibre in every descriptor layout. Ordinary
channel transfers use separate storage that stays fixed when stacks move.
### const CoroDescriptorChannelCleanupOffset:int64
### const CoroDescriptorParkKindOffset:int64
CoroDescriptorParkKindOffset identifies a standard-library constant.
### const CoroDescriptorParkChannelOffset:int64
CoroDescriptorParkChannelOffset identifies a standard-library constant.
### const CoroDescriptorParkObjectOffset:int64
CoroDescriptorParkObjectOffset identifies a standard-library constant.
### const CoroDescriptorParkCasesOffset:int64
CoroDescriptorParkCasesOffset identifies a standard-library constant.
### const CoroDescriptorParkCountOffset:int64
CoroDescriptorParkCountOffset identifies a standard-library constant.
### const CoroDescriptorParkWaiterOffset:int64
CoroDescriptorParkWaiterOffset identifies a standard-library constant.
### const CoroStateRunnable:int64
CoroStateRunnable identifies a standard-library constant.
### const CoroStateParking:int64
CoroStateParking identifies a standard-library constant.
### const CoroStateParked:int64
CoroStateParked identifies a standard-library constant.
### const CoroStateDone:int64
CoroStateDone identifies a standard-library constant.
### const JoinTargetOffset:int64
The lifecycle lock protects the table and waiter chains. The head lives at
offset zero so the shared waiter helper can unlink through the entry.
### const JoinIDOffset:int64
### const JoinNextOffset:int64
### const CoroPoolWorkerCacheMax:int64
CoroPoolWorkerCacheMax identifies a standard-library constant.
### const CoroPoolScopeCacheMax:int64
### const CoroScopeRecordCacheNextOffset:int64
### const CoroScopePreviousOffset:int64
Scope records combine the lexical frame and its child group. The record is
[previous, first block, last block, tracked count, group lock, child count,
waiter head, parked-child head, embedded waiter node, owner/guard state,
discovery budget, cache link]. A block is [next, count, 64 task handles].
### const CoroScopeFirstBlockOffset:int64
### const CoroScopeLastBlockOffset:int64
### const CoroScopeTrackedCountOffset:int64
### const CoroScopeLockOffset:int64
### const CoroScopeSharedOffset:int64
Offset 36 is padding after the 32-bit group lock.  It records whether a
child has ever been attached, so an untouched scope record cannot be
referenced by another coroutine and can be reclaimed without its lock.
### const CoroScopeChildCountOffset:int64
### const CoroScopeWaiterHeadOffset:int64
### const CoroScopeParkedOffset:int64
### const CoroScopeWaiterNodeOffset:int64
### const CoroScopeOwnerOffset:int64
### const CoroScopeDiscoveryBudgetOffset:int64
### const CoroScopeRecordSize:int64
### const CoroScopeOwnerFlag:int64
### const CoroScopeGuardUnit:int64
### const CoroTraceSampledFlag:int64
### const CoroTraceDecisionFlag:int64
### const MemoryStatRawAllocs:int64
Opt-in memory telemetry for regression tests and release verification. It
deliberately stays outside the language API: MEH_MEMORY_STATS=1 enables one
machine-readable shutdown line without changing programme semantics.
### const MemoryStatRawFrees:int64
### const MemoryStatReuseHits:int64
### const MemoryStatChunkMaps:int64
### const MemoryStatDirectMaps:int64
### const MemoryStatDirectUnmaps:int64
### const MemoryStatLockAcquires:int64
### const MemoryStatLockRetries:int64
### const MemoryStatRetains:int64
### const MemoryStatReleases:int64
### const MemoryStatDestroys:int64
### const MemoryStatCount:int64
### const MemoryTraceRecordSize:int64
Full-runtime memory tracing uses bounded raw storage, never managed values
while recording. One diagnostic lock orders allocation lifetimes and the
actual reference-count operations; timings are not performance measurements.
### const WaitObjectLockOffset:int64
Mutex policy. The lock flag and waiter list are both Meh-owned; each mutex
carries its own short-lived lock so unrelated mutexes do not contend on the
scheduler coordination lock.
### const PoolFrameSize:uint64
### const PoolEntrySize:uint64
### const PoolClass:uint64
Entry kinds understood by poolEnd.  The callback in aux is used by class
and list entries; map and set callbacks are stored by the container itself.
### const PoolList:uint64
### const PoolMap:uint64
### const PoolSet:uint64
### const PoolByteList:uint64
### const ProcessWaitNoHang:uint64
ProcessWaitNoHang requests a non-blocking process wait.
### const ProcessWaitStopped:uint64
### const ProcessWaitContinued:uint64
### const ProcessWaitStillRunning:int64
ProcessWaitStillRunning identifies a standard-library constant.
### const ProcessCaptureLimit:int64
ProcessCaptureLimit identifies a standard-library constant.
### const ProcessPollInput:int64
ProcessPollInput identifies a standard-library constant.
### const ProcessPollError:int64
ProcessPollError identifies a standard-library constant.
### const ProcessPollHangup:int64
ProcessPollHangup identifies a standard-library constant.
### const ProcessPollInvalid:int64
ProcessPollInvalid identifies a standard-library constant.
### const CoroDescriptorRaceFiberOffset:int64
### const CoroWorkerRaceFiberOffset:int64
### const RaceNoSync:uint32
### const RaceMutexNotStatic:uint32
### const RaceMutexTryLock:uint32
### const RaceMutexTryLockFailed:uint32
### const RxEmpty:int64
RxEmpty is the empty regular-expression AST node tag.
### const RxLiteral:int64
RxLiteral identifies a standard-library constant.
### const RxAny:int64
RxAny identifies a standard-library constant.
### const RxClass:int64
RxClass identifies a standard-library constant.
### const RxStart:int64
RxStart identifies a standard-library constant.
### const RxEnd:int64
RxEnd identifies a standard-library constant.
### const RxSequence:int64
RxSequence identifies a standard-library constant.
### const RxAlternative:int64
RxAlternative identifies a standard-library constant.
### const RxStar:int64
RxStar identifies a standard-library constant.
### const RxPlus:int64
RxPlus identifies a standard-library constant.
### const RxOptional:int64
RxOptional identifies a standard-library constant.
### const RxGroup:int64
### const RxRepeat:int64
### const RxWordBoundary:int64
RxWordBoundary is a zero-width assertion at a word/non-word transition.
### const RxNonWordBoundary:int64
RxNonWordBoundary is a zero-width assertion away from any word transition.
### const RxMaxPattern:int64
### const RxMaxNodes:int64
### const RxMaxRepeat:int64
### const RxMaxStates:int64
### const SchedGlobalShardCount:int64
### const SchedWorkerTakeBatch:int64
SchedWorkerTakeBatch identifies a standard-library constant.
### const SchedStatsLocalEnqueue:int64
### const SchedStatsLocalDequeue:int64
### const SchedStatsGlobalPublish:int64
### const SchedStatsGlobalTake:int64
### const SchedStatsWorkerCreated:int64
### const SchedStatsWorkerReady:int64
### const SchedStatsWakeCheck:int64
### const SchedStatsSignal:int64
### const SchedStatsBroadcast:int64
### const SchedStatsWorkersScanned:int64
### const SchedStatsWorkersSignalled:int64
### const SchedStatsWorkerStartTotal:int64
### const SchedStatsWorkerStartCount:int64
### const SchedStatsWorkerStartMax:int64
### const SchedStatsWaitTotal:int64
### const SchedStatsWaitCount:int64
### const SchedStatsWaitMax:int64
### const SchedStatsBroadcastTotal:int64
### const SchedStatsBroadcastCount:int64
### const SchedStatsBroadcastMax:int64
### const SchedStatsScopedChildren:int64
Causal scheduler diagnostics. Keep these appended so existing report
indices remain stable for tools which consume the older counters.
### const SchedStatsScopedLocalEnqueue:int64
### const SchedStatsSeedArm:int64
### const SchedStatsSeedPublication:int64
### const SchedStatsOrdinaryPublication:int64
### const SchedStatsActiveWorkers:int64
### const SchedStatsIdleEnter:int64
### const SchedStatsIdleLeave:int64
### const SchedStatsGlobalPushItems:int64
### const SchedStatsGlobalPopItems:int64
### const SchedStatsLockAcquire:int64
### const SchedStatsLockCASFailure:int64
### const SchedStatsGlobalEpisodes:int64
### const SchedStatsSignalEpisodes:int64
### const SchedStatsEpisodeWork:int64
### const SchedStatsGlobalTakeWork:int64
### const SchedStatsSignalWork:int64
### const SchedStatsDataSlots:int64
### const SchedEpisodeGlobalFlag:int64
### const SchedEpisodeSignalFlag:int64
### const ProcessStdoutFd:int64
### const ProcessStderrFd:int64
ProcessStderrFd identifies a standard-library constant.
### const ProcessExecFailure:int64
ProcessExecFailure identifies a standard-library constant.
### const CoroContextSize:int64
### const SyscallRead:uint64
WASI has no stable six-argument Unix syscall ABI. The generic host layer
remains type-checkable with these constants, while every unsupported call
returns ENOSYS and is converted into an ordinary Meh error by its caller.
### const SyscallWrite:uint64
### const SyscallOpen:uint64
### const SyscallOpenat:uint64
### const SyscallClose:uint64
### const SyscallFsync:uint64
### const SyscallLseek:uint64
### const SyscallGetppid:uint64
### const SyscallGetpid:uint64
### const SyscallGetuid:uint64
### const SyscallGeteuid:uint64
### const SyscallGetgid:uint64
### const SyscallGetegid:uint64
### const SyscallClockGettime:uint64
### const SyscallNanosleep:uint64
### const SyscallGettimeofday:uint64
### const SyscallSelect:uint64
### const SyscallPoll:uint64
### const SyscallPpoll:uint64
### const SyscallPipe:uint64
### const SyscallDup2:uint64
### const SyscallSocket:uint64
### const SyscallAccept:uint64
### const SyscallShutdown:uint64
### const SyscallConnect:uint64
### const SyscallBind:uint64
### const SyscallListen:uint64
### const SyscallSetsockopt:uint64
### const SyscallGetsockopt:uint64
### const SyscallSendto:uint64
### const SyscallRecvfrom:uint64
### const SyscallGetsockname:uint64
### const SyscallGetpeername:uint64
### const NetAfInet:uint64
### const NetAfInet6:uint64
### const NetAfUnix:uint64
### const NetUnixPathOffset:int64
### const NetUnixPathMax:int64
### const NetSockaddrFamilyOffset:int64
### const NetSockaddrLengthOffset:int64
### const NetSockStream:uint64
### const NetSockDatagram:uint64
### const NetSolSocket:uint64
### const NetSoReuseaddr:uint64
### const NetSoNosigpipe:uint64
### const NetSoRcvtimeo:uint64
### const NetSoSndtimeo:uint64
### const ClockRealtime:uint64
### const ClockMonotonic:uint64
### const SyscallFork:uint64
### const ProcessForkFlags:uint64
### const SyscallExecve:uint64
### const SyscallExit:uint64
### const SyscallProcessExit:uint64
### const SyscallWait4:uint64
### const SyscallKill:uint64
### const SyscallSetpgid:uint64
### const SyscallSetsid:uint64
### const SyscallGetpgid:uint64
### const SyscallGetsid:uint64
### const SyscallSigaction:uint64
### const ProcessUsageRssOffset:int64
### const ProcessUsageRssDivisor:int64
### const SyscallUnlink:uint64
### const SyscallRename:uint64
### const SyscallRmdir:uint64
### const SyscallMkdir:uint64
### const SyscallChmod:uint64
### const SyscallFchmodat:uint64
### const SyscallSymlink:uint64
### const SyscallReadlink:uint64
### const SyscallReadlinkat:uint64
### const SyscallUmask:uint64
### const SyscallGetcwd:uint64
### const SyscallFcntl:uint64
### const SyscallChdir:uint64
### const FcntlDupFd:uint64
### const FcntlGetFd:uint64
### const FcntlSetFd:uint64
### const FcntlGetFl:uint64
### const FcntlSetFl:uint64
### const FdCloseOnExec:uint64
### const OpenNonBlocking:uint64
### const FcntlGetpath:uint64
### const SyscallUname:uint64
### const SyscallGethostname:uint64
### const SyscallGetrandom:uint64
### const SyscallSysctl:uint64
### const SyscallIoctl:uint64
### const IoctlIsattyRequest:uint64
### const IoctlWinsizeRequest:uint64
### const IoctlGetForegroundGroup:uint64
### const IoctlSetForegroundGroup:uint64
### const IoctlTermiosGet:uint64
### const IoctlTermiosSet:uint64
### const TermiosSize:int64
### const TermiosIflagOffset:int64
### const TermiosOflagOffset:int64
### const TermiosLflagOffset:int64
### const TermiosControlOffset:int64
### const TermiosVminIndex:int64
### const TermiosVtimeIndex:int64
### const TermiosInterruptIndex:int64
### const TermiosQuitIndex:int64
### const TermiosEraseIndex:int64
### const TermiosKillIndex:int64
### const TermiosEofIndex:int64
### const TermiosIcrnl:uint64
### const TermiosIxOn:uint64
### const TermiosOpost:uint64
### const TermiosIcanon:uint64
### const TermiosEcho:uint64
### const TermiosIsig:uint64
### const RandomMaxChunk:uint64
### const UnameFieldSize:int64
### const UnameFieldCount:int64
### const UnameFieldStorageCount:int64
### const SyscallStat64:uint64
### const SyscallGetdirentries64:uint64
### const DarwinStatModeOffset:int64
### const DarwinStatMtimeOffset:int64
### const DarwinStatSizeOffset:int64
### const StatTypeMask:int64
### const StatTypeDirectory:int64
### const StatTypeRegular:int64
### const SyscallUnlinkat:uint64
### const SyscallRenameat:uint64
### const SyscallMkdirat:uint64
### const SyscallSymlinkat:uint64
### const OpenRead:uint64
### const OpenWrite:uint64
### const OpenReadWrite:uint64
### const OpenCreate:uint64
### const OpenExclusive:uint64
### const OpenTruncate:uint64
### const OpenAppend:uint64
### const ErrnoNoEntry:int64
### const ErrnoExist:int64
### const AtFdcwd:int64
### const RuntimePageSize:int64
### const CoroExecRootsOffset:int64
### const CoroExecSize:int64
### const CoroExecStackOffset:int64
### const CoroExecReservationOffset:int64
### const CoroExecCommittedOffset:int64
### const CoroExecArenaOffset:int64
### const CoroExecUsableOffset:int64
### const CoroExecGuardOffset:int64
### const CoroExecScrubOffset:int64
### const CoroExecStartedOffset:int64
### const CoroSlabStride:int64
### const SyscallPipe2:uint64
### const OpenCloseOnExec:uint64
### const FcntlDupFdCloseOnExec:uint64
### const SyscallAccess:uint64
### const SyscallFaccessat:uint64
### const WaitContinuedFlag:uint64
### const WaitContinuedStatus:int64
### const TermiosCflagOffset:int64
### const TermiosIgnbrk:uint64
### const TermiosBrkint:uint64
### const TermiosIgnpar:uint64
### const TermiosParmrk:uint64
### const TermiosInpck:uint64
### const TermiosIstrip:uint64
### const TermiosInlcr:uint64
### const TermiosIgncr:uint64
### const TermiosIxOff:uint64
### const TermiosIxAny:uint64
### const TermiosCsize:uint64
### const TermiosParenb:uint64
### const TermiosCs8:uint64
### const TermiosEchonl:uint64
### const TermiosIexten:uint64
### const TermiosPendin:uint64
## Types

### BuilderOptions
BuilderOptions controls collection rendering without changing format().
### CoroCancellationCleanup
### CoroCancellationCleanupJob
### RuntimeEmbeddedFile
The compiler passes immutable manifest records through this raw ABI. The
runtime copies them into process-local managed storage, so generated
binaries do not retain a dependency on the compiler's input files.
### FmtSpec
FmtSpec holds one parsed format verb with its flags and width.
### RxMatch
