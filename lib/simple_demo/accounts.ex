defmodule SimpleDemo.Accounts do
  use Ash.Domain,
    otp_app: :simple_demo

  resources do
    resource SimpleDemo.Accounts.Token
    resource SimpleDemo.Accounts.User
  end
end
