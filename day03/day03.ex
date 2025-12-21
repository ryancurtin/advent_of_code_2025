defmodule DayThree do
  @input_file "input.txt"

  def part_one(input_file \\ @input_file) do
    parse_lines(input_file)
    |> Enum.reduce(0, fn digits, acc ->
      # Removing last digit
      [_ | max_pool] = Enum.reverse(digits)

      # Reversing max_pool to get it into proper order
      max_pool = Enum.reverse(max_pool)

      {max_digit, max_idx} =
        max_pool
        |> Enum.with_index()
        |> Enum.reduce({0, 0}, fn {digit, idx}, {max, _} = digit_acc ->
          if digit > max do
            {digit, idx}
          else
            digit_acc
          end
        end)

      {second_digit, _} =
        digits
        |> Enum.with_index()
        |> Enum.reduce({0, 0}, fn {digit, idx}, {max, _other_max_idx} = digit_acc ->
          if digit > max and idx > max_idx do
            {digit, idx}
          else
            digit_acc
          end
        end)

      (max_digit * 10 + second_digit)
      |> Kernel.+(acc)
    end)
  end

  defp parse_lines(input_file) do
    input_file
    |> File.stream!()
    |> Enum.map(fn str ->
      str |> String.trim() |> String.to_integer() |> Integer.digits()
    end)
  end
end

DayThree.solve() |> IO.inspect()
