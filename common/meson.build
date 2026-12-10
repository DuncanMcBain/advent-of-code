curl_dep = dependency('libcurl')
aoc_common_lib = static_library('aoc_common', 'aoc/input.d', 'aoc/helpers.d',
  include_directories: include_directories('.'), dependencies: curl_dep)
aoc_common_dep = declare_dependency(link_with: aoc_common_lib,
  include_directories: include_directories('.'), dependencies: curl_dep)
# TODO: tests, when they exist
