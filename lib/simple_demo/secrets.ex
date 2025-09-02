defmodule SimpleDemo.Secrets do
  use AshAuthentication.Secret

  def secret_for(
        [:authentication, :tokens, :signing_secret],
        SimpleDemo.Accounts.User,
        _opts,
        _context
      ) do
    Application.fetch_env(:simple_demo, :token_signing_secret)
  end
end
