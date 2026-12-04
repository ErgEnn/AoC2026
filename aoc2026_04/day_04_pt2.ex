defmodule Day04Pt2 do

  defp sol_to_pattern_str(solution, l) do
    solution
        |>Enum.reduce(String.duplicate("#",l)|>String.graphemes(), fn {letter, positions}, str ->
          positions
          |>Enum.reduce(str, fn pos,str -> List.replace_at(str, pos, letter) end)
        end)
        |>Enum.join()
  end

  defp find_shortest_hash(anchor_points, l \\ 1) do
    solution = anchor_points
    |>Enum.map(fn {letter, group} ->
      {letter,
      group
      |>Enum.map(fn val -> Integer.mod(val, l) end)
      |>MapSet.new()
      |>MapSet.to_list()}
    end)
    sol_len = solution
    |>Enum.flat_map(&elem(&1,1))
    |>Enum.count()

    sol_uniq_len = solution
    |>Enum.flat_map(&elem(&1,1))
    |>MapSet.new()
    |>MapSet.size()

    case length(anchor_points|>Map.keys()) do
      anchor_len when sol_len<anchor_len or sol_len != sol_uniq_len -> find_shortest_hash(anchor_points, l + 1)
      _ ->
        IO.inspect(sol_to_pattern_str(solution, l))
        l
    end
  end

  def solve(input) do
    input
    |> String.split("\n", trim: true)
    |> Enum.join()
    |> then(fn s -> [s] end)
    |> Enum.map(fn pattern ->
      symbols =
        pattern
      |>String.graphemes()
      |>Enum.with_index()
      |>Enum.filter(fn
        {"?", _} -> false
        _ -> true
        end)
      |> Enum.group_by(fn {symbol, _} -> symbol end, fn {_, idx} -> idx end)

      find_shortest_hash(symbols)
    end)
    |> Enum.sum()
  end
end
