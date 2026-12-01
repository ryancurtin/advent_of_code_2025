defmodule Day1 do
  def solve_part_1(input_file \\ "input.txt") do
    frequencies(input_file)
    |> Enum.reverse()
    |> Enum.take(3)
    |> Enum.reduce(&*/2)
  end

  def solve_part_2(input_file \\ "input.txt") do
    frequencies(input_file)
    |> Enum.take(3)
    |> Enum.reduce(&*/2)
  end

  def frequencies(input_file) do
    File.read!(input_file)
    |> String.split(["\r\n", "\n"], trim: true)
    |> Enum.reduce(%{}, fn num, acc ->
      Map.update(acc, num, 0, &(&1 + 1))
    end)
    |> Enum.sort_by(fn {_num, count} -> count end)
    |> Enum.map(fn {num, _count} -> String.to_integer(num) end)
  end
end

IO.puts("Part 1: ")
Day1.solve_part_1() |> IO.inspect()

IO.puts("Part 2: ")
Day1.solve_part_2() |> IO.inspect()
