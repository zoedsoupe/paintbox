defmodule Paintbox do
  @moduledoc """
  Boundary for generating paint ideas.

  This is the imperative shell: it supplies the default random seed and
  delegates to the pure `Paintbox.Generator` core with the PT-BR
  lexicon. Seeds default to a value below 1_000_000 to keep share URLs
  short.
  """

  alias Paintbox.Generator
  alias Paintbox.Lexicon.PtBr

  @seed_limit 1_000_000

  @doc """
  Generates a paint idea.

  Options:

    * `:categories` - `[atom()]`, default `[]` meaning all (full random)
    * `:seed` - `non_neg_integer()`, default random (shell effect)
    * `:avoid` - `[{subject_id :: atom(), template_id :: atom()}]`, default `[]`
  """
  @spec generate(keyword()) ::
          {:ok, Paintbox.Idea.t()}
          | {:error, :unknown_category}
          | {:error, :empty_pool}
  def generate(opts \\ []) do
    categories = Keyword.get(opts, :categories, [])
    avoid = Keyword.get(opts, :avoid, [])

    seed =
      Keyword.get_lazy(opts, :seed, fn ->
        :erlang.phash2({System.unique_integer(), System.os_time()}, @seed_limit)
      end)

    Generator.generate(PtBr, categories, seed, avoid)
  end
end
