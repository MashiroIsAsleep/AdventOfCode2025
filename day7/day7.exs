defmodule D7 do
  def main do
    g =
      "input.txt"
      |> File.read!()
      |> String.split("\n", trim: true)
      |> Enum.map(&String.to_charlist/1)
      |> Enum.map(&List.to_tuple/1)

    h = length(g)
    w = g |> hd() |> tuple_size()

    {rs, cs} =
      g
      |> Enum.with_index()
      |> Enum.reduce_while(nil, fn {row, i}, _ ->
        j =
          1..w
          |> Enum.find(fn j -> :erlang.element(j, row) == ?S end)

        if j, do: {:halt, {i, j}}, else: {:cont, nil}
      end)

    {_, ans} =
      g
      |> Enum.drop(rs + 1)
      |> Enum.reduce({MapSet.new([cs]), 0}, fn row, {bs, cnt} ->
        Enum.reduce(bs, {MapSet.new(), cnt}, fn j, {nbs, c} ->
          ch = :erlang.element(j, row)

          if ch == ?^ do
            nbs =
              nbs
              |> add_if(j - 1, w)
              |> add_if(j + 1, w)

            {nbs, c + 1}
          else
            {MapSet.put(nbs, j), c}
          end
        end)
      end)

    IO.puts(ans)
  end

  defp add_if(set, j, w) when j >= 1 and j <= w, do: MapSet.put(set, j)
  defp add_if(set, _, _), do: set
end

D7.main()
