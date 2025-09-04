defmodule Molar do
  @moduledoc """
  """

  defmacro __using__(_ \\ []) do
    quote do
      import unquote(__MODULE__)
    end
  end

  defmacro sigil_p(string, []) do
    quote do
      Kernel.apply(unquote(Molar.PureSubstance), :new, [unquote(string)])
    end
  end
end
