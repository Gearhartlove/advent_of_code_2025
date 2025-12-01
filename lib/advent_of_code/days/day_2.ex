defmodule AdventOfCode.Days.Day2 do
  @moduledoc """
  Advent of Code - Day 2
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

  defp solve_part_1(_parsed_input) do
    # TODO: Implement solution for part 1
    nil
  end

  defp solve_part_2(_parsed_input) do
    # TODO: Implement solution for part 2
    nil
  end
end
