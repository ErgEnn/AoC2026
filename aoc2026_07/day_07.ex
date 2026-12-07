defmodule Day07 do

  def resolve(inst, sub, resolveds, path) do
    case Map.get(resolveds, sub) do
      nil ->
      case sub in path do
        true -> nil
        false ->
          Map.get(inst, sub)
          |> then(fn locs ->
            locs
            |>Enum.filter(fn {_,_,deps} ->
              case length(path) do
                _ -> true
                _ -> [prev|_] = path
                      prev not in deps
              end
              end)
            |>tap(fn filtered_locs ->
              padding = String.duplicate("  ",length(path))
              IO.puts("#{padding}#{sub} paths #{length(filtered_locs)}")
            end)
            |>Enum.find_value(fn {loc,helper,_} ->
              padding = String.duplicate("  ",length(path))
              IO.puts("#{padding}#{helper}")
              loc.(inst, resolveds, [sub | path])
              |>tap(fn coords -> IO.puts("#{padding}#{helper} //#{inspect(coords)}") end)
              |>safe_then(fn coords -> coords end)
            end)
          end)
      end
      val -> val
    end
  end

  defp safe_then(nil, _) do
    nil
  end

  defp safe_then(x, action) do
    action.(x)
  end

  defp include(nil, _) do
    nil
  end

  defp include(x, action) do
    case action.(x) do
      nil -> nil
      val -> {x, val}
    end
  end

  defp to_instruction(%{"abs" => abs, "sub" => sub, "ax" => ax, "ay" => ay}) when abs != "" do
    [{sub,fn _,_,_ -> {String.to_integer(ax),String.to_integer(ay)} end,"#{sub}={#{ax},#{ay}}",MapSet.new()}]
  end

  defp to_instruction(%{"rel" => rel, "sub" => sub, "dx" => dx, "dy" => dy, "relref" => ref}) when rel != "" do
    [
    {sub,
    fn inst,resolveds,path ->
      resolve(inst,ref,resolveds,path)
      |>safe_then(fn {ref_x, ref_y} -> {ref_x+String.to_integer(dx), ref_y+String.to_integer(dy)} end)
    end,"#{sub}=fn(#{ref})",MapSet.new([ref])},
    {ref,
    fn inst,resolveds,path ->
      resolve(inst,sub,resolveds,path)
      |>safe_then(fn {ref_x, ref_y} -> {ref_x-String.to_integer(dx), ref_y-String.to_integer(dy)} end)
    end,"#{ref}=fn(#{sub})",MapSet.new([sub])}
    ]
  end

  defp to_instruction(%{"btwn" => btwn, "sub" => sub, "btwnref1" => ref1, "btwnref2" => ref2}) when btwn != "" do
    [{sub,fn inst,resolveds,path ->
      resolve(inst,ref1,resolveds,path)
      |>include(fn _ -> resolve(inst,ref2,resolveds,path) end)
      |>safe_then(fn {{r1x, r1y},{r2x, r2y}} -> {div(r1x + r2x, 2), div(r1y + r2y, 2)} end)
    end,"#{sub}=fn(#{ref1},#{ref2})",MapSet.new([ref1,ref2])},
    {ref1,fn inst,resolveds,path ->
      resolve(inst,sub,resolveds,path)
      |>include(fn _ -> resolve(inst,ref2,resolveds,path) end)
      |>safe_then(fn {{sx, sy},{rx, ry}} -> {sx*2-rx, sy*2-ry} end)
    end,"#{ref1}=fn(#{sub},#{ref2})",MapSet.new([sub,ref2])},
    {ref2,fn inst,resolveds,path ->
      resolve(inst,sub,resolveds,path)
      |>include(fn _ -> resolve(inst,ref1,resolveds,path) end)
      |>safe_then(fn {{sx, sy},{rx, ry}} -> {sx*2-rx, sy*2-ry} end)
    end,"#{ref2}=fn(#{sub},#{ref1})",MapSet.new([sub,ref1])},
  ]
  end

  def build_instructions(input) do
    input
    |> String.split(["\r\n","\n"], trim: true)
    |> Enum.flat_map(fn line ->
      to_instruction(Regex.named_captures(~r/(?<sub>.+) is (?>(?<abs>at (?<ax>\d+),(?<ay>\d+))|(?<rel>(?>[+]?)(?<dx>-?\d+),(?>[+]?)(?<dy>-?\d+) from (?<relref>.+))|(?<btwn>between (?<btwnref1>.+) and (?<btwnref2>.+)))/,line))
    end)
    |> Enum.group_by(&elem(&1,0),fn {_,loc,helper,deps} -> {loc,helper,deps} end)
  end


  def solve(input) do
    build_instructions(input)
    |> then(fn inst -> resolve(inst, "SHOVEL", Map.new(), []) end)
    |> then(fn {x,y} -> "#{x},#{y}" end)
  end
end
