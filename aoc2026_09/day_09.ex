defmodule Day09 do
  import Util

  # sets can't be pattern matched, so this is a lookup table with sets as keys (order never matters)
  @dirs_to_char %{
    MapSet.new([:right, :up]) => "L",
    MapSet.new([:down, :up]) => "|",
    MapSet.new([:left, :up]) => "J",
    MapSet.new([:down, :right]) => "F",
    MapSet.new([:left, :right]) => "-",
    MapSet.new([:down, :left]) => "7"
  }

  # nil when the directions don't form a shape
  defp possible_dirs_to_char(dirs), do: Map.get(@dirs_to_char, MapSet.new(dirs))

  defp char_to_possible_dirs("|",_), do: MapSet.new([:down, :up])
  defp char_to_possible_dirs("-",_), do: MapSet.new([:left, :right])
  defp char_to_possible_dirs("F",_), do: MapSet.new([:down, :right])
  defp char_to_possible_dirs("J",_), do: MapSet.new([:left, :up])
  defp char_to_possible_dirs("7",_), do: MapSet.new([:down, :left])
  defp char_to_possible_dirs("L",_), do: MapSet.new([:right, :up])
  defp char_to_possible_dirs(".",:weak), do: MapSet.new([:down, :left, :right, :up])
  defp char_to_possible_dirs(_, _), do: MapSet.new()

  defp opposite_dir(:up), do: :down
  defp opposite_dir(:right), do: :left
  defp opposite_dir(:down), do: :up
  defp opposite_dir(:left), do: :right

  @step_vecs %{down: {0,1}, left: {-1,0}, right: {1,0},up: {0,-1}}

  defp add({x1,y1},{x2,y2}), do: {x1+x2, y1+y2}

  defp get_possible_dirs(map, coord) do
    # MapSet.size can't be used in a guard (and length/1 only works on lists), hence if instead of case
    dirs = get_possible_dirs(map, coord, :strong)
    if MapSet.size(dirs) == 2, do: dirs, else: get_possible_dirs(map, coord, :weak)
  end

  defp get_possible_dirs(map, coord, weight) do
    @step_vecs
    |>Map.to_list()
    |>Enum.flat_map(fn {dir, vec} ->
      map
      |>Map.get(coord|>add(vec),"#")
      |>then(fn
        symbol ->
          char_to_possible_dirs(symbol,weight)
          |>Enum.map(fn dir -> opposite_dir(dir) end)
          |>Enum.find_value([],
            fn
              ^dir -> [dir]
              _ -> false
          end)
        end)
    end)
    |>MapSet.new()
  end

  defp char_to_ms("."), do: 0
  defp char_to_ms("#"), do: 0
  defp char_to_ms("|"), do: 2
  defp char_to_ms("-"), do: 3
  defp char_to_ms("F"), do: 5
  defp char_to_ms("7"), do: 7
  defp char_to_ms("L"), do: 11
  defp char_to_ms("J"), do: 13


  def collapse(map) do
    map
    |> Map.to_list()
    |> Enum.find_value(map, fn
      {coord, "."} -> possible_dirs_to_char(get_possible_dirs(map, coord))
                      |>safe_then(fn new_char -> collapse(map|>Map.put(coord,new_char)) end)
      _->false
    end)
  end

  def solve(input) do
    input
    |> lines()
    |> to_per_char_map()
    |> then(fn map -> collapse(map) end)
    |> tap(fn map -> print_map(map, "final") end)
    |> tap(fn map -> IO.inspect(get_possible_dirs(map,{0,5})) end)
    |> Map.to_list()
    |> Enum.map(fn {{x,y},char} -> (x*1000+1+y)*char_to_ms(char) end)
    |> Enum.sum()
  end
end
