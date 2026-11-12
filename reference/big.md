# big

## Functions

### fn Big(v:int64) BigInt
big builds a BigInt from a signed int64.
### fn BigModInverse(a:BigInt, m:BigInt) BigInt, error
BigModInverse returns x such that a * x = 1 (mod m), with 0 <= x < m.
It returns an error if m is non-positive or a and m are not coprime.
### fn Parse(s:string) BigInt, error
parse builds a BigInt from a decimal string, optionally signed.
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
