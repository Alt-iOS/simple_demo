defmodule SimpleDemoWeb.ChangeRole.Form do
  use SimpleDemoWeb, :live_view

  @impl true
  def render(assigns) do
    ~H"""
    <Layouts.app flash={@flash}>
      <.header>
        {@page_title}
        <:subtitle>Use this form to manage team records in your database.</:subtitle>
      </.header>
      <.form for={@account_form} phx-submit="update_role">
        <.input
          field={@account_form[:role]}
          options={SimpleDemo.Accounts.User.Roles.options()}
          type="select"
          label="Role"
        />
        <.button>Update User</.button>
      </.form>
    </Layouts.app>
    """
  end

  @impl true
  def mount(_params, _session, socket) do
    {:ok,
     socket
     |> assign(page_title: "Update roles")
     |> assign_form()}
  end

  @impl true
  def handle_event("update_role", %{"form" => params}, socket) do
    case AshPhoenix.Form.submit(socket.assigns.account_form, params: params) do
      {:ok, resource} ->
        socket

      {:error, form} ->
        form |> dbg
        socket |> put_flash(:error, "Error in form")
    end

    {:noreply, socket}
  end

  defp assign_form(socket) do
    account_form =
      socket.assigns.current_user
      |> AshPhoenix.Form.for_update(:change_role, actor: socket.assigns.current_user)

    socket |> assign(account_form: to_form(account_form))
  end
end
