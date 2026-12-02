import std.array;
import std.format.read;
import std.stdio;

int main() {
  auto input = File("day1.input", "r");
  auto lines = input.byLineCopy().array();
  int n_zeroes = 0;
  int method_0x = 0;
  int dial_pos = 50;
  foreach (line; lines) {
    char c;
    int turns;
    formattedRead(line, "%c%d", c, turns);
    bool on_zero = dial_pos == 0;
    // each of these adds a zero, / truncates
    int hundreds = turns / 100;
    // alt method sees each full rotation
    method_0x += hundreds;
    // So remove those from the turns count
    turns %= 100;
    // left is actually negative
    turns *= c == 'L' ? -1 : 1;
    // Turn the dial
    dial_pos += turns;
    // if we go outside the range, that is passing a zero, unless the dial
    // started on the zero position, then we only see it once
    method_0x += ((dial_pos < 0) || (dial_pos > 100)) && !on_zero;
    // Wrap the dial into the correct range
    dial_pos += dial_pos < 0 ? 100 : 0;
    dial_pos -= dial_pos > 99 ? 100 : 0;
    // Count when we hit the zero point
    n_zeroes += (dial_pos == 0);
  }
  writeln("on zero: ", n_zeroes, "\nhit zero: ", method_0x, "\nsum: ",
      n_zeroes + method_0x);
  return 0;
}
