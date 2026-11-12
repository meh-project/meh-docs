# rand

## Functions

### fn Random(n:int64) list:uint8, error
Random provides a standard-library operation.
### fn Bytes(n:int64) list:uint8, error
Bytes returns n cryptographically secure random bytes.
### fn Uint64() uint64
uint64 returns a random value spanning the full uint64 range.
### fn Int64() int64
int64 returns a random non-negative value below 2^56, the full width that
fits an int64 without reinterpretation.
### fn Intn(n:int64) int64
Intn returns an unbiased random integer in [0, n) for every positive int64
bound. Full-width samples are rejected at or above a multiple of n to avoid modulo
bias. n <= 0 returns 0; n == 1 returns 0 without drawing entropy.
### fn Float64() float64
float64 returns a random value in [0, 1) from 48 random bits.
### fn Bool() bool
bool returns a fair random coin flip.
### fn Choice[T](xs:list:T) T
choice returns a uniformly random element of xs. An empty list aborts with a
bounds diagnostic, like indexing an empty list.
### fn Shuffle[T](xs:list:T)
shuffle permutes xs in place with an unbiased Fisher-Yates shuffle, so every
ordering is equally likely.
