defmodule SimpleDemo.Accounts.User.Roles do
  use Ash.Type.Enum,
    values: [
      super_admin: [label: "Super Admin"],
      admin: [label: "Admin"],
      accounting: [label: "Accounting"],
      sales: [label: "Sales"],
      inventory: [label: "Inventory"]
    ]

  def options do
    values() |> Enum.map(fn value -> {label(value), value} end)
  end
end
