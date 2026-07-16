defmodule PhoenixdemoWeb.PageController do
  use PhoenixdemoWeb, :controller

  def home(conn, _params) do
    render(conn, :home)
  end
end
