defmodule MeuBackend.Repo do
  use Ecto.Repo,
    otp_app: :meu_backend,
    adapter: Ecto.Adapters.Postgres
end
