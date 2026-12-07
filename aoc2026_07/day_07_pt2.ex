defmodule Day07Pt2 do
  def solve(input) do
    Day07.build_instructions(input)
    |> then(fn inst -> Day07.resolve(inst, "X", Map.new(), []) end)
    |> then(fn {x,y} -> "#{x},#{y}" end)
  end
end
