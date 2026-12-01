defmodule Part1 do
  def solve() do
    File.read!("input.txt")
    |> String.split("\n")
    |> frequencies()
    |> Enum.reduce(&*/2)
  end

  def frequencies(list) do
    Enum.reduce(list, %{}, fn num, acc ->
      Map.update(acc, num, 0, &(&1 + 1))
    end)
    |> Enum.sort_by(fn {_num, count} -> count end)
    |> Enum.reverse()
    |> Enum.take(3)
    |> Enum.map(fn {num, _count} -> String.to_integer(num) end)
  end
end

Part1.solve() |> IO.inspect()
