defmodule DayOne do
  def solve(starting_number \\ 0) do
    File.stream!("input.txt")
    |> Enum.reduce(%{current: starting_number, password: 0}, fn code,
                                                                %{
                                                                  current: current,
                                                                  password: password
                                                                } = acc ->
      case code |> String.trim() |> rotate(current) do
        0 -> %{acc | current: 0, password: password + 1}
        result -> %{acc | current: result}
      end
    end)
    |> Map.get(:password)
    |> IO.puts()
  end

  defp rotate("L" <> num, current) do
    int = String.to_integer(num)
    result = current - int

    cond do
      result < 0 ->
        99 - abs(result)

      true ->
        result
    end
  end

  defp rotate("R" <> num, current) do
    int = String.to_integer(num)
    result = current + int

    cond do
      result > 99 ->
        result - 99

      true ->
        result
    end
  end
end

DayOne.solve(50)
