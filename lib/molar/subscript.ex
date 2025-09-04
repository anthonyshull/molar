defmodule Molar.Subscript do
  @moduledoc """

  """

  @graphemes %{
    "₀" => 0,
    "₁" => 1,
    "₂" => 2,
    "₃" => 3,
    "₄" => 4,
    "₅" => 5,
    "₆" => 6,
    "₇" => 7,
    "₈" => 8,
    "₉" => 9
  }

  @doc """
  Is the given string a subscript?
  """
  @spec subscript?(String.t()) :: boolean()
  def subscript?(string) do
    @graphemes
    |> Map.keys()
    |> Enum.member?(string)
  end

  @doc """
  Returns the integer representation of a subscript.
  """
  @spec to_integer(String.t()) :: integer() | nil
  def to_integer(string) do
    Map.get(@graphemes, string)
  end
end
