defmodule Boardex.Application do
  # See https://hexdocs.pm/elixir/Application.html
  # for more information on OTP Applications
  @moduledoc false

  use Application

  @impl true
  def start(_type, _args) do
    children = [
      BoardexWeb.Telemetry,
      Boardex.Repo,
      {DNSCluster, query: Application.get_env(:boardex, :dns_cluster_query) || :ignore},
      {Phoenix.PubSub, name: Boardex.PubSub},
      # Start the Finch HTTP client for sending emails
      {Finch, name: Boardex.Finch},
      # Start a worker by calling: Boardex.Worker.start_link(arg)
      # {Boardex.Worker, arg},
      # Start to serve requests, typically the last entry
      BoardexWeb.Endpoint
    ]

    # See https://hexdocs.pm/elixir/Supervisor.html
    # for other strategies and supported options
    opts = [strategy: :one_for_one, name: Boardex.Supervisor]
    Supervisor.start_link(children, opts)
  end

  # Tell Phoenix to update the endpoint configuration
  # whenever the application is updated.
  @impl true
  def config_change(changed, _new, removed) do
    BoardexWeb.Endpoint.config_change(changed, removed)
    :ok
  end
end
