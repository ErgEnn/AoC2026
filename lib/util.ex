defmodule Util do
  @moduledoc """
  Small helpers shared by every day.

  In a day module:   import Util          (then call lines(input) without the Util. prefix)
  In a .exs runner:  Code.require_file("../lib/util.ex", __DIR__)   before the day's own files
  """

  @doc """
  Splits text into its lines. Handles both Windows ("\\r\\n") and Unix ("\\n") line endings
  and drops empty lines.

      Util.lines("a\\r\\nb\\n\\nc\\n")  #=> ["a", "b", "c"]
  """
  def lines(text) do
    String.split(text, ["\r\n", "\n"], trim: true)
  end

  def to_per_char_map(lines) do
    lines
    |>Enum.with_index(fn element, index -> {index, element} end)
    |>Enum.flat_map(fn {line_no,line} ->
      line
      |>String.graphemes()
      |>Enum.with_index(fn element, index -> {index, element} end)
      |>Enum.map(fn {char_idx, char} -> {{char_idx,line_no}, char} end)
    end)
    |>Map.new()
  end

  @doc """
  Prints a %{{x, y} => char} map (as built by to_per_char_map) as a grid, one row per line,
  and returns the map unchanged, so it can sit in the middle of a pipeline like IO.inspect.
  Positions missing from the map print as a space.

      map |> print_map()            # just the grid
      map |> print_map("after")     # with a heading line
  """
  def print_map(map, label \\ nil)

  def print_map(map, label) when map_size(map) == 0 do
    IO.puts("#{label || "map"}: (empty)")
    map
  end

  def print_map(map, label) do
    {xs, ys} = map |> Map.keys() |> Enum.unzip()
    if label, do: IO.puts("#{label}:")

    for y <- Enum.min(ys)..Enum.max(ys) do
      Enum.min(xs)..Enum.max(xs)
      |> Enum.map_join(fn x -> map |> Map.get({x, y}, " ") |> to_string() end)
      |> IO.puts()
    end

    IO.puts("")
    map
  end

  def safe_then(nil, _), do: nil

  def safe_then(a, func) do
    func.(a)
  end

  def otherwise(nil, func), do: func.(nil)
  def otherwise(a, _), do: a

end
