# mem

## Functions

### fn NewArena() Arena
NewArena creates a new independent slab-owning arena. Outside --memory=arena
it returns a lightweight no-op handle.
### fn SwitchArena(a:Arena) Arena
SwitchArena switches the current thread/coroutine's active bump allocator to
a (passing nil selects the global arena) and returns the previous Arena
handle (nil for the global arena). Safe no-op returning nil outside
--memory=arena.
### fn Mark() uint64
Mark returns a raw arena high-water mark on the currently active arena (or
the global arena if none is selected) for manual Rewind(mark) pairs.
### fn Rewind(mark:uint64)
Rewind releases arena allocations made after mark on the currently active
arena (or the global arena if none is selected).
### fn Active() bool
Active reports whether the program was built with --memory=arena.
### fn BytesUsed() int64
BytesUsed returns the total mapped bytes currently held by the global bump
arena plus all live independent arenas.
### fn Permanent(body:fn:>)
Permanent executes body with allocations routed to the persistent allocator
tier so objects created inside body survive Arena.Reset(), Arena.Destroy(),
and Rewind() under --memory=arena. Outside --memory=arena it simply calls
body().
### fn EnterPersistent()
EnterPersistent routes subsequent allocations to the persistent allocator
tier until a matching ExitPersistent() call. Prefer Permanent(...) or pair
with defer mem.ExitPersistent().
### fn ExitPersistent()
ExitPersistent balances a prior EnterPersistent() call.
## Methods

### Mark(Arena) uint64
Mark records the current high-water mark inside this arena for a
matching Rewind(mark) call.
### Rewind(Arena, mark:uint64)
Rewind resets this arena's bump cursor back to mark, keeping rewound
chunks warm in this arena's freelist without unmapping them.
### Reset(Arena)
Reset rewinds this arena to empty, keeping at most one chunk warm and
unmapping any extra chunks and large direct blocks.
### Destroy(Arena)
Destroy unmaps all chunks and large direct blocks owned by this arena,
immediately returning physical pages to the OS. If this arena is
currently active, SwitchArena automatically reverts to the global arena.
### BytesUsed(Arena) int64
BytesUsed returns the total mapped bytes currently owned by this arena.
## Types

### Arena
Arena is an independent slab-owning bump arena under --memory=arena. Each
Arena owns its own chunk chain and warm freelist, can be selected as the
active allocator via SwitchArena, rewound in hot loops without unmapping,
and independently destroyed to return physical pages to the OS. Outside
--memory=arena (under default ARC), all Arena operations are safe no-ops.
