# math

## Functions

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
