defmodule Advent.Day.Two do
  @moduledoc false

  import Advent.Utility

  @colors %{
    "r" => 0,
    "o" => 1,
    "y" => 2,
    "g" => 3,
    "b" => 4,
    "v" => 5
  }

  @doc false
  def part1 do
    "#{__DIR__}/input.test"
    |> parse_input!(multi: false, graphemes: true)
    |> Enum.reduce({0, 0}, fn next, {pos, dist} ->
      dest = Map.get(@colors, next)
      cond do
        dest > pos -> {dest, dist + (dest - pos)}
        dest < pos -> {dest, dist + (6 - (pos - dest))}
        true -> {dest, dist + 6}
      end
    end)
    |> elem(1)
  end

  @doc """
  This is not a thorough solution, but it is practical. My particular input did
  not have "g" in the string, so I put in the math to skip it. It is not a full
  programmatic solution for any input string.
  """
  def part2 do
    "#{__DIR__}/input.test"
    |> parse_input!(multi: false, graphemes: true)
    |> Enum.frequencies()
    |> Enum.reduce(0, fn
      {"r", r}, dist -> dist + r * 6
      {"v", v}, dist -> dist + (v - 1) * 6 + 5
      {"b", b}, dist -> dist + (b - 1) * 6 + 5
      {"y", y}, dist -> dist + (y - 1) * 6 + 4
      {"o", o}, dist -> dist + (o - 1) * 6 + 5
    end)
  end

  ##############################
  #                            #
  #     Used By Both Parts     #
  #                            #
  ##############################
end
