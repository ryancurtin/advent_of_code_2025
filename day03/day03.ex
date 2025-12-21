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

  def part_two(input_file \\ @input_file) do
    parse_lines(input_file)
    |> Enum.reduce(0, fn digits, acc ->
      find_highest_joltage(digits) |> Kernel.+(acc)
    end)
  end

  defp find_highest_joltage(digits) do
    Enum.reduce(0..11, %{found_digits: [], current_position: 0}, fn _idx, acc ->
      # I have 15 digits to start and none chosen, I need to subtract 3 to get to 12
      # I have 14 digits to start and 1 chosen, I need to subtract 3 to get to 11
      current_digits = Enum.drop(digits, acc.current_position)
      num_digits = length(current_digits)
      digits_left_to_choose = 12 - length(acc.found_digits)
      digits_to_scan = num_digits - digits_left_to_choose + 1
      max_pool = current_digits |> Enum.take(digits_to_scan)

      {max_digit, max_idx} = find_next_highest_digit(max_pool)

      %{
        acc
        | found_digits: [max_digit | acc.found_digits],
          current_position: acc.current_position + max_idx + 1
      }
    end)
    |> Map.get(:found_digits)
    |> Enum.reverse()
    |> Enum.join("")
    |> String.to_integer()
  end

  defp find_next_highest_digit(digits) do
    digits
    |> Enum.with_index()
    |> Enum.reduce({0, 0}, fn {digit, idx}, {max, _} = digit_acc ->
      if digit > max do
        {digit, idx}
      else
        digit_acc
      end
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

DayThree.part_two() |> IO.inspect()
