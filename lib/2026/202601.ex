defmodule Aoc202601 do
  def run() do
    list = list()
    IO.inspect(part1(list))
    IO.inspect(part2(list))
  end

  def part1(list) do
    list
    |> Enum.sort_by(&elem(&1, 1), :desc)
    |> Enum.take(3)
    |> Enum.reduce(1, fn {k, _v}, acc -> k * acc end)
  end

  def part2(list) do
    list
    |> Enum.sort_by(&elem(&1, 1), :asc)
    |> Enum.take(3)
    |> Enum.reduce(1, fn {k, _v}, acc -> k * acc end)
  end

  defp list() do
    Aoc.input_lines(__MODULE__)
    |> Stream.map(&String.to_integer/1)
    |> Enum.reduce(%{}, fn key, acc -> Map.update(acc, key, 1, &(&1 + 1)) end)
  end
end
