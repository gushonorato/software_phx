defmodule SoftwarePhxWeb.HomeController do
  use SoftwarePhxWeb, :controller

  def index(conn, _params) do
    render(conn, :index)
  end
end
