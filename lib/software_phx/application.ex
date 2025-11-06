defmodule SoftwarePhx.Application do
  # See https://hexdocs.pm/elixir/Application.html
  # for more information on OTP Applications
  @moduledoc false

  use Application

  @impl true
  def start(_type, _args) do
    children = [
      SoftwarePhxWeb.Telemetry,
      SoftwarePhx.Repo,
      {DNSCluster, query: Application.get_env(:software_phx, :dns_cluster_query) || :ignore},
      {Phoenix.PubSub, name: SoftwarePhx.PubSub},
      # Start a worker by calling: SoftwarePhx.Worker.start_link(arg)
      # {SoftwarePhx.Worker, arg},
      # Start to serve requests, typically the last entry
      SoftwarePhxWeb.Endpoint
    ]

    # See https://hexdocs.pm/elixir/Supervisor.html
    # for other strategies and supported options
    opts = [strategy: :one_for_one, name: SoftwarePhx.Supervisor]
    Supervisor.start_link(children, opts)
  end

  # Tell Phoenix to update the endpoint configuration
  # whenever the application is updated.
  @impl true
  def config_change(changed, _new, removed) do
    SoftwarePhxWeb.Endpoint.config_change(changed, removed)
    :ok
  end
end
