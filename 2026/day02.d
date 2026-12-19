import aoc.helpers;
import aoc.input;
import std.algorithm;
import std.range;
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
    dist = modulus(dist, cast(int) positions.length);
    if (!dist) dist = 6;
    total_dist += dist;
  }
  writeln(total_dist);

  int[char] sort_order = ['r': 0, 'v': 1, 'b': 2, 'g': 3, 'y': 4, 'o': 5];
  auto rest =
    input.dup.representation.sort!((a, b) => sort_order[a] < sort_order[b]);
  long maximal_dist = 0;
  // loop over all waypoints, but we actually start at r so skip it
  foreach (chr; "rvbgyo".dropOne) {
    auto next = rest.find(chr);
    if (next.empty)
      continue;
    // count the incidences of a letter, but we care about the number of jumps
    auto index = rest.length - next.length;
    maximal_dist += (index - 1) * sort_order.length;
    // Count the distance from one letter to the next letter in the input
    // this will handle missing letters - unlikely, but still
    maximal_dist += modulus(positions[next.front] - positions[rest.front],
        cast(int) positions.length);
    rest = next;
  }
  // account for the tail - it has to count all the way to the end
  maximal_dist += rest.length * sort_order.length;
  writeln(maximal_dist);
  return 0;
}
