# math

## Functions

### fn Big(v:int64) BigInt
big builds a BigInt from a signed int64.
### fn BigModInverse(a:BigInt, m:BigInt) BigInt, error
BigModInverse returns x such that a * x = 1 (mod m), with 0 <= x < m.
It returns an error if m is non-positive or a and m are not coprime.
### fn Parse(s:string) BigInt, error
parse builds a BigInt from a decimal string, optionally signed.
### fn Decimal64(text:string) uint64, error
Decimal64 returns IEEE binary64 bits, rounding the exact decimal value to
nearest with ties to even. It preserves signed zero, rounds underflow through
subnormals and returns infinity on overflow, matching assembler constants.
Grammar is [sign]digits[.digits][e[sign]digits], with at least one mantissa
digit; .5 and 1. are accepted. Whitespace, separators and inf/nan are rejected.
Conversion uses integer arithmetic only, independent of host FP rounding.
### fn Sqrt(v:float64) float64
Sqrt returns the square root of v.
### fn Cbrt(v:float64) float64
Cbrt returns the cube root of v.
### fn Exp(v:float64) float64
Exp returns e raised to the power v.
### fn Log(v:float64) float64
Log returns the natural logarithm of v.
### fn Log2(v:float64) float64
Log2 returns the base-2 logarithm of v.
### fn Log10(v:float64) float64
Log10 returns the base-10 logarithm of v.
### fn Floor(v:float64) float64
Floor returns the largest integer not greater than v.
### fn Ceil(v:float64) float64
Ceil returns the smallest integer not less than v.
### fn Round(v:float64) float64
Round returns v rounded to the nearest integer.
### fn Trunc(v:float64) float64
Trunc returns v with its fractional part discarded.
### fn Sin(v:float64) float64
Sin returns the sine of v (in radians).
### fn Cos(v:float64) float64
Cos returns the cosine of v (in radians).
### fn Tan(v:float64) float64
Tan returns the tangent of v (in radians).
### fn Asin(v:float64) float64
Asin returns the arcsine of v in radians.
### fn Acos(v:float64) float64
Acos returns the arccosine of v in radians.
### fn Atan(v:float64) float64
Atan returns the arctangent of v in radians.
### fn Atan2(y:float64, x:float64) float64
Atan2 returns the four-quadrant arctangent of y/x in radians.
### fn Hypot(x:float64, y:float64) float64
Hypot returns sqrt(x*x + y*y) without intermediate overflow.
### fn Fmod(x:float64, y:float64) float64
Fmod returns the remainder of x divided by y.
### fn Sinh(v:float64) float64
Sinh returns the hyperbolic sine of v.
### fn Cosh(v:float64) float64
Cosh returns the hyperbolic cosine of v.
### fn Tanh(v:float64) float64
Tanh returns the hyperbolic tangent of v.
### fn Mod(x:float64, y:float64) float64
Mod returns the floating-point remainder of x divided by y.
### fn IsNaN(v:float64) bool
IsNaN reports whether v is not a number.
### fn IsInf(v:float64, sign:int64) bool
The sign parameter is retained for source compatibility with the original
intrinsic; the old implementation reported either infinity regardless of
its value.
### fn Abs[T:numeric](x:T) T
Abs returns the absolute value of a numeric value. Unsigned values are
returned unchanged.
### fn Min[T](a:T, b:T) T
Min returns the smaller of a and b.
### fn Max[T](a:T, b:T) T
Max returns the larger of a and b.
### fn Clamp[T](v:T, lo:T, hi:T) T
Clamp returns v bounded to [lo, hi].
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
## Methods

### Mul(Montgomery, a:BigInt, b:BigInt) BigInt
Mul returns a * b mod m.
### Add(Montgomery, a:BigInt, b:BigInt) BigInt
Add returns a + b mod m.
### Sub(Montgomery, a:BigInt, b:BigInt) BigInt
Sub returns a - b mod m.
## Types

### BigInt
BigInt is an arbitrary-precision signed integer.
### Montgomery
Montgomery caches the parameters for repeated modular multiplication by a
fixed positive odd modulus. Mul, Add and Sub accept signed integers and
return non-negative residues. Already reduced operands need no division,
which is the fast path for elliptic-curve field arithmetic.
