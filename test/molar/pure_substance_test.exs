defmodule Molar.PureSubstanceTest do
  use ExUnit.Case

  import Molar.PureSubstance

  describe "mass/1" do
    test "calculates the correct molecular mass" do
      [
        # Water
        {"H₂O", 18.02},
        # Carbon dioxide
        {"CO₂", 44.01},
        # Glucose
        {"C₆H₁₂O₆", 180.18},
        # Sucrose
        {"C₁₂H₂₂O₁₁", 342.34},
        # Lithium Hydroxide
        {"LiOH", 23.95}
      ]
      |> Enum.each(fn {formula, mass} ->
        assert mass(formula) === mass
      end)
    end
  end

  describe "new/1" do
    test "creates the correct pure substance from a formula" do
      [
        # Water
        {"H₂O", %{"H" => 2, "O" => 1}},
        # Carbon dioxide
        {"CO₂", %{"C" => 1, "O" => 2}},
        # Glucose
        {"C₆H₁₂O₆", %{"C" => 6, "H" => 12, "O" => 6}},
        # Sucrose
        {"C₁₂H₂₂O₁₁", %{"C" => 12, "H" => 22, "O" => 11}},
        # Lithium Hydroxide
        {"LiOH", %{"Li" => 1, "O" => 1, "H" => 1}}
      ]
      |> Enum.each(fn {formula, pure_substance} ->
        assert new(formula) === pure_substance
      end)
    end
  end
end
