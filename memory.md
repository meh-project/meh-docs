# Memory management

Meh uses one ownership model with three levels of control:

| Level | Use it for |
|---|---|
| Automatic (the default) | ordinary classes, strings, collections and structured scopes |
| Controlled | lexical pools, explicit transfers, sharing and synchronisation contracts |
| Manual (`@manual`) | code that must account for every owned value explicitly |

There is no tracing or cycle-collecting garbage collector. The compiler and
runtime combine reference counting with scope tracking and explicit handles.

## Automatic ownership

Classes, strings, lists, maps, sets and interfaces use reference-counted storage.
Structs are inline values; copying a struct retains any managed fields. Channels,
mutexes, waitgroups and buffers are explicit runtime handles rather than ordinary
reference-counted values.

An ordinary assignment keeps both names usable. The compiler retains or borrows
as needed and releases an owned value when its scope ends. Use `move(x)` when the
source must be consumed:

```text
item = new Item
owner = move(item)
// item is no longer usable here
```

`take(x)` is the explicit transfer form for a value or a consuming parameter:

```text
fn Store(item:take Item)
{
	// Store owns item for the duration of this call.
}

value = new Item
Store(value)
// value was consumed by the call
```

`share(x)` creates another managed handle to a shareable reference. It does not
promote a value out of a pool. `free(x)` consumes a supported owned value or
runtime handle; it is not a general way to nil an arbitrary variable. A class's
`deinit` method runs once, immediately before its final storage is reclaimed.
It is a runtime lifecycle hook and cannot be called directly.
`deinit` may call instance methods, including methods that call other instance
methods, during cleanup. These calls do not extend the object's lifetime;
its managed fields are released and its storage is freed after `deinit` returns.

Parameters borrow by default: the caller keeps ownership, and the callee may use
the argument during the call. Borrowing is non-consuming access; the borrow
itself does not retain the value or extend its lifetime. `borrow T` makes that
parameter contract explicit. If a value must escape the borrow, store it in an
owning destination or create another managed handle with `share(value)` so it is
retained before the borrow ends. A pooled value also needs explicit promotion;
`share` alone does not move it out of its pool.

Results are owned by default. Use `borrow T` for a result that is only valid for
the lifetime of an input, and write `borrow(source) T` when the result is tied to
a particular parameter:

```text
fn Borrow(item:Item) borrow(item) Item
fn Choose(a:Item, b:Item) borrow(a) Item
```

The named source must be the parameter that keeps a source-qualified result
alive. Class methods may also return `borrow(self) T` to expose a field, slice
element, or derived local (such as a map lookup rooted in `self`) without
retaining it; the analyser allows read-only sibling method calls on `self` while
a `borrow(self)` local is live, rejects mutating calls or reassignment of `self`
while the borrow is in use, and ends the borrow after the local's last use. The
analyser rejects use-after-move, double consumption, invalid borrowed results
and ownership transfers that cannot be proved safe. It also inserts scope
cleanup on normal returns and other structured exits.

`strView(source, offset, count)` creates a zero-copy, non-escaping `string` view
into a named `[]byte` or `string` variable or field. A `strView` cannot escape
through `return`, fields, globals, collection literals, closures or channels;
use `str(view)` to copy into an owned string when it must outlive the local
scope.

## Ownership qualifiers

Qualifiers are contextual type syntax:

- `take T` transfers ownership by consuming the argument or value at the
  transfer boundary.
- `borrow T` provides non-owning access for the enclosing call or result
  lifetime. `borrow(source) T` records which argument keeps a borrowed result
  valid; it does not retain that source.
- `shared T` documents and checks a shareable managed reference that may be
  retained independently; it is not a borrow.
- `sync[T]` marks a synchronisable managed reference type. It does not create a
  lock automatically; use channels or a mutex to guard mutable state.
- `weak T` is the persistent non-owning class-field reference. It is zeroing and
  reads as an optional value; unlike a borrow, it may remain in the field after
  the creating call has returned, but it does not keep the target alive.

Owning class fields and container elements retain their contents. Use `weak` for
back-edges. Strong cycles are not collected, so a cycle still needs a weak edge
or an explicit lifecycle break.

## Manual mode

Place `@manual` before a function or module when every owned value must be
accounted for explicitly:

```text
@manual
fn Build() Item
{
	item = new Item
	ret item
}
```

An owned value must be freed, returned or moved on every path. Coroutine handles
also need an explicit `wait`, `cancel`, `detach` or transfer. The compiler reports
leaks, use-after-move and incomplete destruction at scope and module exits.

String and function-value storage is compiler-managed in manual functions too:
these types have no explicit `free` operation. Their local copies and
replacements are released on scope exit, return and cancellation. Classes and
named interfaces retain their explicit manual ownership rules.

`@auto` overrides a manual module for one function. Automatic mode remains the
default when no directive is present.

## Lexical pools

`pool { ... }` introduces a lexical lifetime boundary. A named pool can be used
with allocator receiver syntax:

```text
pool requests
{
	record = requests.new Record
	durable = heap.new Record
	Process(record)
}
```

Unqualified `new` uses the nearest active pool when one is available. `heap.new`
forces ordinary heap allocation. Pool cleanup runs when the block exits,
including `return` and a `break` or `continue` that leaves the pool, and releases
tracked values in reverse construction order. A branch leaving only a nested loop
does not close an enclosing pool early. Nested pools are independent.

The current runtime keeps the normal object representation and records an extra
pool reference, so pool use is a lifetime optimisation rather than a second object
ABI. Pools are lexical only; the former function-level `@pool` directive has
been removed.

A pooled value cannot escape its pool through a return, field, closure, channel or
detached coroutine. The compiler rejects such escapes rather than silently moving
the value to the heap. Passing a pooled value as a borrowed argument is allowed
when the callee cannot retain it. A scoped coroutine created in the pool may use
the value because the enclosing scope waits for it before pool cleanup; detaching
that task is rejected when it captures pooled data.

## Coroutines and lifetime

`co` creates a scoped coroutine. In automatic mode the enclosing scope waits for
unfinished handles, including discarded handles. `wait` joins normally;
`cancel` requests cancellation according to the coroutine runtime's
structured-exit rules. In `@manual` code every handle must be explicitly waited,
cancelled, detached or moved.

```text
pool
{
	state = new State
	task = co Process(state)
	wait(task)
}
```

`detach(task)` consumes the handle and lets the task outlive the current scope.
Detached tasks may receive moved values, safe shared values and runtime handles,
but not lexical borrows or pooled values. Use channels or mutexes for mutable
state shared by concurrent tasks; a `sync[T]` qualifier records that contract but
does not supply an implicit guard.

Generated structured returns clean up active scope frames. Cancellation of a
running task is a scheduling operation, so code that owns external resources
should still use `defer` and explicit handles where it needs deterministic cleanup.

## Explicit handles and buffers

Channels, mutexes and waitgroups are created with `new(...)` and released with
`free(...)`. A buffer is a single-owner byte region, not reference counted:

```text
b = new buffer(64 * 1024)
b.append(strbytes("part "))
out = b.freeze()
free(b)
```

Passing a buffer copies its pointer, not its storage, so free it exactly once.
Buffers are not included in the reference-count leak registry; use AddressSanitizer
for raw-handle leaks and invalid access.

## Unsafe code and FFI

Raw allocation, pointer arithmetic, unchecked casts, ownership reconstruction and
unverified foreign calls require an explicit `unsafe { ... }` block or `@unsafe`
function. FFI signatures use the same ownership qualifiers; safe wrappers should
validate a foreign API once and expose borrowed, owned or consuming operations to
the rest of the program.

## Debugging leaks

Build with `--sanitize=address` for use-after-free, double-free and raw allocation reports:

```sh
mehc build examples/types/arc.meh --sanitize=address
ASAN_OPTIONS=detect_leaks=1 ./arc
```

Set `MEH_LEAK=1` to report reference-counted objects still registered at process
exit, or use the command wrapper:

```sh
mehc run --leakcheck tests/memory/leakmatrix.meh
```

The registry covers managed objects (classes, strings, lists, maps and related
handles), not every raw runtime allocation. A remaining managed cycle is a leak,
not something the runtime collects automatically.

`--runtime auto` omits memory statistics, leak-environment handling, coroutine
tracing, profiling and scheduler statistics. Use `--runtime full` for those
facilities. `--profile-symbols` retains symbols without enabling telemetry.
`mehc run --leakcheck` selects reference-count leak reporting alone; combine
it with `--runtime full` when memory statistics are also needed.

Shared runtime and stdlib images must have the same diagnostic flavour.
The ordinary names select automatic release policy; optional `_full`, `_leak`
and `_arena` pairs provide diagnostics or arena allocation. Missing optional
pairs are built from the selected stdlib sources into the user cache. Explicit
policy requests never fall back to an automatic provider. See
[provider selection](../meh/docs/installation.md#shared-meh-libraries-and-static-modes).

`mehc check --nil file.meh` enables optional nil-use analysis and recognises
guards such as `if value != nil`. It needs no native build tools.

`--sanitize=undefined` checks signed integer arithmetic for overflow. Ordinary
builds treat signed overflow as undefined; unsigned wrap-around is unaffected.
Use `--sanitize=thread` for host Linux/macOS arm64/x86-64 race diagnostics:

```sh
mehc test --sanitize=thread tests/concurrency/state_transitions.meh
```

ThreadSanitizer instruments Meh accesses and runtime synchronisation, including
channels, mutexes, waitgroups, joins and migration. Assembly and foreign code
remain outside that boundary. It cannot be combined with cross-compilation,
static system linking, AddressSanitizer or UBSan. Reports and exit status come
from the target ThreadSanitizer runtime.

The `MEH_PROFILE_*` sampler requires `--runtime full`; `os.ProfileStop()` does
nothing when it is omitted. For scheduler tracing, use the
[coroutine benchmark runners](../meh-bench/coro/README.md).

## Build-time memory modes (`--memory`)

`mehc build`, `mehc run` and `mehc test` accept `--memory`:

- `--memory=arc` (the default): standard deterministic reference counting with
  bounded memory usage. Inline single-threaded ARC fast paths are enabled
  automatically on non-diagnostic ARM64 and AMD64 builds (along with
  pointer-local register allocation, conservative borrowed-alias elision, and
  read-only `for x = list` loop ARC elision on ARM64).
- `--memory=arena`: replaces the slab allocator with a 16-byte-aligned 4 MiB
  chunk bump-pointer allocator, turns `rawFree` and runtime ARC entry points
  into no-ops, and suppresses ARC retain/release codegen on ARM64 and AMD64. String
  copy-on-write mutation (`strAppend`/`strPrepend`) is guarded so aliased
  strings remain immutable, value-type `struct` deep copies are preserved, and
  `defer` statements still execute normally. Automatic class `deinit` is not
  invoked because ARC releases are skipped. `--memory=arena` cannot be combined
  with `--leakcheck` or `--runtime=full`.

In `--memory=arena` mode, `stdlib/mem` provides both checkpoints on the active
arena (`mem.Mark()` and `mem.Rewind(mark)`) and independent, slab-owning arena
handles (`mem.NewArena()`, `mem.SwitchArena(a)`, `a.Mark()`, `a.Rewind(m)`,
`a.Reset()`, `a.Destroy()`, and `a.BytesUsed()`). Each `Arena` owns its own
chunk chain and warm freelist:

- **Lifetime contract:** `a.Rewind(m)` keeps rewound chunks warm in `a`'s
  freelist without `munmap` thrashing in hot inner loops; `a.Reset()` trims back
  to at most one warm 4 MiB chunk and unmaps extra chunks and large direct
  blocks; `a.Destroy()` immediately unmaps all chunks and large direct blocks
  owned by `a` back to the OS (and reverts the active arena to the global arena
  if `a` was active).
- **Coroutine affinity and precedence:** Active arena selection is per coroutine
  (with a process-global fallback outside coroutines), so `mem.SwitchArena(a)`
  swaps the current coroutine's active allocator in O(1), returns the previous
  handle (`nil` for the global arena), and follows that coroutine across workers
  without bleeding into sibling tasks. Allocation routing follows strict
  precedence:
  1. Explicit persistent mode (`mem.EnterPersistent()` / `mem.ExitPersistent()`
     or `mem.Permanent(...)`).
  2. An explicitly selected independent `mem.Arena` (`mem.SwitchArena(a)` with
     `a != nil`).
  3. The persistent fallback for spawned `co` coroutines when no independent
     arena is selected (preventing unsynchronised concurrent bumps on the global
     arena).
  4. The global bump arena.
- **Escape hazard:** Any allocation while a scratch arena is active—including
  growing a slice, map or set whose header lives in a module global,
  mutex-protected cache, or outer-phase arena—places the new backing buffer in
  the active scratch arena. Switch back to the owning arena or bracket the
  mutation with `mem.EnterPersistent()` / `mem.ExitPersistent()` (or
  `mem.Permanent(...)`), and copy any incoming scratch-arena strings or slices
  before storing them, so they survive `Rewind`, `Reset`, or `Destroy`.

Multi-phase programs can ping-pong allocations between phase arenas and destroy
finished phases without monotonic memory growth. Lazy runtime and stdlib globals
(environment caches, register tables, and direct `rawAlloc` storage) allocate
from the persistent allocator tier automatically. Under `--memory=arc`, all of
those calls are safe no-ops.
