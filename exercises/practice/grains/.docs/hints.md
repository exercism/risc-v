# Hints

## General

- A `uint64_t` result goes in `a0` (low half) and `a1` (high half), so set both before `ret`.
- The [64-bit integers concept][64-bit-integers] explains how a 64-bit number is split across two registers.

## Grains on a square

- Square `n` holds 2ⁿ⁻¹ grains: a single bit, at position `n - 1`.
- Positions 0 to 31 are in the low half, and positions 32 to 63 are in the high half.
- `sll` only uses the lowest 5 bits of the shift amount, so shifting by 32 to 63 is the same as shifting by 0 to 31.
- One unsigned comparison of `n - 1` against 64 rejects 0, negative numbers and numbers above 64 together.

## Total grains

- The total is 2⁶⁴ - 1, which has every bit set in both halves.
- You don't need a loop: `li` can load `-1`, which has all 32 bits set.

[64-bit-integers]: https://exercism.org/tracks/risc-v/concepts/64-bit-integers
