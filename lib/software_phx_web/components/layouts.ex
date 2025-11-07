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
    {render_slot(@inner_block)}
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
          <.logo />
          <nav>
            <ul class="flex gap-8 text-[#fefefe]">
              <li>
                <a href="#" class="flex items-center gap-2">
                  Produtos <.icon name="ri-arrow-down-s-line" class="size-5" />
                </a>
              </li>
              <li>
                <a href="#" class="flex items-center gap-2">
                  Serviços <.icon name="ri-arrow-down-s-line" class="size-5" />
                </a>
              </li>
              <li>
                <a href="#" class="flex items-center gap-2">
                  Fabricantes <.icon name="ri-arrow-down-s-line" class="size-5" />
                </a>
              </li>
            </ul>
          </nav>
          <div class="relative flex w-full max-w-xs flex-col gap-1 text-[#271102]">
            <.icon
              name="ri-search-line"
              class="absolute left-2.5 top-1/2 size-5 -translate-y-1/2 text-[#ff6a00]"
            />
            <input
              type="search"
              class="w-full rounded-full border border-neutral-300 bg-neutral-50 py-3 pl-10 pr-2 text-sm focus-visible:outline-2 focus-visible:outline-offset-2 focus-visible:outline-[#ff6a00]"
              name="search"
              placeholder={gettext("Pesquise o software, produto ou serviço...")}
              aria-label="search"
              autocomplete="off"
            />
          </div>

          <a
            href="#"
            class="block px-4 py-3 rounded-lg text-[#fafafa] hover:brightness-105 bg-[#ff6a00] border border-[#ff6a00] bg-gradient-to-b from-[rgba(255,255,255,0.14)] to-transparent inline-block text-sm font-semibold tracking-wider"
          >
            {gettext("Solicitar orçamento")}
          </a>
        </div>
      </div>
    </header>
    """
  end

  defp footer(assigns) do
    ~H"""
    <footer class="bg-[#1F1F1F] text-white">
      <div class="container mx-auto sm:px-6 lg:px-8 py-12">
        <%!-- Main Footer Columns --%>
        <div class="grid grid-cols-1 md:grid-cols-2 lg:grid-cols-4 gap-8 mb-12">
          <%!-- Produtos Column --%>
          <div>
            <h2 class="text-brand mb-4">{gettext("Produtos")}</h2>
            <ul class="space-y-2 text-sm text-[#b2b2b2]">
              <li>
                <a href="#" class="hover:text-white transition-colors">
                  {gettext("Análise de Dados")}
                </a>
              </li>
              <li>
                <a href="#" class="hover:text-white transition-colors">
                  {gettext("Backup e Recovery")}
                </a>
              </li>
              <li>
                <a href="#" class="hover:text-white transition-colors">{gettext("Cibersegurança")}</a>
              </li>
              <li>
                <a href="#" class="hover:text-white transition-colors">{gettext("DevOps")}</a>
              </li>
              <li>
                <a href="#" class="hover:text-white transition-colors">
                  {gettext("Gestão de Documentos")}
                </a>
              </li>
              <li>
                <a href="#" class="hover:text-white transition-colors">{gettext("Mac")}</a>
              </li>
              <li>
                <a href="#" class="hover:text-white transition-colors">{gettext("Planejamento")}</a>
              </li>
              <li>
                <a href="#" class="hover:text-white transition-colors">
                  {gettext("Rede e Monitoramento")}
                </a>
              </li>
              <li>
                <a href="#" class="hover:text-white transition-colors">{gettext("UX")}</a>
              </li>
              <li>
                <a href="#" class="hover:text-white transition-colors">
                  {gettext("Arquitetura e Engenharia")}
                </a>
              </li>
              <li>
                <a href="#" class="hover:text-white transition-colors">
                  {gettext("Banco de Dados e Virtualização")}
                </a>
              </li>
              <li>
                <a href="#" class="hover:text-white transition-colors">
                  {gettext("Componentes de Programação")}
                </a>
              </li>
              <li>
                <a href="#" class="hover:text-white transition-colors">
                  {gettext("Gerenciamento de Projetos e Colaboração")}
                </a>
              </li>
              <li>
                <a href="#" class="hover:text-white transition-colors">
                  {gettext("Inteligência Artificial")}
                </a>
              </li>
              <li>
                <a href="#" class="hover:text-white transition-colors">{gettext("Multimídia")}</a>
              </li>
              <li>
                <a href="#" class="hover:text-white transition-colors">{gettext("Produtividade")}</a>
              </li>
              <li>
                <a href="#" class="hover:text-white transition-colors">{gettext("Utilitários")}</a>
              </li>
            </ul>
          </div>

          <%!-- Serviços Column --%>
          <div>
            <h2 class="text-brand mb-4">{gettext("Serviços")}</h2>
            <ul class="space-y-2 text-sm text-[#b2b2b2]">
              <li>
                <a href="#" class="hover:text-white transition-colors">
                  {gettext("Licenciamento de software e contrato guarda-chuva")}
                </a>
              </li>
              <li>
                <a href="#" class="hover:text-white transition-colors">
                  {gettext("Gestão de Projetos e ITSM")}
                </a>
              </li>
              <li>
                <a href="#" class="hover:text-white transition-colors">{gettext("DevSecOps")}</a>
              </li>
              <li>
                <a href="#" class="hover:text-white transition-colors">
                  {gettext("Análise de Dados")}
                </a>
              </li>
              <li>
                <a href="#" class="hover:text-white transition-colors">
                  {gettext("Infraestrutura e Cybersegurança")}
                </a>
              </li>
              <li>
                <a href="#" class="hover:text-white transition-colors">{gettext("Autoria e LMS")}</a>
              </li>
              <li>
                <a href="#" class="hover:text-white transition-colors">
                  {gettext("Desenvolvimento low code, soluções e integrações via APIs")}
                </a>
              </li>
              <li>
                <a href="#" class="hover:text-white transition-colors">
                  {gettext("Colaboração & Design")}
                </a>
              </li>
              <li>
                <a href="#" class="hover:text-white transition-colors">
                  {gettext("Engenharia & GIS")}
                </a>
              </li>
            </ul>
          </div>

          <%!-- Navegação Column --%>
          <div>
            <h2 class="text-brand mb-4">{gettext("Navegação")}</h2>
            <ul class="space-y-2 text-sm text-[#b2b2b2]">
              <li>
                <a href="#" class="hover:text-white transition-colors">{gettext("Home")}</a>
              </li>
              <li>
                <a href="#" class="hover:text-white transition-colors">{gettext("Quem somos")}</a>
              </li>
              <li>
                <a href="#" class="hover:text-white transition-colors">{gettext("Blog")}</a>
              </li>
              <li>
                <a href="#" class="hover:text-white transition-colors">
                  {gettext("Seja um parceiro")}
                </a>
              </li>
              <li>
                <a href="#" class="hover:text-white transition-colors">
                  {gettext("Seja uma revenda")}
                </a>
              </li>
              <li>
                <a href="#" class="hover:text-white transition-colors">
                  {gettext("Faça um orçamento")}
                </a>
              </li>
              <li>
                <a href="#" class="hover:text-white transition-colors">{gettext("Fale conosco")}</a>
              </li>
              <li>
                <a href="#" class="hover:text-white transition-colors">{gettext("Contato")}</a>
              </li>
              <li>
                <a href="#" class="hover:text-white transition-colors">{gettext("Eventos")}</a>
              </li>
              <li>
                <a href="#" class="hover:text-white transition-colors">{gettext("Fabricantes")}</a>
              </li>
              <li>
                <a href="#" class="hover:text-white transition-colors">
                  {gettext("Cases de sucesso")}
                </a>
              </li>
              <li>
                <a href="#" class="hover:text-white transition-colors">{gettext("Imprensa")}</a>
              </li>
              <li>
                <a href="#" class="hover:text-white transition-colors">
                  {gettext("Ética e Compliance")}
                </a>
              </li>
            </ul>
          </div>

          <%!-- Termos e políticas Column --%>
          <div>
            <h2 class="text-brand mb-4">{gettext("Termos e políticas")}</h2>
            <ul class="space-y-2 text-sm text-[#b2b2b2]">
              <li>
                <a href="#" class="hover:text-white transition-colors">{gettext("Termos de uso")}</a>
              </li>
              <li>
                <a href="#" class="hover:text-white transition-colors">
                  {gettext("Política de privacidade")}
                </a>
              </li>
              <li>
                <a href="#" class="hover:text-white transition-colors">
                  {gettext("Trocas e devoluções")}
                </a>
              </li>
              <li>
                <a href="#" class="hover:text-white transition-colors">{gettext("Corporativo")}</a>
              </li>
              <li>
                <a href="#" class="hover:text-white transition-colors">
                  {gettext("Órgãos públicos")}
                </a>
              </li>
              <li>
                <a href="#" class="hover:text-white transition-colors">
                  {gettext("Instituições de ensino")}
                </a>
              </li>
              <li>
                <a href="#" class="hover:text-white transition-colors">{gettext("Revendas")}</a>
              </li>
            </ul>
          </div>
        </div>

        <%!-- Divider --%>
        <div class="border-t border-[#666] my-8"></div>

        <%!-- Contact Information Section --%>
        <div class="grid grid-cols-1 md:grid-cols-2 lg:grid-cols-4 gap-8 mb-8">
          <%!-- Contato --%>
          <div>
            <h2 class="text-brand mb-4">{gettext("Contato")}</h2>
            <div class="space-y-4">
              <div class="flex items-start gap-3">
                <div class="text-gray-400 mt-1">
                  <.icon name="ri-phone-line" class="size-5" />
                </div>
                <a
                  href="tel:+551136658550"
                  class="text-sm text-[#b2b2b2] hover:text-white transition-colors"
                >
                  +55 (11) 3665-8550
                </a>
              </div>
              <div class="flex items-start gap-3">
                <div class="text-gray-400 mt-1">
                  <.icon name="ri-mail-line" class="size-5" />
                </div>
                <a
                  href="mailto:contato@software.com.br"
                  class="text-sm text-[#b2b2b2] hover:text-white transition-colors"
                >
                  contato@software.com.br
                </a>
              </div>
            </div>
          </div>

          <%!-- Horário de atendimento --%>
          <div>
            <h2 class="text-brand mb-4">{gettext("Horário de atendimento")}</h2>
            <div class="flex items-start gap-3">
              <div class="text-gray-400 mt-1">
                <.icon name="ri-time-line" class="size-5" />
              </div>
              <p class="text-sm text-[#b2b2b2]">
                {gettext("Segunda à Sexta-feira das")}<br /> 08:00 {gettext("às")} 19:00
              </p>
            </div>
          </div>

          <%!-- Endereço --%>
          <div>
            <h2 class="text-brand mb-4">{gettext("Endereço")}</h2>
            <div class="flex items-start gap-3">
              <div class="text-gray-400 mt-1">
                <.icon name="ri-map-pin-line" class="size-5" />
              </div>
              <p class="text-sm text-[#b2b2b2]">
                {gettext("Avenida Paulista, 2064 - 7º Andar - Bloco B -")}
                {gettext("Bela Vista - São Paulo/SP - CEP 01310-928")}
              </p>
            </div>
          </div>

          <%!-- Certifications --%>
          <div class="flex items-center gap-2">
            <img
              src={~p"/images/abes.png"}
              alt="Certificado ABES"
              class="h-20 w-auto"
            />
            <img
              src={~p"/images/duns.png"}
              alt="Certificado Dun & Bradstreet"
              class="h-20 w-auto"
            />
          </div>
        </div>

        <%!-- Divider --%>
        <div class="border-t border-[#666] my-8"></div>

        <%!-- Bottom Section --%>
        <div class="flex flex-col md:flex-row items-center justify-between gap-4">
          <div class="flex items-center gap-2">
            <.logo />
          </div>
          <p class="text-sm text-[#b2b2b2] text-center md:text-left">
            {gettext(
              "Copyright © Software.com.br Tecnologia e Consultoria Ltda 2007-2025 – Todos os direitos reservados. CNPJ: 09.240.519/0001-11"
            )}
          </p>
        </div>
      </div>
    </footer>
    """
  end

  defp logo(assigns) do
    ~H"""
    <img src={~p"/images/logo-software.png"} alt="Logo software.com.br" class="w-[180px] h-[64px]" />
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
