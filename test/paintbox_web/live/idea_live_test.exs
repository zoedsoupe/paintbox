defmodule PaintboxWeb.IdeaLiveTest do
  use PaintboxWeb.ConnCase

  import Phoenix.LiveViewTest

  test "clicking gerar renders an idea card", %{conn: conn} do
    {:ok, view, _html} = live(conn, ~p"/")

    refute has_element?(view, ".idea-card")

    view |> element("#generate") |> render_click()

    assert has_element?(view, ".idea-card")
  end

  test "shared seed link renders the deterministic idea", %{conn: conn} do
    assert {:ok, idea} = Paintbox.generate(categories: [:animals], seed: 42)

    {:ok, _view, html} = live(conn, ~p"/?s=42&c=animals")

    assert html =~ idea.phrase
  end
end
