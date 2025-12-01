defmodule Mix.Tasks.Gen.Day do
  @moduledoc """
  Generates Advent of Code day module and test files.

  Usage:
      mix gen.day <day_number>

  Example:
      mix gen.day 1
      mix gen.day 25
  """

  use Mix.Task

  @shortdoc "Generates an Advent of Code day module and test file"

  @impl Mix.Task
  def run(args) do
    case args do
      [day_str] ->
        with {day, ""} <- Integer.parse(day_str),
             true <- day in 1..25 do
          generate_day(day)
        else
          _ -> Mix.shell().error("Please provide a valid day number (1-25)")
        end

      _ ->
        Mix.shell().error("Usage: mix gen.day <day_number>")
    end
  end

  defp generate_day(day) do
    day_module_path = "lib/advent_of_code/days/day_#{day}.ex"
    test_path = "test/advent_of_code/days/day_#{day}_test.exs"

    # Create directories if they don't exist
    File.mkdir_p!(Path.dirname(day_module_path))
    File.mkdir_p!(Path.dirname(test_path))

    # Generate day module
    if File.exists?(day_module_path) do
      Mix.shell().info("File #{day_module_path} already exists, skipping...")
    else
      File.write!(day_module_path, day_template(day))
      Mix.shell().info("Created #{day_module_path}")
    end

    # Generate test file
    if File.exists?(test_path) do
      Mix.shell().info("File #{test_path} already exists, skipping...")
    else
      File.write!(test_path, test_template(day))
      Mix.shell().info("Created #{test_path}")
    end

    Mix.shell().info("\nGenerated files for Day #{day}!")
  end

  defp day_template(day) do
    """
    defmodule AdventOfCode.Days.Day#{day} do
      @moduledoc \"\"\"
      Advent of Code - Day #{day}
      \"\"\"

      @doc \"\"\"
      Solves part 1 of the puzzle.
      \"\"\"
      def part_1(input) do
        input
        |> parse()
        |> solve_part_1()
      end

      @doc \"\"\"
      Solves part 2 of the puzzle.
      \"\"\"
      def part_2(input) do
        input
        |> parse()
        |> solve_part_2()
      end

      defp parse(input) do
        input
        |> String.trim()
        |> String.split("\\n")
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
    """
  end

  defp test_template(day) do
    """
    defmodule AdventOfCode.Days.Day#{day}Test do
      use ExUnit.Case
      alias AdventOfCode.Days.Day#{day}

      @example_input \"\"\"
      \"\"\"

      @expected_part_1 nil
      @expected_part_2 nil

      describe "part_1/1" do
        test "works with example input" do
          assert Day#{day}.part_1(@example_input) == @expected_part_1
        end
      end

      describe "part_2/1" do
        test "works with example input" do
          assert Day#{day}.part_2(@example_input) == @expected_part_2
        end
      end
    end
    """
  end
end
