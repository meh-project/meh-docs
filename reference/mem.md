# mem

## Functions

### fn NewArena() Arena
NewArena creates a scoped resettable arena marker at the current high-water
point. Typical usage:
	arena = mem.NewArena()
	defer arena.Reset()
### fn Mark() uint64
Mark returns a raw arena high-water mark for manual Rewind(mark) pairs.
### fn Rewind(mark:uint64)
Rewind releases all arena allocations made after mark.
### fn Active() bool
Active reports whether the program was built with --memory=arena.
### fn BytesUsed() int64
BytesUsed returns the total mapped bytes currently held by the bump arena.
### fn Permanent(body:fn:>)
Permanent executes body with allocations routed to the persistent allocator
tier so objects created inside body survive Arena.Reset() and mem.Rewind()
under --memory=arena. Outside --memory=arena it simply calls body().
### fn EnterPersistent()
EnterPersistent routes subsequent allocations to the persistent allocator
tier until a matching ExitPersistent() call. Prefer Permanent(...) or pair
with defer mem.ExitPersistent().
### fn ExitPersistent()
ExitPersistent balances a prior EnterPersistent() call.
## Methods

### Reset(Arena)
Reset rewinds the active bump arena back to this Arena's mark, unmapping
any chunks and large direct blocks allocated since NewArena().
### Rewind(Arena)
Rewind is an alias for Reset.
## Types

### Arena
Arena marks the current bump-arena position under --memory=arena so a whole
compiler or request phase can be reclaimed in O(1) via Reset() / Rewind().
Outside --memory=arena (under default ARC), all arena operations are safe
no-ops.
