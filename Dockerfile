FROM elixir:1.17-slim
RUN apt-get update && apt-get install -y --no-install-recommends build-essential ca-certificates git     && rm -rf /var/lib/apt/lists/*
WORKDIR /app
ENV MIX_ENV=prod PORT=4000 PHX_SERVER=true
RUN mix local.hex --force && mix local.rebar --force
COPY mix.exs ./
RUN mix deps.get --only prod && mix deps.compile
COPY . .
RUN mix compile
EXPOSE 4000
CMD ["mix", "phx.server"]
