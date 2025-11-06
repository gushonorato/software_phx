defmodule SoftwarePhxWeb.Layouts do
  @moduledoc """
  This module holds layouts and related functionality
  used by your application.
  """
  use SoftwarePhxWeb, :html

  # Embed all files in layouts/* within this module.
  # The default root.html.heex file contains the HTML
  # skeleton of your application, namely HTML headers
  # and other static content.
  embed_templates "layouts/*"

  @doc """
  Renders your app layout.

  This function is typically invoked from every template,
  and it often contains your application menu, sidebar,
  or similar.

  ## Examples

      <Layouts.app flash={@flash}>
        <h1>Content</h1>
      </Layouts.app>

  """
  attr :flash, :map, required: true, doc: "the map of flash messages"

  attr :current_scope, :map,
    default: nil,
    doc: "the current [scope](https://hexdocs.pm/phoenix/scopes.html)"

  slot :inner_block, required: true

  def app(assigns) do
    ~H"""
    <.header />

    <main class="container mx-auto sm:px-6 lg:px-8">
      {render_slot(@inner_block)}
    </main>

    <.footer />

    <.flash_group flash={@flash} />
    """
  end

  defp header(assigns) do
    ~H"""
    <%!-- <header > --%>
    <header class="bg-[#333]">
      <nav class="container flex justify-end mx-auto sm:px-6 lg:px-8">
        <ul class="flex gap-8 text-sm py-1.5">
          <li>
            <a class="text-[#b2b2b2] hover:text-[#ededed]" href="tel:+551136658550">
              +55 (11) 3665-8550
            </a>
          </li>
          <li><a class="text-[#b2b2b2] hover:text-[#ededed]" href="#">Loja virtual</a></li>
          <li><a class="text-[#b2b2b2] hover:text-[#ededed]" href="#">Quem somos</a></li>
          <li><a class="text-[#b2b2b2] hover:text-[#ededed]" href="#">Fale conosco</a></li>
          <li><a class="text-[#b2b2b2] hover:text-[#ededed]" href="#">Eventos</a></li>
          <li><a class="text-[#b2b2b2] hover:text-[#ededed]" href="#">Contato</a></li>
          <li><a class="text-[#b2b2b2] hover:text-[#ededed]" href="#">Blog</a></li>
          <li><a class="text-[#b2b2b2] hover:text-[#ededed]" href="#">Seja um parceiro</a></li>
        </ul>
      </nav>
      <div class="border-t border-[#3d3d3d]">
        <div class="flex items-center justify-between container mx-auto sm:px-6 lg:px-8 py-4">
          <div class="bg-gray-200 w-[160px] h-[57px] flex items-center justify-center">
            software.com.br
          </div>
          <nav>
            <ul class="flex gap-8 text-[#fefefe]">
              <li><a href="#">Produtos</a></li>
              <li><a href="#">Serviços</a></li>
              <li><a href="#">Fabricantes</a></li>
            </ul>
          </nav>
          <input
            type="text"
            placeholder="Buscar"
            class="w-[300px] h-[40px] rounded-full border border-[#3d3d3d] px-4 py-2"
          />
          <a
            href="#"
            class="block px-4 py-3 rounded-lg text-[#fafafa] hover:brightness-105 bg-[#ff6a00] border border-[#ff6a00] bg-gradient-to-b from-[rgba(255,255,255,0.14)] to-transparent inline-block text-sm font-semibold tracking-wider"
          >
            Solicitar orçamento
          </a>
        </div>
      </div>
    </header>
    """
  end

  defp footer(assigns) do
    ~H"""
    <footer class="container mx-auto sm:px-6 lg:px-8">
      <!-- Content goes here -->
    </footer>
    """
  end

  @doc """
  Shows the flash group with standard titles and content.

  ## Examples

      <.flash_group flash={@flash} />
  """
  attr :flash, :map, required: true, doc: "the map of flash messages"
  attr :id, :string, default: "flash-group", doc: "the optional id of flash container"

  def flash_group(assigns) do
    ~H"""
    <div id={@id} aria-live="polite">
      <.flash kind={:info} flash={@flash} />
      <.flash kind={:error} flash={@flash} />

      <.flash
        id="client-error"
        kind={:error}
        title={gettext("We can't find the internet")}
        phx-disconnected={show(".phx-client-error #client-error") |> JS.remove_attribute("hidden")}
        phx-connected={hide("#client-error") |> JS.set_attribute({"hidden", ""})}
        hidden
      >
        {gettext("Attempting to reconnect")}
        <.icon name="hero-arrow-path" class="ml-1 size-3 motion-safe:animate-spin" />
      </.flash>

      <.flash
        id="server-error"
        kind={:error}
        title={gettext("Something went wrong!")}
        phx-disconnected={show(".phx-server-error #server-error") |> JS.remove_attribute("hidden")}
        phx-connected={hide("#server-error") |> JS.set_attribute({"hidden", ""})}
        hidden
      >
        {gettext("Attempting to reconnect")}
        <.icon name="hero-arrow-path" class="ml-1 size-3 motion-safe:animate-spin" />
      </.flash>
    </div>
    """
  end
end
