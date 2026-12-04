# the solution is in day_04_pt2.ex (compiled by mix, so the editor shows errors); this file runs it
Code.require_file("day_04_pt2.ex", __DIR__)

# {input, expected} pairs from the puzzle examples
tests = [
  {"""
   rro??
   ?g
   ?g???
   ??r?????
   ??g?
   ??
   yy?v?o
   ???v
   b?g??
   ?y??v?or
   ????r?o
   ??
   ?????
   ?r??v?r
   """, 16}
]

for {{input, expected}, i} <- Enum.with_index(tests, 1) do
  got = Day04Pt2.solve(input)
  IO.puts("test #{i}: #{if got == expected, do: "ok", else: "FAIL"} got #{got}, expected #{expected}")
  if got != expected, do: System.halt(1)
end

path = Path.join(__DIR__, "input.txt")
if File.exists?(path), do: IO.inspect(Day04Pt2.solve(File.read!(path)), label: "real")
