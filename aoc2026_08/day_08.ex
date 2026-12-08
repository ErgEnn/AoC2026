defmodule Day08 do

  defp build(seed,final_len, pos \\ 1) do
    case String.length(seed) do
      len when len >= final_len -> seed
      0 -> :halt
      _ -> build(seed <> (seed
    |>String.slice(pos-1, pos)
    |>String.graphemes()
    |>Enum.reverse()
    |>Enum.join("")), final_len, pos + 1)
    end
  end

  def solve(input) do
    input
    |>String.split(["\r\n","\n"], trim: true)
    |>List.first()
    |>String.split(",")
    |>then(fn [seed,start,len] -> {seed, String.to_integer(start), String.to_integer(len)} end)
    |>then(fn {seed,start,len} -> String.slice(build(seed,start+len),start-1,len) end)
  end
end
