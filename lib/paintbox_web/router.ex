defmodule PaintboxWeb.Router do
  use PaintboxWeb, :router

  pipeline :browser do
    plug :accepts, ["html"]
    plug :fetch_session
    plug :fetch_live_flash
    plug :put_root_layout, html: {PaintboxWeb.Layouts, :root}
    plug :protect_from_forgery
    plug :put_secure_browser_headers
  end

  pipeline :api do
    plug :accepts, ["json"]
  end

  scope "/", PaintboxWeb do
    pipe_through :browser

    live "/", IdeaLive
  end

  # Other scopes may use custom stacks.
  # scope "/api", PaintboxWeb do
  #   pipe_through :api
  # end
end
