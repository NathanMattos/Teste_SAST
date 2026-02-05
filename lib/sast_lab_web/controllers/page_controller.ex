defmodule SastLabWeb.PageController do
  use SastLabWeb, :controller

  def home(conn, _params) do
    render(conn, :home)
  end
end
