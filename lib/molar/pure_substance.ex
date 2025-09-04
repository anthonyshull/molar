defmodule Molar.PureSubstance do
  @moduledoc """

  """

  import Molar.Elements, only: [element: 1]
  import Molar.Subscript, only: [subscript?: 1, to_integer: 1]
  import Molar.Utils, only: [downcase?: 1]

  @doc """
  Calculates the molecular mass of a pure substance.
  Given in `g/mol`.
  """
  def mass(formula) when is_binary(formula) do
    formula
    |> new()
    |> mass()
  end

  def mass(pure_substance) do
    pure_substance
    |> Enum.reduce(0, &mass_reducer/2)
    |> Float.round(2)
  end

  @doc """
  Constructs a pure substance from a formula.
  """
  def new(formula) when is_binary(formula) do
    formula
    |> String.graphemes()
    |> Enum.reduce(%{"elem" => nil, "subs" => nil}, &new_reducer/2)
    |> Map.drop(["elem", "subs"])
  end

  # Reducer helper for `mass/1`.
  # Gets each element in the substance, calculates its mass, and adds it to cumulative mass.
  defp mass_reducer({elem, count}, acc) do
    element_mass = elem |> element() |> Map.get(:atomic_mass)

    acc + element_mass * count
  end

  # Reducer helper for `new/1`.
  # Forks processing of the current grapheme based on whether it is an element or subscript.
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

  defp new_element_reducer(curr, %{"elem" => elem} = acc) do
    if downcase?(curr) do
      new_elem = elem <> curr
      old_count = Map.get(acc, elem, 1)

      acc
      |> Map.put(new_elem, old_count)
      |> Map.delete(elem)
      |> Map.put("elem", curr)
      |> Map.put("subs", nil)
    else
      acc
      |> Map.put_new(curr, 1)
      |> Map.put("elem", curr)
      |> Map.put("subs", nil)
    end
  end
end
