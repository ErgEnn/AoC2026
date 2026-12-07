# the solution is in day_07.ex (compiled by mix, so the editor shows errors); this file runs it
Code.require_file("day_07.ex", __DIR__)

# {input, expected} pairs from the puzzle examples
tests = [
  # from the puzzle text: B 10623,13546 -> D 10501,13717 -> C 10410,13777 -> SHOVEL
  {"""
   A is at 10606,13707
   B is +17,-161 from A
   C is -91,+60 from D
   E is at 10379,13888
   G is +0,-0 from H
   SHOVEL is between F and C
   F is at 9960,13817
   D is between E and B
   """, "10185,13797"}
]

for {{input, expected}, i} <- Enum.with_index(tests, 1) do
  got = Day07.solve(input)
  IO.puts("test #{i}: #{if got == expected, do: "ok", else: "FAIL"} got #{inspect(got)}, expected #{inspect(expected)}")
  if got != expected, do: System.halt(1)
end

path = Path.join(__DIR__, "input.txt")
if File.exists?(path), do: IO.inspect(Day07.solve(File.read!(path)), label: "real")
