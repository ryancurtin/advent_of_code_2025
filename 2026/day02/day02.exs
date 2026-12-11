defmodule Day02 do
  @positions_map %{
    "r" => 1,
    "o" => 2,
    "y" => 3,
    "g" => 4,
    "b" => 5,
    "v" => 6
  }

  def part_1(waypoints_string, starting_color) when is_bitstring(waypoints_string) do
    String.codepoints(waypoints_string) |> part_1(starting_color)
  end

  def part_1(waypoints_list, starting_color) do
    waypoints_list
    |> Enum.reduce({starting_color, 0}, fn next_char, {start_char, total_distance} ->
      {next_char, total_distance + distance(start_char, next_char)}
    end)
    |> elem(1)
  end

  def part_2(waypoints_string, starting_color \\ "r") do
    best_characters_map =
      Enum.reduce(Map.keys(@positions_map), %{}, fn char, acc ->
        Map.put(acc, char, max_distance_list(char))
      end)

    waypoints_list = String.codepoints(waypoints_string)
    waypoints_map = Enum.frequencies(waypoints_list)

    waypoints_list
    |> Enum.reduce({starting_color, waypoints_map, []}, fn _next_char,
                                                           {start_char, wm, new_waypoints} ->
      best_chars = Map.get(best_characters_map, start_char) || []
      {next, updated_wm} = find_next_character(best_chars, wm)
      {next, updated_wm, [next | new_waypoints]}
    end)
    |> then(fn {_next, _, updated_waypoints} ->
      Enum.reverse(updated_waypoints) |> Enum.join()
    end)
    |> part_1("r")
  end

  defp find_next_character(best_chars, waypoints_map) do
    Enum.reduce_while(best_chars, {nil, waypoints_map}, fn best_char, acc ->
      case waypoints_map |> Map.get(best_char) do
        num when is_integer(num) and num > 0 ->
          {:halt, {best_char, Map.put(waypoints_map, best_char, num - 1)}}

        _ ->
          {:cont, {nil, acc}}
      end
    end)
  end

  defp distance(start_char, next_char) when start_char == next_char, do: 6

  defp distance(start_char, next_char) do
    starting_position = @positions_map |> Map.get(start_char)
    next_position = @positions_map |> Map.get(next_char)

    (next_position - starting_position) |> Integer.mod(6)
  end

  defp max_distance_list("r"), do: ["r", "v", "b", "g", "y", "o"]
  defp max_distance_list("o"), do: ["o" | max_distance_list("r")] |> Enum.drop(-1)
  defp max_distance_list("y"), do: ["y" | max_distance_list("o")] |> Enum.drop(-1)
  defp max_distance_list("g"), do: ["g" | max_distance_list("y")] |> Enum.drop(-1)
  defp max_distance_list("b"), do: ["b" | max_distance_list("g")] |> Enum.drop(-1)
  defp max_distance_list("v"), do: ["v" | max_distance_list("b")] |> Enum.drop(-1)
end

input_text = Path.join(__DIR__, "input.txt") |> File.read!()

IO.puts("-------- Part 1 ---------")

input_text
|> Day02.part_1("r")
|> IO.puts()

IO.puts("")
IO.puts("-------- Part 2 ---------")

input_text
|> Day02.part_2()
|> IO.puts()
