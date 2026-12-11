defmodule Day02 do
  @positions_map %{
    "r" => 1,
    "o" => 2,
    "y" => 3,
    "g" => 4,
    "b" => 5,
    "v" => 6
  }

  def solve(waypoints_string, starting_color \\ "r") do
    String.codepoints(waypoints_string)
    |> Enum.reduce({starting_color, 0}, fn next_char, {start_char, total_distance} ->
      {next_char, total_distance + distance(start_char, next_char)}
    end)
    |> elem(1)
  end

  defp distance(start_char, next_char) when start_char == next_char, do: 6

  defp distance(start_char, next_char) do
    starting_position = @positions_map |> Map.get(start_char)
    next_position = @positions_map |> Map.get(next_char)

    (next_position - starting_position) |> Integer.mod(6)
  end
end

Path.join(__DIR__, "input.txt")
|> File.read!()
|> Day02.solve()
|> IO.puts()
