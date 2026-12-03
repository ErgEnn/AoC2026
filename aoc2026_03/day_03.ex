defmodule Day03 do
  # named functions live in a module; unlike fn, they can call themselves

  defp walk_col(rowIdx, cols, colIdx \\ 0, starts \\ MapSet.new(), theoretical_squares \\ [])

  defp walk_col(_rowIdx, [], _colIdx, starts, theoretical_squares) do
    {theoretical_squares, starts}
  end

  defp walk_col(rowIdx, ["." | rest], colIdx, starts, theoretical_squares) do
    walk_col(rowIdx, rest, colIdx+1, starts, theoretical_squares)
  end

  defp walk_col(rowIdx, ["#" | rest], colIdx, starts, theoretical_squares) do
    new_squares =
      starts
      |>Enum.map(fn start ->
        size = colIdx - start
        bottomRowIdx=rowIdx+size
        {bottomRowIdx,start, colIdx}
      end)
    walk_col(rowIdx, rest, colIdx+1, MapSet.put(starts, colIdx), new_squares ++ theoretical_squares)
  end

  defp walk_row(_rowIdx, _rows, _squares \\ 0, _backlog \\ [])

  defp walk_row(_rowIdx, [], squares, _backlog) do
    squares
  end

  defp walk_row(rowIdx, [row|rest], squares, backlog) do
    cols = row
    |>String.graphemes()

    {theor_squares, trees} = walk_col(rowIdx, cols)
    {new_backlog, new_squares} = filter_backlog(rowIdx, trees, backlog)

    walk_row(rowIdx+1, rest, squares+new_squares, theor_squares ++ new_backlog)
  end

  defp filter_backlog(_, _, _, _ \\ {[],0})

  defp filter_backlog(_rowIdx, _trees, [], tuple) do
   tuple
  end

  defp filter_backlog(rowIdx, trees, [entry | backlog], {filtered_backlog, squares}) do
    case entry do
        {^rowIdx, a, b} ->
          if a in trees and b in trees do
            filter_backlog(rowIdx, trees, backlog, {filtered_backlog, squares + 1})
          else filter_backlog(rowIdx, trees, backlog, {filtered_backlog, squares})
        end
        _ -> filter_backlog(rowIdx, trees, backlog, {[entry | filtered_backlog], squares})
    end
  end

  defp recurse(rows) do
    walk_row(0, rows)
  end

  def solve(input) do
    rows = input
    |> String.split("\n", trim: true)

    recurse(rows)
  end
end
