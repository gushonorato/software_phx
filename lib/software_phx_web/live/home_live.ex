defmodule SoftwarePhxWeb.HomeLive do
  use SoftwarePhxWeb, :live_view

  def render(assigns) do
    ~H"""
    <Layouts.app flash={@flash}>
      <h1>Home</h1>
    </Layouts.app>
    """
  end
end
