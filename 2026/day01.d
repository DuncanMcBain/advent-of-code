import aoc.input;
import std.algorithm;
import std.conv;
import std.range;
import std.stdio;
import std.string : lineSplitter;

int main() {
  auto lines = get_input(year: 2026, day: 1);
  int[int] counts;
  foreach (line; lines.lineSplitter) {
    int key = to!int(line);
    counts[key]++;
  }
  auto incidences = counts.byKeyValue.array.sort!"a.value > b.value";
  writeln(incidences.take(3).map!"a.key".fold!"a * b"(1));
  writeln(incidences.retro.take(3).map!"a.key".fold!"a * b"(1));
  return 0;
}
