defmodule Advent.Day.One do
  @moduledoc false

  import Advent.Utility

  @doc false
  def part1 do
    find_three([{0,0}, {0,0}, {0,0}], &Kernel.>/2, "input.test")
  end

  @doc false
  def part2 do
    find_three([{0,1994}, {0,1994}, {0,1994}], &Kernel.</2, "input.test")
  end

  ##############################
  #                            #
  #     Used By Both Parts     #
  #                            #
  ##############################

  defp find_three(starter, func, in_file) do
    "#{__DIR__}/#{in_file}"
    |> parse_input!(integers: true)
    |> Enum.frequencies()
    |> Enum.reduce(starter, fn {_, freq} = pair, [{_, ac} = a, {_, bc} = b, {_, cc}] = acc ->
      cond do
        func.(freq, ac) -> [pair, a, b]
        func.(freq, bc) -> [a, pair, b]
        func.(freq, cc) -> [a, b, pair]
        true -> acc
      end
    end)
    |> then(fn [{a, _}, {b, _}, {c, _}] -> a * b * c end)
  end
end
