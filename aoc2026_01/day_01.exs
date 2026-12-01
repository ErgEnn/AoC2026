test = """
57
57
55
57
76
78
57
45
43
78
43
76
43
78
57
45
57
76
43
43
76
"""

solve = fn input ->
  input
  |>String.split("\n",trim: true)
  |>Enum.frequencies()
  |>Enum.sort_by(fn {_,val} -> val end, :desc)
  |>Enum.take(3)
  |>Enum.map(&String.to_integer(elem(&1,0)))
  |>Enum.product()
end

IO.inspect(solve.(test), label: "test")
path = Path.join(__DIR__, "input.txt")
if File.exists?(path), do: IO.inspect(solve.(File.read!(path)), label: "real")
