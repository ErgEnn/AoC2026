defmodule Day11Pt2 do
  import Util

  defp operation(%{"minuend" => minuend, "addend" => ""}) do
    minuend = String.to_integer(minuend)
    fn {l,h} ->
      new_l = minuend - l
      new_h = minuend - h
      {min(new_l,new_h),max(new_l,new_h)}
    end
  end

  defp operation(%{"addend" => addend}) do
    addend = String.to_integer(addend)
    fn {l,h} ->
      new_l = l-addend
      new_h = h-addend
      {min(new_l,new_h), max(new_l,new_h)}
    end
  end

  defp condition(%{"cond_sign" => ""}, operation), do: fn target -> [operation.(target)] end

  defp condition(%{"cond_sign" => "<", "cond_operand" => operand}, operation) do
    operand = String.to_integer(operand)
    fn {l,h} ->
      {acc_from_l, acc_from_h} = operation.({l,h})
      acc_l = min(acc_from_l,acc_from_h)
      acc_h = min(max(acc_from_l,acc_from_h),operand-1)

      [cond do
        acc_h <= acc_l -> {acc_l,acc_h}
        true -> {}
      end,{max(l,operand),h}]
    end
  end

  defp condition(%{"cond_sign" => ">", "cond_operand" => operand}, operation) do
    operand = String.to_integer(operand)
    fn {l,h} ->
      {acc_from_l, acc_from_h} = operation.({l,h})
      acc_l = min(acc_from_l,acc_from_h)
      acc_h = max(acc_from_l,acc_from_h)

      [cond do
        acc_h <= acc_l -> {acc_l,acc_h}
        true -> {}
      end,{l,min(h,operand)}]
    end
  end

  defp merge_ranges([r1]) do
    [r1]
  end

  defp merge_ranges([{r1l,r1h},{r2l,r2h}]) do
    cond do
      r2l<=r1h or r2l-1==r1h -> [{r1l,max(r1h,r2h)}]
      r2l>r1h -> [{r1l,r1h}, {r2l,r2h}]
      true -> []
    end
  end

  defp merge_ranges([r1,r2|rest]) do
    [m1|m2] = merge_ranges([r1,r2])
    prev = case length(m2) do
        0 -> [m1]
        _ -> m2
      end
    ([m1] ++ merge_ranges(prev++rest))
    |>Enum.uniq()
  end

  def consolidate_ranges(ranges) do
    ranges
    |>Enum.filter(fn
      {_,_} -> true
      _ -> false
    end)
    |>Enum.sort_by(fn {low,_} -> low end)
    |>then(fn ranges -> merge_ranges(ranges) end)
  end

  def range_to_count({l,h}) do
    h-l
  end

  defp find_possibilities([], targets) do
    IO.inspect(targets)
    targets
  end

  defp find_possibilities([inst | insts], targets) do
    capture = Regex.named_captures(~r/acc = (?<equation>(?<act_sum>acc \+ (?<addend>-?\d+))|(?<act_sub>(?<minuend>-?\d+) - acc))(?<conditional> if acc (?<cond_sign>[<>]) (?<cond_operand>-?\d+))?/, inst)
    condition = condition(capture, operation(capture))
    IO.inspect(targets)
    targets = targets
    |>Enum.flat_map(fn target -> condition.(target) end)
    |>then(fn targets -> consolidate_ranges(targets) end)
    find_possibilities(insts, targets)
  end

  def solve(input) do
    input
    |> lines()
    |> Enum.reverse()
    |> then(fn insts -> find_possibilities(insts, [{2026,2026}]) end)
    |> Enum.map(fn range -> range_to_count(range) end)
    |> Enum.sum()
  end
end
