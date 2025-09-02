defmodule SimpleDemoWeb.PageController do
  use SimpleDemoWeb, :controller

  def home(conn, _params) do
    render(conn, :home)
  end
end
