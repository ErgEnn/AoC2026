Code.require_file("day_03_pt2.ex", __DIR__)

tests = [
  {"""
   #...#
   .....
   .....
   .....
   #...#
   """, 1},
  {"""
   .#...
   ....#
   .....
   #....
   ...#.
   """, 1},
  {"""
   ..#..
   .....
   #...#
   .....
   ..#..
   """, 1},
  {"""
   ....#..
   .......
   #......
   .......
   ......#
   .......
   ..#....
   """, 1},
  {"""
   #..#..#
   .......
   .......
   #..#..#
   .......
   .......
   #..#..#
   """, 6},
  {"""
   ..#....
   ....#..
   .#....#
   ...#...
   #....#.
   ..#....
   ....#..
   """, 6},
  {"""
   #.###
   .##.#
   ##.##
   .#.#.
   .##.#
   """, 5},
  {"""
   #######
   #######
   #######
   #######
   #######
   #######
   #######
   """, 196}
]

for {{input, expected}, i} <- Enum.with_index(tests, 1) do
  got = Day03Pt2.solve(input)
  IO.puts("test #{i}: #{if got == expected, do: "ok", else: "FAIL"} got #{got}, expected #{expected}")
  if got != expected, do: System.halt(1)
end

path = Path.join(__DIR__, "input.txt")
if File.exists?(path), do: IO.inspect(Day03Pt2.solve(File.read!(path)), label: "real")
