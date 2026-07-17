defmodule Paintbox.Lexicon do
  @moduledoc """
  Contract for idea lexicons.

  A lexicon provides curated phrase fragments (subjects, actions,
  settings, moods, media) and the templates that combine them. The
  generator only talks to this behaviour, so alternative lexicons can
  be plugged in without touching the generation logic.
  """

  @type subject :: %{
          id: atom(),
          text: String.t(),
          category: atom(),
          traits: [atom()],
          weight: pos_integer()
        }

  @type entry :: %{id: atom(), text: String.t(), requires: [atom()], weight: pos_integer()}

  @type medium :: %{id: atom(), text: String.t(), weight: pos_integer()}

  @type template :: %{
          id: atom(),
          parts: [String.t() | :subject | :action | :setting | :mood],
          requires: [atom()],
          medium_chance: float(),
          weight: pos_integer()
        }

  @callback subjects() :: [subject()]
  @callback actions() :: [entry()]
  @callback settings() :: [entry()]
  @callback moods() :: [entry()]
  @callback media() :: [medium()]
  @callback templates() :: [template()]
  @callback categories() :: [atom()]
end
