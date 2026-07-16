defmodule Phoenixdemo.Application do
  use Application

  def start(_type, _args) do
    children = [PhoenixdemoWeb.Endpoint]
    Supervisor.start_link(children, strategy: :one_for_one, name: Phoenixdemo.Supervisor)
  end
end
