# the solution is in day_03.ex (compiled by mix, so the editor shows errors); this file runs it
Code.require_file("day_03.ex", __DIR__)

tests = [
  {"""
   #...#
   .....
   .....
   .....
   #...#
   """, 1},
  {"""
   .#..#
   .....
   .....
   .#..#
   .....
   """, 1},
  {"""
   .....
   .....
   .##..
   .##..
   .....
   """, 1},
  {"""
   #.###
   .##.#
   ##.##
   .#.#.
   .##.#
   """, 1},
  {"""
   #..#
   .##.
   .##.
   #..#
   """, 2},
  {"""
   #...#
   .....
   ..#.#
   .....
   #.#.#
   """, 2},
  {"""
   #...#..
   .......
   ..#...#
   .......
   #...#..
   .......
   ..#...#
   """, 2},
  {"""
   .##..
   .##.#
   .....
   #.##.
   ..##.
   """, 2},
  {"""
   #.#.#
   .....
   #.#.#
   .....
   #.#.#
   """, 5},
  {"""
   #####
   #####
   #####
   #####
   #####
   """, 30}
]

for {{input, expected}, i} <- Enum.with_index(tests, 1) do
  got = Day03.solve(input)
  IO.puts("test #{i}: #{if got == expected, do: "ok", else: "FAIL"} got #{got}, expected #{expected}")
  if got != expected, do: System.halt(1)
end

path = Path.join(__DIR__, "input.txt")
if File.exists?(path), do: IO.inspect(Day03.solve(File.read!(path)), label: "real")
