defmodule Paintbox.GeneratorTest do
  use ExUnit.Case, async: true

  alias Paintbox.Generator
  alias Paintbox.Lexicon.PtBr

  @category_combos [
    [],
    [:animals],
    [:landscapes],
    [:objects, :food],
    [:clothes],
    [:plants, :fantasy],
    [:animals, :objects, :fantasy]
  ]

  test "same categories and seed produce the same idea, twice" do
    for seed <- [0, 1, 42, 999_999] do
      assert {:ok, first} = Generator.generate(PtBr, [:animals], seed, [])
      assert {:ok, second} = Generator.generate(PtBr, [:animals], seed, [])
      assert first == second
    end
  end

  test "subjects respect the selected categories" do
    subjects = Map.new(PtBr.subjects(), &{&1.id, &1})

    for seed <- 0..199 do
      assert {:ok, idea} = Generator.generate(PtBr, [:animals], seed, [])
      assert subjects[idea.subject_id].category == :animals
    end
  end

  test "template requirements are satisfied by the subject traits" do
    subjects = Map.new(PtBr.subjects(), &{&1.id, &1})
    templates = Map.new(PtBr.templates(), &{&1.id, &1})

    for seed <- 0..499 do
      combo = Enum.at(@category_combos, rem(seed, length(@category_combos)))
      assert {:ok, idea} = Generator.generate(PtBr, combo, seed, [])

      subject = subjects[idea.subject_id]
      template = templates[idea.template_id]

      assert Enum.all?(template.requires, &(&1 in subject.traits)),
             "template #{template.id} requires #{inspect(template.requires)} " <>
               "but subject #{subject.id} has #{inspect(subject.traits)}"
    end
  end

  test "phrases are clean strings" do
    for seed <- 0..499 do
      combo = Enum.at(@category_combos, rem(seed, length(@category_combos)))
      assert {:ok, idea} = Generator.generate(PtBr, combo, seed, [])

      refute idea.phrase =~ ~r/  /, "double space in: #{idea.phrase}"
      refute idea.phrase =~ ~r/ ,/, "space before comma in: #{idea.phrase}"
      refute idea.phrase =~ ~r/,,/, "double comma in: #{idea.phrase}"
      refute idea.phrase =~ "nil", "nil leaked into: #{idea.phrase}"
      assert idea.phrase == String.trim(idea.phrase)
      assert idea.phrase != ""
    end
  end

  test "avoided subjects are not picked while alternatives exist" do
    animal_ids = for subject <- PtBr.subjects(), subject.category == :animals, do: subject.id
    assert length(animal_ids) > 1

    [avoided | _rest] = animal_ids
    avoid = [{avoided, :subject_action}]

    for seed <- 0..199 do
      assert {:ok, idea} = Generator.generate(PtBr, [:animals], seed, avoid)
      refute idea.subject_id == avoided
    end
  end

  test "avoid covering the entire pool still succeeds" do
    avoid =
      for subject <- PtBr.subjects(), subject.category == :animals do
        {subject.id, :subject_action}
      end

    avoided_ids = Enum.map(avoid, &elem(&1, 0))

    for seed <- 0..49 do
      assert {:ok, idea} = Generator.generate(PtBr, [:animals], seed, avoid)
      assert idea.subject_id in avoided_ids
    end
  end

  test "unknown categories return an error" do
    assert {:error, :unknown_category} = Generator.generate(PtBr, [:dinosaurs], 1, [])
    assert {:error, :unknown_category} = Generator.generate(PtBr, [:animals, :bogus], 1, [])
  end
end
