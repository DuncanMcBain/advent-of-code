import std.array;
import std.format.read;
import std.stdio;

int main() {
  auto input = File("day1.input", "r");
  auto lines = input.byLineCopy().array();
  int n_zeroes = 0;
  int dial_pos = 50;
  foreach (line; lines) {
    char c;
    int turns;
    formattedRead(line, "%c%d", c, turns);
    turns %= 100;
    turns *= c == 'L' ? -1 : 1;
    dial_pos += turns;
    dial_pos += dial_pos < 0 ? 100 : 0;
    dial_pos -= dial_pos > 99 ? 100 : 0;
    n_zeroes += (dial_pos == 0);
  }
  writeln(n_zeroes);
  return 0;
}
