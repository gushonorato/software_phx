defmodule SoftwarePhx.Repo do
  use Ecto.Repo,
    otp_app: :software_phx,
    adapter: Ecto.Adapters.Postgres
end
