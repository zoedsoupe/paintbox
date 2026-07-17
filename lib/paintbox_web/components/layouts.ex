defmodule PaintboxWeb.Layouts do
  @moduledoc """
  This module holds layouts and related functionality
  used by your application.
  """
  use PaintboxWeb, :html

  # Embed all files in layouts/* within this module.
  # The default root.html.heex file contains the HTML
  # skeleton of your application, namely HTML headers
  # and other static content.
  embed_templates "layouts/*"

  @doc """
  Renders your app layout.

  This function is typically invoked from every template,
  and it often contains your application menu, sidebar,
  or similar.

  ## Examples

      <Layouts.app flash={@flash}>
        <h1>Content</h1>
      </Layouts.app>

  """
  attr :flash, :map, required: true, doc: "the map of flash messages"

  attr :current_scope, :map,
    default: nil,
    doc: "the current [scope](https://hexdocs.pm/phoenix/scopes.html)"

  slot :inner_block, required: true

  def app(assigns) do
    ~H"""
    <div class="bg-decor" aria-hidden="true">
      <svg class="blob blob-pink" viewBox="0 0 200 200" xmlns="http://www.w3.org/2000/svg">
        <g transform="translate(100 100)">
          <path
            fill="currentColor"
            d="M43.4,-63.4C56.5,-55.3,67.5,-43.5,73.3,-29.5C79.2,-15.5,79.8,0.7,75.3,15.1C70.8,29.5,61.1,42.1,48.8,51.9C36.5,61.6,21.6,68.5,5.8,71.2C-10,73.9,-26.7,72.3,-40.4,64.6C-54.1,56.9,-64.8,43.1,-70.6,27.5C-76.4,11.9,-77.3,-5.5,-71.8,-20.2C-66.3,-34.9,-54.4,-46.9,-41,-55.1C-27.6,-63.3,-13.8,-67.7,0.6,-68.6C15,-69.5,30.2,-71.5,43.4,-63.4Z"
          />
        </g>
      </svg>
      <svg class="blob blob-lilac" viewBox="0 0 200 200" xmlns="http://www.w3.org/2000/svg">
        <g transform="translate(100 100)">
          <path
            fill="currentColor"
            d="M38.1,-53.9C51.4,-46.2,65.4,-38.1,70.6,-26.1C75.8,-14.1,72.2,1.8,66.1,15.7C60,29.6,51.4,41.4,40.1,50.8C28.8,60.2,14.4,67.1,-0.4,67.6C-15.1,68.1,-30.2,62.2,-42.4,53C-54.6,43.8,-63.8,31.2,-68.1,16.8C-72.4,2.4,-71.8,-13.9,-65.2,-27.2C-58.6,-40.5,-46,-50.9,-32.7,-58.6C-19.4,-66.3,-5.5,-71.3,6.4,-70.3C18.3,-69.3,24.8,-61.6,38.1,-53.9Z"
          />
        </g>
      </svg>
      <svg class="blob blob-orange" viewBox="0 0 200 200" xmlns="http://www.w3.org/2000/svg">
        <g transform="translate(100 100) rotate(120)">
          <path
            fill="currentColor"
            d="M43.4,-63.4C56.5,-55.3,67.5,-43.5,73.3,-29.5C79.2,-15.5,79.8,0.7,75.3,15.1C70.8,29.5,61.1,42.1,48.8,51.9C36.5,61.6,21.6,68.5,5.8,71.2C-10,73.9,-26.7,72.3,-40.4,64.6C-54.1,56.9,-64.8,43.1,-70.6,27.5C-76.4,11.9,-77.3,-5.5,-71.8,-20.2C-66.3,-34.9,-54.4,-46.9,-41,-55.1C-27.6,-63.3,-13.8,-67.7,0.6,-68.6C15,-69.5,30.2,-71.5,43.4,-63.4Z"
          />
        </g>
      </svg>
      <svg class="brush-stroke" viewBox="0 0 300 60" xmlns="http://www.w3.org/2000/svg">
        <path
          fill="currentColor"
          d="M8,38 C60,18 120,14 180,22 C230,29 268,27 292,18 C284,34 246,46 196,46 C136,46 70,50 8,38 Z"
        />
      </svg>
      <svg class="splat" viewBox="0 0 100 100" xmlns="http://www.w3.org/2000/svg">
        <path
          fill="currentColor"
          d="M50,18 C62,16 74,24 76,36 C86,38 90,50 82,58 C86,68 78,80 66,78 C60,88 42,88 36,78 C24,82 12,72 16,60 C8,52 12,38 24,36 C26,24 38,20 50,18 Z"
        />
        <circle fill="currentColor" cx="88" cy="24" r="4" />
        <circle fill="currentColor" cx="14" cy="20" r="3" />
        <circle fill="currentColor" cx="90" cy="72" r="3" />
      </svg>
    </div>

    <main class="app-main">
      {render_slot(@inner_block)}
    </main>

    <.flash_group flash={@flash} />
    """
  end

  @doc """
  Shows the flash group with standard titles and content.

  ## Examples

      <.flash_group flash={@flash} />
  """
  attr :flash, :map, required: true, doc: "the map of flash messages"
  attr :id, :string, default: "flash-group", doc: "the optional id of flash container"

  def flash_group(assigns) do
    ~H"""
    <div id={@id} aria-live="polite">
      <.flash kind={:info} flash={@flash} />
      <.flash kind={:error} flash={@flash} />

      <.flash
        id="client-error"
        kind={:error}
        title="We can't find the internet"
        phx-disconnected={show(".phx-client-error #client-error") |> JS.remove_attribute("hidden")}
        phx-connected={hide("#client-error") |> JS.set_attribute({"hidden", ""})}
        hidden
      >
        Attempting to reconnect
        <.icon name="hero-arrow-path" class="ml-1 size-3 motion-safe:animate-spin" />
      </.flash>

      <.flash
        id="server-error"
        kind={:error}
        title="Something went wrong!"
        phx-disconnected={show(".phx-server-error #server-error") |> JS.remove_attribute("hidden")}
        phx-connected={hide("#server-error") |> JS.set_attribute({"hidden", ""})}
        hidden
      >
        Attempting to reconnect
        <.icon name="hero-arrow-path" class="ml-1 size-3 motion-safe:animate-spin" />
      </.flash>
    </div>
    """
  end

  @doc """
  Renders flash notices.

  ## Examples

      <.flash kind={:info} flash={@flash} />
      <.flash kind={:info} phx-mounted={show("#flash")}>Welcome Back!</.flash>
  """
  attr :id, :string, doc: "the optional id of flash container"
  attr :flash, :map, default: %{}, doc: "the map of flash messages to display"
  attr :title, :string, default: nil
  attr :kind, :atom, values: [:info, :error], doc: "used for styling and flash lookup"
  attr :rest, :global, doc: "the arbitrary HTML attributes to add to the flash container"

  slot :inner_block, doc: "the optional inner block that renders the flash message"

  def flash(assigns) do
    assigns = assign_new(assigns, :id, fn -> "flash-#{assigns.kind}" end)

    ~H"""
    <div
      :if={msg = render_slot(@inner_block) || Phoenix.Flash.get(@flash, @kind)}
      id={@id}
      phx-click={JS.push("lv:clear-flash", value: %{key: @kind}) |> hide("##{@id}")}
      role="alert"
      class="toast toast-top toast-end z-50"
      {@rest}
    >
      <div class={[
        "alert w-80 sm:w-96 max-w-80 sm:max-w-96 text-wrap",
        @kind == :info && "alert-info",
        @kind == :error && "alert-error"
      ]}>
        <.icon :if={@kind == :info} name="hero-information-circle" class="size-5 shrink-0" />
        <.icon :if={@kind == :error} name="hero-exclamation-circle" class="size-5 shrink-0" />
        <div>
          <p :if={@title} class="font-semibold">{@title}</p>
          <p>{msg}</p>
        </div>
        <div class="flex-1" />
        <button type="button" class="group self-start cursor-pointer" aria-label="close">
          <.icon name="hero-x-mark" class="size-5 opacity-40 group-hover:opacity-70" />
        </button>
      </div>
    </div>
    """
  end

  @doc """
  Renders a [Heroicon](https://heroicons.com).

      <.icon name="hero-x-mark" />
      <.icon name="hero-arrow-path" class="ml-1 size-3 motion-safe:animate-spin" />
  """
  attr :name, :string, required: true
  attr :class, :any, default: "size-4"

  def icon(%{name: "hero-" <> _} = assigns) do
    ~H"""
    <span class={[@name, @class]} />
    """
  end

  def show(js \\ %JS{}, selector) do
    JS.show(js,
      to: selector,
      time: 300,
      transition:
        {"transition-all ease-out duration-300",
         "opacity-0 translate-y-4 sm:translate-y-0 sm:scale-95",
         "opacity-100 translate-y-0 sm:scale-100"}
    )
  end

  def hide(js \\ %JS{}, selector) do
    JS.hide(js,
      to: selector,
      time: 200,
      transition:
        {"transition-all ease-in duration-200", "opacity-100 translate-y-0 sm:scale-100",
         "opacity-0 translate-y-4 sm:translate-y-0 sm:scale-95"}
    )
  end
end
