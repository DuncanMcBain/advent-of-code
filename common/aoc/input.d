module aoc.input;

import std.conv : text;
import std.file;
import std.format;
import std.net.curl;
import std.path;
import std.process : environment;
import std.string : strip;

private string find_repo_root() {
  string dir = dirName(thisExePath());
  while (!exists(buildPath(dir, ".git"))) {
    auto parent = dirName(dir);
    if (parent == dir) // we have reached the system root
      throw new Exception("Cannot identify repo root");
    dir = parent;
  }
  return dir;
}

string get_input(int year, int day) {
  auto repo_root = find_repo_root();
  auto input_path = buildPath(repo_root, "inputs", text(i"$(year)"),
      format!"day%02d"(day));
  if (exists(input_path))
    return readText(input_path);
  auto session_cookie = environment.get("AOC_SESSION");
  if (session_cookie.length == 0) { // null or empty env var
    auto default_file = expandTilde("~/.config/aoc/session");
    if (exists(default_file))
      session_cookie = readText(default_file);
    else
      throw new Exception("No session cookie in environment or default file");
  }
  auto http = HTTP();
  http.addRequestHeader("Cookie", "session=" ~ strip(session_cookie));
  string ua = "github.com/DuncanMcBain/advent-of-code git@mail.duncanmcba.in";
  http.addRequestHeader("User-Agent", ua);
  string url = text(i"https://adventofcode.com/$(year)/day/$(day)/input");
  auto content = get(url, http);
  if (http.statusLine.code != 200)
    throw new Exception("HTTP response 200, is cookie valid? Code: " ~
        text(i"$(http.statusLine.code)"));
  mkdirRecurse(dirName(input_path));
  write(input_path, content);
  return content.idup;
}

