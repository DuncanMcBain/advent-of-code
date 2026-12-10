import aoc.helpers;
import aoc.input;
import std.string;
import std.stdio;

int main() {
  auto input = get_input(2026, 2).strip;
  int[char] positions = ['r': 0, 'o': 1, 'y': 2, 'g': 3, 'b': 4, 'v': 5];
  int cur_pos = 0;
  long total_dist = 0;
  foreach (val; input) {
    int dist = positions[val] - cur_pos;
    cur_pos = positions[val];
    dist = modulus(dist, 6);
    if (!dist) dist = 6;
    total_dist += dist;
  }
  writeln(total_dist);
  return 0;
}
