# the solution is in day_06.ex (compiled by mix, so the editor shows errors); this file runs it
Code.require_file("day_06.ex", __DIR__)

# {input, expected} pairs from the puzzle examples
tests = [
  # from the puzzle text: unfolds into 4-9-2 / 1-6-5 / 3-8-7
  {"""
   7-8
   6-9,8
   1-4,6
   5-7,6,2
   9-2,4
   3-1
   8-3
   """, "6"},
  # worked out by hand, not from the puzzle: 10-20-30 / 40-50-60 / 70-80-90
  {"""
   90-60,80
   20-10,30
   50-20,40,60,80
   70-40,80
   10-40
   30-60
   """, "50"},
  # generated, not from the puzzle: 5x5
  #  1  2  3  4  5
  #  6  7  8  9 10
  # 11 12 13 14 15
  # 16 17 18 19 20
  # 21 22 23 24 25
  {"""
   12-11,13,17
   10-9,15,5
   20-25,19
   17-18,16
   3-4,2
   21-16
   18-19
   8-9,3
   19-24,14
   13-8,18
   23-18,24
   7-2,8,6,12
   11-16
   4-5
   9-4,14
   15-20
   6-11
   14-15,13
   1-6,2
   22-21,23,17
   24-25
   """, "13"}
]

for {{input, expected}, i} <- Enum.with_index(tests, 1) do
  got = Day06.solve(input)
  IO.puts("test #{i}: #{if got == expected, do: "ok", else: "FAIL"} got #{got}, expected #{expected}")
  if got != expected, do: System.halt(1)
end

path = Path.join(__DIR__, "input.txt")
if File.exists?(path), do: IO.inspect(Day06.solve(File.read!(path)), label: "real")
