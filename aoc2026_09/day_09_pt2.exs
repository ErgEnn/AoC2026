# the solution is in day_09_pt2.ex (compiled by mix, so the editor shows errors); this file runs it
Code.require_file("../lib/util.ex", __DIR__)
Code.require_file("day_09.ex", __DIR__)
Code.require_file("day_09_pt2.ex", __DIR__)

# {input, expected} pairs from the puzzle examples
tests = [
  {"""
   """, 0}
]

for {{input, expected}, i} <- Enum.with_index(tests, 1) do
  got = Day09Pt2.solve(input)
  IO.puts("test #{i}: #{if got == expected, do: "ok", else: "FAIL"} got #{inspect(got)}, expected #{inspect(expected)}")
  if got != expected, do: System.halt(1)
end

path = Path.join(__DIR__, "input.txt")
if File.exists?(path), do: IO.inspect(Day09Pt2.solve(File.read!(path)), label: "real")
