defmodule Day11 do
  import Util

  defp operation(%{"addend" => "", "minuend" => minuend}) do
    minuend = String.to_integer(minuend)
    fn acc -> minuend - acc end
  end

  defp operation(%{"addend" => addend}) do
    addend = String.to_integer(addend)
    fn acc -> acc + addend end
  end

  defp condition(%{"cond_sign" => ""}), do: fn _acc -> true end

  defp condition(%{"cond_sign" => "<", "cond_operand" => operand}) do
    operand = String.to_integer(operand)
    fn acc -> acc < operand end
  end

  defp condition(%{"cond_sign" => ">", "cond_operand" => operand}) do
    operand = String.to_integer(operand)
    fn acc -> acc > operand end
  end

  def instruction(capture) do
    operation = operation(capture)
    condition = condition(capture)
    fn acc -> if condition.(acc), do: operation.(acc), else: acc end
  end

  def to_instruction(line) do
    capture = Regex.named_captures(~r/acc = (?<equation>(?<act_sum>acc \+ (?<addend>-?\d+))|(?<act_sub>(?<minuend>-?\d+) - acc))(?<conditional> if acc (?<cond_sign>[<>]) (?<cond_operand>-?\d+))?/, line)
    instruction(capture)
  end

  def solve(input) do
    input
    |> lines()
    |> Enum.map(fn line -> to_instruction(line) end)
    |> Enum.reduce(2026, fn op, acc -> op.(acc) end)
  end
end
