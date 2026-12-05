# the solution is in day_05.ex (compiled by mix, so the editor shows errors); this file runs it
Code.require_file("day_05.ex", __DIR__)

# {input, expected} pairs from the puzzle examples
tests = [
  # worked out by hand, not from the puzzle
  {"[9]", 1107},
  {"[9] [oct]", 1393},
  {"[5] [/2]", 670},
  {"[1] [1->8]", 300},
  {"[9] [*9] [/2] [1->9] [oct] [bksp]", 4268}
]

# {buttons pressed in order from 0, expected screen after EACH press (starting 0 not included)}
button_tests = [
  # from the puzzle text
  {"[3] [3]", [3, 33]},
  {"[*11]", [0]},
  {"[1] [2] [3] [*11]", [1, 12, 123, 1353]},
  {"[1] [1] [8] [/7] [/7]", [1, 11, 118, 16, 2]},
  {"[1] [0] [1] [1->8]", [1, 10, 101, 808]},
  {"[0->8]", [8]},
  {"[1] [2] [3] [oct] [oct]", [1, 12, 123, 173, 255]},
  {"[2] [6] [bksp] [bksp] [bksp]", [2, 26, 2, 0, 0]},
  # edge cases worked out by hand, not from the puzzle
  {"[0] [0]", [0, 0]},
  {"[5] [0]", [5, 50]},
  {"[oct] [/2] [bksp]", [0, 0, 0]},
  {"[1] [0] [1->0]", [1, 10, 0]},
  {"[7] [7->7] [3->9]", [7, 7, 7]}
]

for {{input, expected}, i} <- Enum.with_index(button_tests, 1) do
  got = Day05.press_in_order(input)
  show = &inspect(&1, charlists: :as_lists)
  IO.puts("button test #{i} #{input}: #{if got == expected, do: "ok", else: "FAIL"} got #{show.(got)}, expected #{show.(expected)}")
  if got != expected, do: System.halt(1)
end

for {{input, expected}, i} <- Enum.with_index(tests, 1) do
  got = Day05.solve(input)
  IO.puts("test #{i}: #{if got == expected, do: "ok", else: "FAIL"} got #{got}, expected #{expected}")
  if got != expected, do: System.halt(1)
end

path = Path.join(__DIR__, "input.txt")
if File.exists?(path), do: IO.inspect(Day05.solve(File.read!(path)), label: "real")
