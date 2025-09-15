defmodule AppTemplate.Repo do
  use Ecto.Repo,
    otp_app: :app_template,
    adapter: Ecto.Adapters.SQLite3
end
