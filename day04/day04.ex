defmodule DayFour do
  @input_file "input.txt"

  @coords [{-1, -1}, {0, -1}, {1, -1}, {1, 0}, {1, 1}, {0, 1}, {-1, 1}, {-1, 0}]

  @neighboring_rolls_threshold 4

  @at_symbol_char 64
  @period_symbol_char 46

  def solve(input_file \\ @input_file) do
    grid_rows = File.read!(input_file) |> String.split("\n") |> Enum.map(&String.to_charlist/1)

    grid_map =
      grid_rows
      |> Enum.with_index()
      |> Enum.reduce(%{}, fn {row, row_idx}, acc ->
        row
        |> Enum.with_index()
        |> Enum.reduce(acc, fn {val, col_idx}, row_acc ->
          Map.put(row_acc, "#{row_idx}-#{col_idx}", val)
        end)
      end)

    grid_rows
    |> Enum.with_index()
    |> Enum.reduce(0, fn {row, row_idx}, count ->
      row
      |> Enum.with_index()
      |> Enum.reduce(count, fn {val, col_idx}, inner_count ->
        if less_than_four_paper_rolls_as_neighbors?(val, grid_map, row_idx, col_idx) do
          inner_count + 1
        else
          inner_count
        end
      end)
    end)
  end

  # "." values not eligible for placement
  defp less_than_four_paper_rolls_as_neighbors?(
         @period_symbol_char,
         _grid_map,
         _row_idx,
         _col_idx
       ),
       do: false

  defp less_than_four_paper_rolls_as_neighbors?(_current_val, grid_map, row_idx, col_idx) do
    Enum.reduce(@coords, 0, fn {x, y}, count ->
      val = Map.get(grid_map, "#{row_idx + x}-#{col_idx + y}")
      count_val = if val == @at_symbol_char, do: 1, else: 0
      count + count_val
    end)
    |> Kernel.<(@neighboring_rolls_threshold)
  end
end

DayFour.solve() |> IO.inspect()
