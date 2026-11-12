# floatbits

## Functions

### fn Decimal64(text:string) uint64, error
Decimal64 returns IEEE binary64 bits, rounding the exact decimal value to
nearest with ties to even. It preserves signed zero, rounds underflow through
subnormals and returns infinity on overflow, matching assembler constants.
Grammar is [sign]digits[.digits][e[sign]digits], with at least one mantissa
digit; .5 and 1. are accepted. Whitespace, separators and inf/nan are rejected.
Conversion uses integer arithmetic only, independent of host FP rounding.
