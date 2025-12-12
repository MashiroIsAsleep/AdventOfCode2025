defmodule D7b do
  def main do
    g =
      "input.txt"
      |> File.read!()
      |> String.split("\n", trim: true)
      |> Enum.map(&(&1 |> String.to_charlist() |> List.to_tuple()))

    h = length(g)
    w = hd(g) |> tuple_size()

    {sr, sc} = find_s(g, h, w)

    cur =
      Enum.reduce((sr + 1)..(h - 1), %{sc => 1}, fn r, bs ->
        row = Enum.at(g, r)

        Enum.reduce(bs, %{}, fn {c, v}, acc ->
          ch = elem(row, c)

          if ch == ?^ do
            acc
            |> add_col(c - 1, v, w)
            |> add_col(c + 1, v, w)
          else
            add_col(acc, c, v, w)
          end
        end)
      end)

    ans = Enum.reduce(cur, 0, fn {_c, v}, s -> s + v end)
    IO.puts(ans)
  end

  defp add_col(m, c, v, w) when c >= 0 and c < w, do: Map.update(m, c, v, &(&1 + v))
  defp add_col(m, _c, _v, _w), do: m

  defp find_s(g, h, w) do
    Enum.reduce_while(0..(h - 1), nil, fn r, _ ->
      row = Enum.at(g, r)

      j =
        Enum.find(0..(w - 1), fn c ->
          elem(row, c) == ?S
        end)

      if j, do: {:halt, {r, j}}, else: {:cont, nil}
    end)
  end
end

D7b.main()
