defmodule Boardex.Repo do
  use Ecto.Repo,
    otp_app: :boardex,
    adapter: Ecto.Adapters.Postgres
end
