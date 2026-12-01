defmodule DayFour do
  @input_file "input.txt"

  @coords [{-1, -1}, {0, -1}, {1, -1}, {1, 0}, {1, 1}, {0, 1}, {-1, 1}, {-1, 0}]

  @neighboring_rolls_threshold 4

  def parse_grid(input_file) do
    File.read!(input_file)
    |> String.split("\n")
    |> Enum.map(&String.graphemes/1)
    |> Enum.with_index()
    |> Enum.reduce(%{}, fn {row, row_idx}, acc ->
      row
      |> Enum.with_index()
      |> Enum.reduce(acc, fn {val, col_idx}, row_acc ->
        if val == "@" do
          Map.put(row_acc, {row_idx, col_idx}, val)
        else
          row_acc
        end
      end)
    end)
  end

  def part2(input_file \\ @input_file) do
    parse_grid(input_file) |> count_and_replace(0)
  end

  def part1(input_file \\ @input_file) do
    grid_map = parse_grid(input_file)

    grid_map
    |> Enum.reduce(0, fn {{x, y}, _char}, count ->
      if neighbors(grid_map, x, y) < @neighboring_rolls_threshold do
        count + 1
      else
        count
      end
    end)
  end

  defp count_and_replace(grid_map, count) do
    {updated_grid, updated_count} =
      Enum.reduce(grid_map, {grid_map, 0}, fn {{x, y}, _char}, {new_grid, grid_count} ->
        if neighbors(new_grid, x, y) < @neighboring_rolls_threshold do
          {Map.delete(new_grid, {x, y}), grid_count + 1}
        else
          {new_grid, grid_count}
        end
      end)

    if updated_count == 0 do
      count
    else
      count_and_replace(updated_grid, count + updated_count)
    end
  end

  defp neighbors(grid_map, row_idx, col_idx) do
    Enum.reduce(@coords, 0, fn {x, y}, count ->
      val = Map.get(grid_map, {row_idx + x, col_idx + y})
      count_val = if val == "@", do: 1, else: 0
      count + count_val
    end)
  end
end

DayFour.part2() |> IO.inspect()
