defmodule AdventOfCode.Days.Day1 do
  @moduledoc """
  Advent of Code - Day 1
  """

  @doc """
  Solves part 1 of the puzzle.
  """
  def part_1(input) do
    input
    |> parse()
    |> solve_part_1()
  end

  @doc """
  Solves part 2 of the puzzle.
  """
  def part_2(input) do
    input
    |> parse()
    |> solve_part_2()
  end

  defp parse(input) do
    input
    |> String.trim()
    |> String.split("\n")
  end

  @max 100
  def turn_dial(dial, amount) do
    # turning the max amount is repetitive and unnecesary
    amount = rem(amount, @max)
    new_dial = dial + amount

    if new_dial < 0 do
      new_dial + @max
    else
      rem(new_dial, @max)
    end
  end

  def parse_instruction(instruction) do
    [direction | amount] = String.to_charlist(instruction)

    direction = List.to_string([direction])

    amount =
      amount
      |> to_string()
      |> String.to_integer()

    %{direction: direction, amount: amount}
  end

  defp solve_part_1(parsed_input) do
    acc =
      Enum.reduce(parsed_input, %{count: 0, dial: 50}, fn instruction, acc ->
        %{
          direction: direction,
          amount: amount
        } = parse_instruction(instruction)

        new_dial =
          case direction do
            "L" ->
              turn_dial(acc.dial, -amount)

            "R" ->
              turn_dial(acc.dial, amount)

            _ ->
              throw("Unexpected direction: [#{direction}]")
          end

        case new_dial do
          0 ->
            %{acc | dial: new_dial, count: acc.count + 1}

          _ ->
            %{acc | dial: new_dial}
        end
      end)

    acc.count
  end

  defp solve_part_2(_parsed_input) do
    # TODO: Implement solution for part 2
    nil
  end
end
