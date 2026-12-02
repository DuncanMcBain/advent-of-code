days = [
  'day01',
  'day02',
  'day03',
  'day04',
  'day05',
  'day06',
  'day07',
]

foreach d: days
  executable(d, d + '.d',
    dependencies: aoc_common_dep,
  )

  ut = executable(d + '_test', d + '.d',
    dependencies: aoc_common_dep,
    d_unittest: true,
  )
  test(y + '_' + d, ut, args: ['--DRT-testmode=test-only'])
endforeach
