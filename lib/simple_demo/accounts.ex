defmodule SimpleDemo.Accounts do
  use Ash.Domain, otp_app: :simple_demo, extensions: [AshAdmin.Domain]

  admin do
    show? true
  end

  resources do
    resource SimpleDemo.Accounts.Token
    resource SimpleDemo.Accounts.User
  end
end
