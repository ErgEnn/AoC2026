defmodule Day04 do

  defp find_shortest_hash(anchor_points, l \\ 1) do
    solution = anchor_points
    |>Enum.map(fn {letter, group} ->
      {letter,
      group
      |>Enum.map(fn val -> Integer.mod(val, l) end)
      |>MapSet.new()
      |>MapSet.to_list()}
    end)
    |>Enum.flat_map(&elem(&1,1))

    sol_len = solution
    |>MapSet.new()
    |>MapSet.size()

    case length(anchor_points|>Map.keys()) do
      anchor_len when sol_len<anchor_len or sol_len != length(solution)-> find_shortest_hash(anchor_points, l + 1)
      _ ->
        IO.inspect(solution)
        l
    end
  end

  def solve(input) do
    input
    |> String.split("\n", trim: true)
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
