defmodule Phoenixdemo.Application do
  # See https://elixir.hexdocs.pm/Application.html
  # for more information on OTP Applications
  @moduledoc false

  use Application

  @impl true
  def start(_type, _args) do
    children = [
      PhoenixdemoWeb.Telemetry,
      Phoenixdemo.Repo,
      {DNSCluster, query: Application.get_env(:phoenixdemo, :dns_cluster_query) || :ignore},
      {Phoenix.PubSub, name: Phoenixdemo.PubSub},
      # Start a worker by calling: Phoenixdemo.Worker.start_link(arg)
      # {Phoenixdemo.Worker, arg},
      # Start to serve requests, typically the last entry
      PhoenixdemoWeb.Endpoint
    ]

    # See https://elixir.hexdocs.pm/Supervisor.html
    # for other strategies and supported options
    opts = [strategy: :one_for_one, name: Phoenixdemo.Supervisor]
    Supervisor.start_link(children, opts)
  end

  # Tell Phoenix to update the endpoint configuration
  # whenever the application is updated.
  @impl true
  def config_change(changed, _new, removed) do
    PhoenixdemoWeb.Endpoint.config_change(changed, removed)
    :ok
  end
end
