defmodule Molar.Elements do
  @moduledoc """

  """

  alias Molar.Element

  @elements File.stream!("priv/elements.csv") |> CSV.decode!() |> Enum.to_list()

  Enum.each(@elements, fn [atomic_number, symbol, name, atomic_mass] ->
    defmacro unquote(:"#{String.downcase(symbol)}")() do
      Macro.escape(%Element{
        atomic_mass: unquote(String.to_float(atomic_mass)),
        atomic_number: unquote(String.to_integer(atomic_number)),
        name: unquote(name),
        symbol: unquote(symbol)
      })
    end
  end)

  def element(string) do
    if element?(string) do
      macro = string |> String.downcase()

      {element, _} = Code.eval_string("require #{__MODULE__}; #{__MODULE__}.#{macro}()")

      element
    else
      raise "That isn't an element. This is science, not science fiction."
    end
  end

  def element?(string) do
    macro = string |> String.downcase()

    macros =
      :exports
      |> __MODULE__.module_info()
      |> Keyword.keys()
      |> Enum.map(&Atom.to_string/1)
      |> Enum.filter(fn k -> String.contains?(k, "MACRO-") end)
      |> Enum.map(fn k -> String.replace(k, "MACRO-", "") end)

    Enum.member?(macros, macro)
  end
end
