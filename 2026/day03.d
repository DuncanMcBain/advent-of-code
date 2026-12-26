import aoc.input;
import std.algorithm.comparison : min;
import std.range;
import std.stdio;
import std.string;

int main () {
  // input can likely be non square
  string[] input = get_input(2026, 3).splitLines;
  auto m = input.front.length;
  auto n = input.length;
  long num_grids = 0;
  foreach (j, line; input) {
    foreach (i, chr; line) {
      // we can check the first character easily
      if (chr != '#') continue;
      auto max_m = m - i;
      auto max_n = n - j;
      // we're bounded by the smallest dimension
      // this is wrong: we need to walk the whole length, but only try small squares
      foreach (k; 1 .. min(max_m, max_n)) {
        if (input[j][i+k] == '#' &&
            input[j+k][i] == '#' &&
            input[j+k][i+k] == '#')
          num_grids++;
      }
    }
  }
  writeln(num_grids);
  return 0;
}
