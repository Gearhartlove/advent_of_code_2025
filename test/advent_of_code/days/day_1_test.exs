defmodule AdventOfCode.Days.Day1Test do
  use ExUnit.Case
  alias AdventOfCode.Days.Day1

  @example_input """
  """

  @expected_part_1 nil
  @expected_part_2 nil

  describe "part_1/1" do
    test "works with example input" do
      assert Day1.part_1(@example_input) == @expected_part_1
    end
  end

  describe "part_2/1" do
    test "works with example input" do
      assert Day1.part_2(@example_input) == @expected_part_2
    end
  end
end
