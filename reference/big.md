# big

## Functions

### fn Big(v:int64) BigInt
big builds a BigInt from a signed int64.
### fn BigModInverse(a:BigInt, m:BigInt) BigInt, error
bigModInverse returns x such that a * x = 1 (mod m), or an error when a and
m are not coprime.
### fn Parse(s:string) BigInt, error
parse builds a BigInt from a decimal string, optionally signed.
## Types

### BigInt
BigInt is an arbitrary-precision signed integer.
### Montgomery
Montgomery caches the parameters for repeated modular multiplication by a
fixed odd modulus. Mul, Add and Sub return reduced values without a division,
which is the fast path for elliptic-curve field arithmetic.
