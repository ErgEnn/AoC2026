# the solution is in day_08_pt2.ex (compiled by mix, so the editor shows errors); this file runs it
Code.require_file("day_08.ex", __DIR__)
Code.require_file("day_08_pt2.ex", __DIR__)

# {input, expected} pairs from the puzzle examples
tests = [
  # same example as part 1 (seed,start,length); solve adds 100000000000000 to start.
  # expected value is NOT from the puzzle text: computed by tracing positions back to the seed
  {"""
   abcde,60,8
   """, "edebcaac"}
]

for {{input, expected}, i} <- Enum.with_index(tests, 1) do
  got = Day08Pt2.solve(input)
  IO.puts("test #{i}: #{if got == expected, do: "ok", else: "FAIL"} got #{inspect(got)}, expected #{inspect(expected)}")
  if got != expected, do: System.halt(1)
end

path = Path.join(__DIR__, "input.txt")
if File.exists?(path), do: IO.inspect(Day08Pt2.solve(File.read!(path)), label: "real")
