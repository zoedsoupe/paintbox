defmodule Paintbox.Idea do
  @moduledoc """
  A generated paint idea: the rendered phrase plus the inputs and picks
  needed to reproduce it (seed, categories) or to avoid repeating it
  (subject and template ids).
  """

  @type t :: %__MODULE__{
          phrase: String.t(),
          seed: non_neg_integer(),
          categories: [atom()],
          subject_id: atom(),
          template_id: atom()
        }

  defstruct [:phrase, :seed, :categories, :subject_id, :template_id]
end
