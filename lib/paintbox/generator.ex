defmodule Paintbox.Generator do
  @moduledoc """
  Pure idea generation.

  All randomness is threaded explicitly through a `:rand` state derived
  from the given seed, so the same (lexicon, categories, seed, avoid)
  always produces the same idea. No process-dictionary `:rand` calls.
  """

  alias Paintbox.Idea

  @doc """
  Generates an idea from the given lexicon.

  Pick order: subject (filtered by categories and avoid), then a
  template whose requirements are satisfied by the subject traits, then
  each slot in the template, then optionally a medium. When the avoid
  filter empties a pool, the pick is retried without avoid - freshness
  is best-effort and never an error.
  """
  @spec generate(module(), [atom()], non_neg_integer(), [{atom(), atom()}]) ::
          {:ok, Idea.t()} | {:error, :unknown_category} | {:error, :empty_pool}
  def generate(lexicon, categories, seed, avoid \\ []) do
    if Enum.all?(categories, &(&1 in lexicon.categories())) do
      do_generate(lexicon, categories, seed, avoid)
    else
      {:error, :unknown_category}
    end
  end

  defp do_generate(lexicon, categories, seed, avoid) do
    rng = :rand.seed_s(:exsss, {seed, 0, 0})
    subjects = subjects_for(lexicon, categories)

    with {:ok, subject, rng} <- pick_subject(subjects, avoid, rng),
         {:ok, template, rng} <- pick_template(lexicon.templates(), subject, avoid, rng),
         {:ok, phrase, rng} <- render_parts(lexicon, template, subject, rng),
         {:ok, phrase, _rng} <- maybe_add_medium(lexicon, template, phrase, rng) do
      {:ok,
       %Idea{
         phrase: phrase,
         seed: seed,
         categories: categories,
         subject_id: subject.id,
         template_id: template.id
       }}
    end
  end

  defp subjects_for(lexicon, []), do: lexicon.subjects()

  defp subjects_for(lexicon, categories) do
    Enum.filter(lexicon.subjects(), &(&1.category in categories))
  end

  defp pick_subject(subjects, avoid, rng) do
    avoided_ids = Enum.map(avoid, fn {subject_id, _template_id} -> subject_id end)
    fresh = Enum.reject(subjects, &(&1.id in avoided_ids))

    case prefer_fresh(fresh, subjects) do
      [] -> {:error, :empty_pool}
      pool -> ok_pick(pool, rng)
    end
  end

  defp pick_template(templates, subject, avoid, rng) do
    compatible = Enum.filter(templates, &subset?(&1.requires, subject.traits))
    fresh = Enum.reject(compatible, &({subject.id, &1.id} in avoid))

    case prefer_fresh(fresh, compatible) do
      [] -> {:error, :empty_pool}
      pool -> ok_pick(pool, rng)
    end
  end

  # Avoid is best-effort: fall back to the unfiltered pool rather than fail.
  defp prefer_fresh([], full), do: full
  defp prefer_fresh(fresh, _full), do: fresh

  defp render_parts(lexicon, template, subject, rng) do
    template.parts
    |> Enum.reduce_while({:ok, [], rng}, fn part, {:ok, acc, rng} ->
      case render_part(lexicon, part, subject, rng) do
        {:ok, text, rng} -> {:cont, {:ok, [text | acc], rng}}
        {:error, reason} -> {:halt, {:error, reason}}
      end
    end)
    |> case do
      {:ok, parts, rng} ->
        phrase = parts |> Enum.reverse() |> IO.iodata_to_binary() |> tidy()
        {:ok, phrase, rng}

      {:error, reason} ->
        {:error, reason}
    end
  end

  defp render_part(_lexicon, literal, _subject, rng) when is_binary(literal) do
    {:ok, literal, rng}
  end

  defp render_part(_lexicon, :subject, subject, rng), do: {:ok, subject.text, rng}

  defp render_part(lexicon, slot, subject, rng) when slot in [:action, :setting, :mood] do
    pool =
      slot
      |> slot_entries(lexicon)
      |> Enum.filter(&subset?(&1.requires, subject.traits))

    case pool do
      [] ->
        {:error, :empty_pool}

      pool ->
        {entry, rng} = weighted_pick(pool, rng)
        {:ok, entry.text, rng}
    end
  end

  defp slot_entries(:action, lexicon), do: lexicon.actions()
  defp slot_entries(:setting, lexicon), do: lexicon.settings()
  defp slot_entries(:mood, lexicon), do: lexicon.moods()

  defp maybe_add_medium(lexicon, template, phrase, rng) do
    {roll, rng} = :rand.uniform_s(rng)

    with true <- roll < template.medium_chance,
         media when media != [] <- lexicon.media() do
      {medium, rng} = weighted_pick(media, rng)
      {:ok, phrase <> ", " <> medium.text, rng}
    else
      _ -> {:ok, phrase, rng}
    end
  end

  defp ok_pick(pool, rng) do
    {picked, rng} = weighted_pick(pool, rng)
    {:ok, picked, rng}
  end

  # Cumulative-weight walk over a non-empty pool.
  defp weighted_pick(pool, rng) do
    total = Enum.reduce(pool, 0, &(&1.weight + &2))
    {roll, rng} = :rand.uniform_s(total, rng)
    {pick_at(pool, roll), rng}
  end

  defp pick_at([entry | rest], roll) do
    if roll <= entry.weight, do: entry, else: pick_at(rest, roll - entry.weight)
  end

  defp subset?(requires, traits), do: Enum.all?(requires, &(&1 in traits))

  defp tidy(phrase) do
    phrase
    |> String.replace(~r/\s+/u, " ")
    |> String.replace(" ,", ",")
    |> String.trim()
  end
end
