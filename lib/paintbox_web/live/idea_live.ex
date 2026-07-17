defmodule PaintboxWeb.IdeaLive do
  use PaintboxWeb, :live_view

  @lexicon Paintbox.Lexicon.PtBr

  @labels %{
    animals: "bichos",
    landscapes: "paisagens",
    objects: "objetos",
    clothes: "roupas",
    food: "comidas",
    plants: "plantas",
    fantasy: "fantasia"
  }

  @recent_cap 10

  @impl true
  def mount(_params, _session, socket) do
    categories = @lexicon.categories()

    {:ok,
     assign(socket,
       page_title: "paintbox",
       categories: categories,
       labels: @labels,
       by_param: Map.new(categories, &{Atom.to_string(&1), &1}),
       selected: MapSet.new(),
       idea: nil,
       recent: [],
       idea_key: 0
     )}
  end

  @impl true
  def handle_params(params, _uri, socket) do
    case parse_share(params, socket.assigns.by_param) do
      {:ok, seed, categories} ->
        if current_idea?(socket.assigns.idea, seed, categories) do
          {:noreply, socket}
        else
          apply_share(socket, seed, categories)
        end

      :none ->
        {:noreply, socket}
    end
  end

  @impl true
  def handle_event("toggle_category", %{"category" => param}, socket) do
    case Map.fetch(socket.assigns.by_param, param) do
      {:ok, category} ->
        {:noreply, assign(socket, selected: toggle(socket.assigns.selected, category))}

      :error ->
        {:noreply, socket}
    end
  end

  def handle_event("generate", _params, socket) do
    categories = socket.assigns.selected |> MapSet.to_list() |> Enum.sort()

    case Paintbox.generate(categories: categories, avoid: socket.assigns.recent) do
      {:ok, idea} ->
        recent =
          Enum.take([{idea.subject_id, idea.template_id} | socket.assigns.recent], @recent_cap)

        cats = Enum.join(categories, ",")

        {:noreply,
         socket
         |> assign(idea: idea, recent: recent, idea_key: socket.assigns.idea_key + 1)
         |> push_patch(to: ~p"/?s=#{idea.seed}&c=#{cats}")}

      {:error, _reason} ->
        {:noreply, socket}
    end
  end

  @impl true
  def render(assigns) do
    ~H"""
    <Layouts.app flash={@flash}>
      <div class="page flex flex-col items-center gap-6 text-center">
        <header class="flex flex-col items-center gap-2">
          <h1 class="wordmark">paintbox</h1>
          <p class="tagline">uma ideia fofa para pintar hoje</p>
        </header>

        <div class="flex flex-wrap justify-center gap-2" role="group" aria-label="categorias">
          <button
            :for={category <- @categories}
            id={"chip-#{category}"}
            type="button"
            class="chip"
            aria-pressed={to_string(MapSet.member?(@selected, category))}
            phx-click="toggle_category"
            phx-value-category={category}
          >
            {@labels[category]}
          </button>
        </div>

        <button id="generate" type="button" class="generate-button" phx-click="generate">
          gerar
        </button>

        <div :if={@idea} id={"idea-#{@idea_key}"} class="idea-card">
          <p class="idea-phrase">{@idea.phrase}</p>
          <button
            id={"copy-#{@idea_key}"}
            phx-hook="CopyIdea"
            data-copy={@idea.phrase}
            type="button"
            aria-label="copiar ideia"
            class="copy-button"
          >
            <span class="copy-label">copiar</span>
            <span class="copied-label">copiado!</span>
          </button>
        </div>

        <p :if={@idea == nil} class="hint text-sm">
          escolha categorias, ou deixe tudo ao acaso
        </p>
      </div>
    </Layouts.app>
    """
  end

  defp toggle(selected, category) do
    if MapSet.member?(selected, category) do
      MapSet.delete(selected, category)
    else
      MapSet.put(selected, category)
    end
  end

  defp apply_share(socket, seed, categories) do
    case Paintbox.generate(categories: categories, seed: seed) do
      {:ok, idea} ->
        {:noreply,
         assign(socket,
           idea: idea,
           selected: MapSet.new(categories),
           idea_key: socket.assigns.idea_key + 1
         )}

      {:error, _reason} ->
        {:noreply, socket}
    end
  end

  # The idea assigned by "generate" already matches the patched URL, so
  # the self-patch keeps it (and its avoid-based freshness) instead of
  # regenerating. Fresh visits regenerate deterministically, no avoid.
  defp current_idea?(nil, _seed, _categories), do: false

  defp current_idea?(idea, seed, categories) do
    idea.seed == seed and Enum.sort(idea.categories) == Enum.sort(categories)
  end

  # Parse-don't-validate: anything malformed means no shared idea.
  defp parse_share(%{"s" => seed_param} = params, by_param) do
    with {seed, ""} when seed >= 0 <- Integer.parse(seed_param),
         {:ok, categories} <- parse_categories(Map.get(params, "c", ""), by_param) do
      {:ok, seed, categories}
    else
      _ -> :none
    end
  end

  defp parse_share(_params, _by_param), do: :none

  defp parse_categories(raw, by_param) do
    raw
    |> String.split(",", trim: true)
    |> Enum.reduce_while({:ok, []}, fn token, {:ok, acc} ->
      case Map.fetch(by_param, token) do
        {:ok, category} -> {:cont, {:ok, [category | acc]}}
        :error -> {:halt, :error}
      end
    end)
    |> case do
      {:ok, categories} -> {:ok, Enum.reverse(categories)}
      :error -> :error
    end
  end
end
