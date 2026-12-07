defmodule Day07Pt2 do
  def solve(input) do
    Day07.build_instructions(input)
    |> then(fn inst -> Map.get(inst, "MSMWW")|>then(fn loc -> loc.(inst) end) end)
    |> then(fn {x,y} -> "#{x},#{y}" end)
  end
end
