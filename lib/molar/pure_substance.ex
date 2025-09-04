defmodule Molar.PureSubstance do
  @moduledoc """

  """

  import Molar.Elements, only: [element: 1]
  import Molar.Subscript, only: [subscript?: 1, to_integer: 1]

  def mass(string) when is_binary(string) do
    string
    |> new()
    |> mass()
  end

  def mass(pure_substance) do
    Enum.reduce(pure_substance, 0, fn {elem, count}, acc ->
      element_mass = elem |> element() |> Map.get(:atomic_mass)

      acc + element_mass * count
    end)
  end

  def new(string) do
    string
    |> String.graphemes()
    |> Enum.reduce(%{"elem" => nil, "subs" => nil}, &new_reducer/2)
    |> Map.drop(["elem", "subs"])
  end

  defp new_reducer(curr, acc) do
    if subscript?(curr) do
      new_subscript_reducer(curr, acc)
    else
      new_element_reducer(curr, acc)
    end
  end

  defp new_subscript_reducer(curr, %{"elem" => elem, "subs" => nil} = acc) do
    subscript = to_integer(curr)

    acc
    |> Map.put(elem, subscript)
    |> Map.put("subs", subscript)
  end

  defp new_subscript_reducer(curr, %{"elem" => elem, "subs" => subs} = acc) do
    subscript = subs * 10 + to_integer(curr)

    acc
    |> Map.put(elem, subscript)
    |> Map.put("subs", subscript)
  end

  defp new_element_reducer(curr, acc) do
    acc
    |> Map.put_new(curr, 1)
    |> Map.put("elem", curr)
    |> Map.put("subs", nil)
  end
end
