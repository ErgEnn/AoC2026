tests = ["obbvb", "roygbv", "vbgyor", "vvvvvv"]

map = %{"r"=> 0,"o"=> 1,"y"=> 2,"g"=> 3,"b"=> 4,"v"=> 5}

solve = fn input ->
  input
  |>String.trim()
  |>String.graphemes()
  |>Enum.reduce({"r",0}, fn instr,{lastInstr, total} ->
    newTotal = if map[lastInstr]>=map[instr] do
      total + 6
    else
      total
    end
    {instr, newTotal + map[instr] - map[lastInstr]}
  end)
  |>then(&elem(&1,1))
end

for t <- tests, do: IO.inspect(solve.(t), label: t)
path = Path.join(__DIR__, "input.txt")
if File.exists?(path), do: IO.inspect(solve.(File.read!(path)), label: "real")
