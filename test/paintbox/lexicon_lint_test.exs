defmodule Paintbox.LexiconLintTest do
  use ExUnit.Case, async: true

  alias Paintbox.Lexicon.PtBr

  @preps ~w(sob em no na nos nas com perto entre ao a diante durante sobre dentro atras à)

  test "slot entries are gender-invariant constructions" do
    for entry <- PtBr.actions() do
      assert entry.text =~ ~r/\A\p{L}+ndo /u, "actions must open with a gerund: #{entry.text}"
    end

    for entry <- PtBr.settings() ++ PtBr.moods() do
      [first | _] = String.split(entry.text)

      assert String.downcase(first) in @preps,
             "settings/moods must open with a preposition: #{entry.text}"
    end
  end
end
