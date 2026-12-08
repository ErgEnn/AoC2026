defmodule Day08Pt2 do

  defp triangular_no(len) do
    div(len*(len+1),2)
  end

  defp inv_triangular_no(sum) do
    sqrt = trunc(:math.sqrt(sum*2))
    case triangular_no(sqrt) do
      0 -> 1
      val when val > sum -> sqrt
      _ -> sqrt + 1
    end
  end

  defp char_at(abs_pos, seed) do # abs_pos is 0-indexed
    seed_len = String.length(seed)
    case abs_pos do
      abs_pos when abs_pos < seed_len -> String.slice(seed,abs_pos, 1)
      _ ->
        gen_pos = abs_pos - seed_len
        gen_idx = inv_triangular_no(gen_pos)
        gen_max_pos = triangular_no(gen_idx) - 1
        char_at(gen_idx-1+gen_max_pos-gen_pos, seed)
    end
  end

  def solve(input) do
    input
    |>String.split(["\r\n","\n"], trim: true)
    |>List.first()
    |>String.split(",")
    |>then(fn [seed,start,len] -> {seed, String.to_integer(start)+100000000000000, String.to_integer(len)} end)
    |>then(fn {seed,start,len} ->
      (start)..(start+len-1)
      |>Enum.map_join(fn pos -> char_at(pos-1,seed)|>tap(fn char -> IO.puts(char) end) end)
    end)
  end
end
