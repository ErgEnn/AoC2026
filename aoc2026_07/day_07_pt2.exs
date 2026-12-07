# the solution is in day_07_pt2.ex (compiled by mix, so the editor shows errors); this file runs it
Code.require_file("day_07.ex", __DIR__)
Code.require_file("day_07_pt2.ex", __DIR__)

# {input, expected} pairs from the puzzle examples
tests = [
  # part 1 example plus three lines (K, M, "A is ... from M"); X is never the subject of a line.
  # only reachable backwards: A 10606,13707 -> M 10601,13700 -> K 10823,13512 -> X
  {"""
   A is at 10606,13707
   B is +17,-161 from A
   K is +30,-12 from X
   C is -91,+60 from D
   E is at 10379,13888
   G is +0,-0 from H
   M is between K and E
   SHOVEL is between F and C
   F is at 9960,13817
   A is +5,+7 from M
   D is between E and B
   """, "10793,13524"}
]

for {{input, expected}, i} <- Enum.with_index(tests, 1) do
  got = Day07Pt2.solve(input)
  IO.puts("test #{i}: #{if got == expected, do: "ok", else: "FAIL"} got #{inspect(got)}, expected #{inspect(expected)}")
  if got != expected, do: System.halt(1)
end

path = Path.join(__DIR__, "input.txt")
if File.exists?(path), do: IO.inspect(Day07Pt2.solve(File.read!(path)), label: "real")
