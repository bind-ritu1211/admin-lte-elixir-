defmodule AdminLteAppWeb.PageController do
  use AdminLteAppWeb, :controller

  def home(conn, _params) do
    render(conn, :home)
  end
end
