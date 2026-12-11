# the solution is in day_11_pt2.ex (compiled by mix, so the editor shows errors); this file runs it
Code.require_file("../lib/util.ex", __DIR__)
Code.require_file("day_11.ex", __DIR__)
Code.require_file("day_11_pt2.ex", __DIR__)

# {input, expected} pairs from the puzzle examples
tests = [
  # 40 starting values end at 2026: 412, 415, 416, 421, ..., 503, 504, 507
  {"""
   acc = acc + 48 if acc < 460
   acc = 1538 - acc
   acc = 2109 - acc if acc > 1055
   acc = acc + 513
   acc = acc + -8 if acc > 1554
   acc = 3937 - acc
   acc = 4773 - acc if acc > 2385
   acc = acc + 1 if acc > 2380
   acc = 4765 - acc if acc < 2382
   acc = acc + -1 if acc < 2384
   acc = 4769 - acc if acc < 2385
   acc = acc + -359
   """, 40}
]

for {{input, expected}, i} <- Enum.with_index(tests, 1) do
  got = Day11Pt2.solve(input)
  IO.puts("test #{i}: #{if got == expected, do: "ok", else: "FAIL"} got #{inspect(got)}, expected #{inspect(expected)}")
  if got != expected, do: System.halt(1)
end

path = Path.join(__DIR__, "input.txt")
if File.exists?(path), do: IO.inspect(Day11Pt2.solve(File.read!(path)), label: "real")
