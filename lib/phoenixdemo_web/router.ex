defmodule PhoenixdemoWeb.Router do
  use Phoenix.Router

  pipeline :api do
    plug :accepts, ["json"]
  end

  scope "/", PhoenixdemoWeb do
    pipe_through :api

    get "/", PageController, :index
    get "/up", PageController, :up
  end
end
