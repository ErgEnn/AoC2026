# the solution is in day_08.ex (compiled by mix, so the editor shows errors); this file runs it
Code.require_file("day_08.ex", __DIR__)

# {input, expected} pairs from the puzzle examples
tests = [
  # from the puzzle text (seed,start,length): seed extended over 11 steps, password = 8 letters from the 60th
  {"""
   abcde,60,8
   """, "dceacbed"}
]

for {{input, expected}, i} <- Enum.with_index(tests, 1) do
  got = Day08.solve(input)
  IO.puts("test #{i}: #{if got == expected, do: "ok", else: "FAIL"} got #{inspect(got)}, expected #{inspect(expected)}")
  if got != expected, do: System.halt(1)
end

path = Path.join(__DIR__, "input.txt")
if File.exists?(path), do: IO.inspect(Day08.solve(File.read!(path)), label: "real")
