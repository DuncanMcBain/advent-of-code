module aoc.helpers;

import std.traits : isIntegral, isSigned;

auto modulus(T, U)(T x, U n) if (isIntegral!T && isSigned!T
    && isIntegral!U && isSigned!U) in (n > 0) {
  return ((x % n) + n) % n;
}
