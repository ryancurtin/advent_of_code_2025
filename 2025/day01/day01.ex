defmodule Rotation do
  defstruct starting_number: 0,
            ending_number: 0,
            direction: nil,
            magnitude: 0,
            passes: 0,
            stopped_on_zero?: false
end

defmodule PasswordTracker do
  defstruct current_number: 50,
            stopped_on_zero_password: 0,
            passed_zero_password: 0
end

defimpl Inspect, for: PasswordTracker do
  import Inspect.Algebra

  def inspect(%PasswordTracker{stopped_on_zero_password: sz, passed_zero_password: pz}, _opts) do
    concat([
      "Stopped on zero #{sz} times, stopped on or passed zero #{pz} times"
    ])
  end
end

defmodule DayOne do
  def solve(starting_number \\ 50) do
    tracker = %PasswordTracker{current_number: starting_number}

    File.stream!("input.txt")
    |> Enum.reduce(tracker, fn code,
                               %PasswordTracker{
                                 current_number: current,
                                 stopped_on_zero_password: sz_password,
                                 passed_zero_password: p_password
                               } = acc ->
      %Rotation{passes: passes, stopped_on_zero?: sz?, ending_number: ending_number} =
        move_dial(code, current)

      sz_password = if sz?, do: sz_password + 1, else: sz_password

      %{
        acc
        | current_number: ending_number,
          passed_zero_password: p_password + passes,
          stopped_on_zero_password: sz_password
      }
    end)
  end

  def move_dial(code, current) do
    {direction, magnitude} = String.trim(code) |> parse_code_direction()

    %Rotation{
      direction: direction,
      magnitude: magnitude,
      starting_number: current
    }
    |> rotate()
  end

  defp parse_code_direction("L" <> num), do: {:left, String.to_integer(num)}
  defp parse_code_direction("R" <> num), do: {:right, String.to_integer(num)}

  defp rotate(%Rotation{direction: dir, magnitude: mag, starting_number: start} = rot) do
    case dir do
      :left ->
        ending_number = Integer.mod(start - mag, 100)
        stopped_on_zero? = ending_number == 0
        passed? = start - Integer.mod(mag, 100) < 0
        passes = div(mag, 100)
        passes = if start != 0 and passed?, do: passes + 1, else: passes
        passes = if stopped_on_zero?, do: passes + 1, else: passes

        %{
          rot
          | ending_number: ending_number,
            passes: passes,
            stopped_on_zero?: stopped_on_zero?
        }

      :right ->
        passes = div(start + mag, 100)
        ending_number = Integer.mod(start + mag, 100)
        stopped_on_zero? = ending_number == 0

        %{
          rot
          | ending_number: ending_number,
            passes: passes,
            stopped_on_zero?: stopped_on_zero?
        }
    end
  end
end

DayOne.solve() |> IO.inspect()
