defmodule Molar.Utils do
  @moduledoc """

  """

  def downcase?(string) do
    string
    |> String.split()
    |> Enum.all?(fn char -> String.downcase(char) === char end)
  end

  def upcase?(string) do
    string
    |> String.split()
    |> Enum.all?(fn char -> String.upcase(char) === char end)
  end
end
