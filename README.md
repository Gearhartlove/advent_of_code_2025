# AdventOfCode

My solutions for [Advent of Code](https://adventofcode.com/) written in Elixir.

## Getting Started

### Generate a New Day

Use the Mix task to quickly scaffold files for a new day:

```bash
mix gen.day <day_number>
```

**Example:**
```bash
mix gen.day 1
```

This will create:
- `lib/advent_of_code/days/day_1.ex` - Module with `part_1/1` and `part_2/1` functions
- `test/advent_of_code/days/day_1_test.exs` - Test file with stubbed test cases

### Workflow

1. Generate the day's files: `mix gen.day N`
2. Add the example input to the `@example_input` attribute in the test file
3. Add the expected answers to `@expected_part_1` and `@expected_part_2`
4. Implement your solution in the day module
5. Run tests: `mix test test/advent_of_code/days/day_N_test.exs`

## Running Tests

Run all tests:
```bash
mix test
```

Run tests for a specific day:
```bash
mix test test/advent_of_code/days/day_1_test.exs
```

# advent_of_code_2025
