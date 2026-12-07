defmodule Day07 do

  defp to_instruction(%{"abs" => abs, "sub" => sub, "ax" => ax, "ay" => ay}) when abs != "" do
    {sub,fn _ -> {String.to_integer(ax),String.to_integer(ay)} end}
  end

  defp to_instruction(%{"rel" => rel, "sub" => sub, "dx" => dx, "dy" => dy, "relref" => ref}) when rel != "" do
    {sub,fn inst ->
      Map.get(inst, ref)
      |> then(fn loc ->
        {ref_x, ref_y} = loc.(inst)
        {ref_x+String.to_integer(dx), ref_y+String.to_integer(dy)}
      end)
    end}
  end

  defp to_instruction(%{"btwn" => btwn, "sub" => sub, "btwnref1" => ref1, "btwnref2" => ref2}) when btwn != "" do
    {sub,fn inst ->
      {r1x, r1y} = Map.get(inst, ref1)|>then(fn loc -> loc.(inst) end)
      {r2x, r2y} = Map.get(inst, ref2)|>then(fn loc -> loc.(inst) end)
      {div(r1x + r2x, 2), div(r1y + r2y, 2)}
    end}
  end

  def build_instructions(input) do
    input
    |> String.split("\n", trim: true)
    |> Enum.map(fn line ->
      to_instruction(Regex.named_captures(~r/(?<sub>.+) is (?>(?<abs>at (?<ax>\d+),(?<ay>\d+))|(?<rel>(?>[+]?)(?<dx>-?\d+),(?>[+]?)(?<dy>-?\d+) from (?<relref>.+))|(?<btwn>between (?<btwnref1>.+) and (?<btwnref2>.+)))/,line))
    end)
    |> Map.new()
  end

  def solve(input) do
    build_instructions(input)
    |> then(fn inst -> Map.get(inst, "SHOVEL")|>then(fn loc -> loc.(inst) end) end)
    |> then(fn {x,y} -> "#{x},#{y}" end)
  end
end
