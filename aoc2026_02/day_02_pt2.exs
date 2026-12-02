tests = ["rybryb", "vrvbvg", "groovyyoyo", "roygbvroygbvroygbv"]

map = %{"r"=> 0,"o"=> 1,"y"=> 2,"g"=> 3,"b"=> 4,"v"=> 5}

dist = fn input ->
  input
  |>Enum.reduce({"r",0}, fn instr,{lastInstr, total} ->
    {instr,  if map[lastInstr]>=map[instr] do total + 6 else total end + map[instr] - map[lastInstr]}
  end)
  |>then(&elem(&1,1))
end


solve = fn input ->
  instrs = input
  |>String.trim()
  |>String.graphemes()

  1..length(instrs)
  |>Enum.reduce({"r",[], Enum.frequencies(instrs)}, fn _,{currentPos, moves, freqs} ->
    if Map.get(freqs, currentPos, 0) > 0 do
      {currentPos, moves ++ [currentPos], Map.update!(freqs, currentPos, &(&1-1) )}
    else
      freqs
      |>Enum.filter(fn {_key,val} -> val>0 end)
      |>Enum.map(fn {frqKey,_frq} -> {frqKey,map[frqKey]} end)
      |>Enum.max_by(&elem(&1,1))
      |>then(fn {nextPos, _} -> {nextPos, moves ++ [nextPos], Map.update!(freqs, nextPos, &(&1-1) )} end)
    end
  end)
  |>tap(&IO.inspect(elem(&1,1)))
  |>then(fn tpl -> dist.(elem(tpl,1)) end)
end

for t <- tests, do: IO.inspect(solve.(t), label: t)
path = Path.join(__DIR__, "input.txt")
if File.exists?(path), do: IO.inspect(solve.(File.read!(path)), label: "real")
