defmodule AdventOfCode.Days.Day1Test do
  use ExUnit.Case
  alias AdventOfCode.Days.Day1

  @example_input """
  L68
  L30
  R48
  L5
  R60
  L55
  L1
  L99
  R14
  L82
  """

  @expected_part_1 3
  @expected_part_2 nil

  describe "part_1/1" do
    test "works with example input" do
      assert Day1.part_1(@example_input) == @expected_part_1
    end

    test "parse instruction" do
      import Day1, only: [parse_instruction: 1]

      assert %{direction: "L", amount: 68} == parse_instruction("L68")
      assert %{direction: "R", amount: 48} == parse_instruction("R48")
    end

    test "turn dial" do
      import Day1, only: [turn_dial: 2]

      assert 82 == turn_dial(50, -68)
      assert 52 == turn_dial(82, -30)
      assert 0 == turn_dial(52, 48)

      # Large turns over the max
      assert 53 = turn_dial(52, 201)
      assert 51 = turn_dial(52, -201)
    end
  end

  describe "part_2/1" do
    test "works with example input" do
      assert Day1.part_2(@example_input) == @expected_part_2
    end
  end
end
