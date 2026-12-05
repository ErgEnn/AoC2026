# the solution is in day_05_pt2.ex (compiled by mix, so the editor shows errors); this file runs it
Code.require_file("day_05_pt2.ex", __DIR__)

# {input, expected} pairs from the puzzle examples
tests = [
  # worked out by hand, not from the puzzle
  {"[bksp]", 0},
  # 9, 99, 999, 9999; a fifth press would exceed four digits
  {"[9]", 11106},
  # 0 plus every 1-4 digit number that is 8s followed by 1s (1, 8, 11, 81, 88, ... 8888)
  {"[1] [1->8]", 38682},
  # from the puzzle
  {"[9] [*9] [/2] [1->9] [oct] [bksp]", 35332647}
]

for {{input, expected}, i} <- Enum.with_index(tests, 1) do
  got = Day05Pt2.solve(input)
  IO.puts("test #{i}: #{if got == expected, do: "ok", else: "FAIL"} got #{got}, expected #{expected}")
  if got != expected, do: System.halt(1)
end

path = Path.join(__DIR__, "input.txt")
if File.exists?(path), do: IO.inspect(Day05Pt2.solve(File.read!(path)), label: "real")
