# Coroutine secrecy

Coroutine stacks are ordinary process memory. The default runtime does not
promise that a local value is erased merely because its coroutine yields,
parks, completes or is reused. In particular, compiler spills, saved
registers, allocator slack, debugger/core-dump data and values copied through
channels may retain bytes. Native and assembly code is outside the compiler's
visibility and must apply its own clearing policy.

Sensitive code should therefore use an explicit boundary policy supplied by
the application or its platform wrapper:

| Policy | Guarantee | Cost |
|---|---|---|
| ordinary | no secrecy guarantee for coroutine-owned storage; the default | none |
| runtime-clear | clear inactive stack ranges at park, all committed stack bytes at completion, and coroutine context/descriptor storage before reuse | proportional to cleared storage |
| clear-on-release | clear application buffers before dropping the last reference | linear in buffer size |
| isolated | perform sensitive work without yielding or crossing a coroutine/channel boundary, then clear buffers before return | limits concurrency |

Set `MEH_CORO_SECRECY=clear` to enable `runtime-clear`. It is deliberately
opt-in because it adds memory writes at coroutine boundaries. At a park, the
runtime clears only the range that became inactive since the previous park;
the live suspended frames and the registers needed to resume them remain
untouched. After completion or cancellation, it clears the committed stack,
the execution sidecar and descriptor payload before storage is released or
pooled. Stack migration clears the old arena slot after its live bytes have
been copied. Unknown values of `MEH_CORO_SECRECY` retain ordinary behaviour.

`runtime-clear` is a stale-storage reduction mode, not a cryptographic
guarantee. Compiler spills, saved registers, values copied through channels,
native/assembly observations, allocator metadata and debugger/core-dump data
remain outside its guarantee. The `isolated` policy is still required when
sensitive bytes must not cross a coroutine or channel boundary. The compiler
emits precise root records for stack slots that can contain stack addresses,
allowing those addresses to be relocated during migration. Full live-frame
scrubbing still requires saved-register and complete liveness metadata, which
the compiler does not emit.

This document is normative for the current implementation: ordinary
transitions do not scrub memory, while `MEH_CORO_SECRECY=clear` performs the
bounded stale-storage clearing described above. Security-sensitive callers
remain responsible for explicit clearing and for preventing yields across the
sensitive interval.
