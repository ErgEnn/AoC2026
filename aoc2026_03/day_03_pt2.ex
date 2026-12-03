defmodule Day03Pt2 do
  def solve(input) do
    coords = MapSet.new(input
    |> String.split("\n", trim: true)
    |> Enum.with_index()
    |> Enum.flat_map(fn {row, row_idx} ->
      row
      |>String.graphemes()
      |>Enum.with_index()
      |>Enum.filter( fn
        {"#", _} -> true
        _ -> false
        end)
      |>Enum.map(fn {"#", col_idx} -> {col_idx, row_idx}end)
    end))

    coords
    |> Enum.map(fn {x_origin, y_origin} ->
      coords
      |>Enum.filter(fn
        {x,y} when x>x_origin and y>=y_origin -> true
        _ -> false
        end)
      #|>dbg()
      |>Enum.filter(fn {x,y} ->
        {dx, dy} = {x-x_origin, y-y_origin}
        vert_1 = {x_origin-dy, y_origin+dx}
        vert_2 = {x-dy, y+dx}
        #IO.puts("Origin #{inspect({x_origin, y_origin})},Vector #{inspect({dx,dy})}, Vert1 #{inspect(vert_1)}, Vert2 #{inspect(vert_2)}")
        vert_1 in coords and vert_2 in coords
      end)
      |>Enum.count()
    end)
    |> Enum.sum()
  end
end
