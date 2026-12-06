# the solution is in day_06_pt2.ex (compiled by mix, so the editor shows errors); this file runs it
Code.require_file("day_06.ex", __DIR__)
Code.require_file("day_06_pt2.ex", __DIR__)

# the puzzle example: unfolds into 4-9-2 / 1-6-5 / 3-8-7
example = """
7-8
6-9,8
1-4,6
5-7,6,2
9-2,4
3-1
8-3
"""

# {input, anchors (light ID string => {x, y}), target light ID, expected "x,y" of the target}
tests = [
  # from the puzzle text
  {example, %{"1" => {11, 20}, "2" => {10, 22}, "3" => {12, 20}}, "7", "12,22"},
  # worked out by hand, not from the puzzle
  # same orientation, other lights (4 is the corner opposite 7, 6 is the middle)
  {example, %{"1" => {11, 20}, "2" => {10, 22}, "3" => {12, 20}}, "4", "10,20"},
  {example, %{"1" => {11, 20}, "2" => {10, 22}, "3" => {12, 20}}, "6", "11,21"},
  # grid exactly as drawn, top-left at 0,0, y grows downward
  {example, %{"1" => {0, 1}, "2" => {2, 0}, "3" => {0, 2}}, "7", "2,2"},
  # drawn grid mirrored left-right and moved by 100,50
  {example, %{"1" => {102, 51}, "2" => {100, 50}, "3" => {102, 52}}, "7", "100,52"},
  {example, %{"1" => {102, 51}, "2" => {100, 50}, "3" => {102, 52}}, "9", "101,50"}
]

for {{input, anchors, target, expected}, i} <- Enum.with_index(tests, 1) do
  got = Day06Pt2.solve(input, anchors, target)
  IO.puts("test #{i}: #{if got == expected, do: "ok", else: "FAIL"} got #{inspect(got)}, expected #{inspect(expected)}")
  if got != expected, do: System.halt(1)
end

path = Path.join(__DIR__, "input.txt")
real_anchors = %{"1" => {47, 30}, "2" => {29, 59}, "3" => {56, 35}}
if File.exists?(path), do: IO.inspect(Day06Pt2.solve(File.read!(path), real_anchors, "2026"), label: "real")
