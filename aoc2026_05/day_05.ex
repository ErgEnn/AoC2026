defmodule Day05 do
  defp mutate(current, {:oct}) do
    current
    |>Integer.digits(8)
    |>Integer.undigits()
  end

  defp mutate(current, {:bksp}) do
    current
    |>Integer.digits()
    |>Enum.drop(-1)
    |>Integer.undigits()
  end

  defp mutate(current, {:mul, multiplier}) do
    current * multiplier
  end

  defp mutate(current, {:div, divisor}) do
    Integer.floor_div(current, divisor)
  end

  defp mutate(current, {:rplc, from, to}) do
    current
    |>Integer.digits()
    |>Enum.map(fn
      ^from -> to
      digit -> digit
       end)
    |>Integer.undigits()
  end

  defp mutate(0, {:apnd, val}) do
    val
  end

  defp mutate(current, {:apnd, val}) do
    current
    |>Integer.digits()
    |>then(fn digits -> digits++[val] end)
    |>Integer.undigits()
  end

  defp actionize(raw_action) do
    raw_action = String.slice(raw_action, 1, String.length(raw_action) - 2)
    case raw_action do
      "oct" -> {:oct}
      "bksp" -> {:bksp}
      "*" <> val -> {:mul, String.to_integer(val)}
      "/" <> val -> {:div, String.to_integer(val)}
      raw -> if String.contains?(raw, "->") do
        raw
        |>String.split("->")
        |>then(fn [a,b] -> {:rplc, String.to_integer(a), String.to_integer(b)} end)
      else
        {:apnd, String.to_integer(raw)}
      end
    end
  end

  defp debug_actions(_, []) do
    []
  end

  defp debug_actions(current, [action | rest]) do
    result = mutate(current, action)
    [result | debug_actions(result,rest)]
  end

  def press_in_order(input) do
    input
    |> String.split(" ", trim: true)
    |> Enum.map(&actionize(&1))
    |> then(&debug_actions(0, &1))
  end

  defp permutate(current_val, done_actions, _, limit)
  when length(done_actions) == limit
  do
    [{current_val, done_actions}]
  end

  defp permutate(current_val, done_actions, all_actions, limit) do
    all_actions
    |> Enum.flat_map(fn action ->
      new_val = mutate(current_val, action)
      new_done_actions = [action|done_actions]
      [{new_val, new_done_actions} |permutate(new_val, new_done_actions, all_actions, limit)]
    end)
  end

  def solve(input) do
    input
    |> String.split(" ", trim: true)
    |> Enum.map(&actionize(&1))
    |> then(fn actions -> permutate(0, [], actions, 3) end)
    |> Enum.group_by(fn {val, _} -> val end, fn {_, actions} -> actions end)
    |> Map.keys()
    |> Enum.sum()
    |>dbg()
  end
end
