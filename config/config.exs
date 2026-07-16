import Config

config :phoenixdemo, PhoenixdemoWeb.Endpoint,
  adapter: Bandit.PhoenixAdapter,
  url: [host: "localhost"],
  render_errors: [formats: [json: PhoenixdemoWeb.ErrorJSON], layout: false]

config :phoenix, :json_library, Jason
