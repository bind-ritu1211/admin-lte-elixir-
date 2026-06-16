defmodule AdminLteApp.Repo do
  use Ecto.Repo,
    otp_app: :admin_lte_app,
    adapter: Ecto.Adapters.Postgres
end
