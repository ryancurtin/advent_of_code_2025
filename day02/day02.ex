defmodule DayTwo do
  @input_file "input.txt"

  def parse_ranges(input_file) do
    File.read!(input_file)
    |> String.trim()
    |> String.split([",", "-"])
    |> Enum.map(&String.to_integer/1)
    |> Enum.chunk_every(2)
    |> Enum.map(fn [first, last] ->
      first..last
    end)
  end

  def solve(input_file \\ @input_file) do
    parse_ranges(input_file)
    |> part1()
  end

  def part1(ranges) do
    Enum.flat_map(ranges, fn range ->
      for num <- range,
          found_length = length(Integer.digits(num)),
          mid = div(found_length, 2),
          Integer.mod(found_length, 2) == 0,
          {a, b} = String.split_at(to_string(num), mid),
          a == b do
        num
      end
    end)
    |> Enum.reduce(0, fn num, acc ->
      num + acc
    end)
  end
end

DayTwo.solve() |> IO.inspect()
