defmodule PhoenixdemoWeb.PageController do
  use Phoenix.Controller, formats: [:json]

  def index(conn, _params) do
    json(conn, %{status: "ok", framework: "Phoenix", powered_by: "Alkimist"})
  end

  def up(conn, _params) do
    json(conn, %{up: true})
  end
end
