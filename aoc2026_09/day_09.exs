# the solution is in day_09.ex (compiled by mix, so the editor shows errors); this file runs it
Code.require_file("../lib/util.ex", __DIR__)
Code.require_file("day_09.ex", __DIR__)

# {input, expected} pairs from the puzzle examples
tests = [
  # tiny mainboard, nothing damaged: just the print-time sum
  {"""
   F-7
   |#|
   L-J
   """, 50104},
  # the walkthrough example; fully deduced it becomes:
  #   F-7#F7
  #   L.....
  #   F..JF.
  #   L..7..
  #   F.....
  #   L-J#LJ
  {"""
   ...#..
   ......
   F...F.
   L..7..
   ......
   ...#..
   """, 290_521},
  # the larger mainboard with a lot of damaged traces
  {"""
   ..........
   .|.F..|...
   ..|....-..
   ...L.F-..J
   L...#...-.
   .....-...|
   ..7#L..|..
   |.........
   ..||..-.-.
   ..........
   """, 1_853_455}
]

for {{input, expected}, i} <- Enum.with_index(tests, 1) do
  got = Day09.solve(input)
  IO.puts("test #{i}: #{if got == expected, do: "ok", else: "FAIL"} got #{inspect(got)}, expected #{inspect(expected)}")
  if got != expected, do: System.halt(1)
end

path = Path.join(__DIR__, "input.txt")
if File.exists?(path), do: IO.inspect(Day09.solve(File.read!(path)), label: "real")
