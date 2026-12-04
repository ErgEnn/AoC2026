# the solution is in day_04.ex (compiled by mix, so the editor shows errors); this file runs it
Code.require_file("day_04.ex", __DIR__)

# {input, expected} pairs from the puzzle examples
tests = [
  {"rgbrgbrgbr\n", 3},
  {"?rv\n", 2},
  {"o??v???y\n", 5},
  {"??bg?v??\n", 4},
  {"??b?????\n", 1},
  {"???\n", 1},
  {"""
   rgbrgbrgbr
   ?rv
   o??v???y
   ??bg?v??
   ??b?????
   ???
   """, 16}
]

for {{input, expected}, i} <- Enum.with_index(tests, 1) do
  got = Day04.solve(input)
  IO.puts("test #{i}: #{if got == expected, do: "ok", else: "FAIL"} got #{got}, expected #{expected}")
  if got != expected, do: System.halt(1)
end

path = Path.join(__DIR__, "input.txt")
if File.exists?(path), do: IO.inspect(Day04.solve(File.read!(path)), label: "real")
