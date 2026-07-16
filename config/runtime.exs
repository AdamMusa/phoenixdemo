import Config

port = String.to_integer(System.get_env("PORT") || "4000")

config :phoenixdemo, PhoenixdemoWeb.Endpoint,
  http: [ip: {0, 0, 0, 0}, port: port],
  secret_key_base:
    System.get_env("SECRET_KEY_BASE") || String.duplicate("alkimistdemo", 6),
  server: true
