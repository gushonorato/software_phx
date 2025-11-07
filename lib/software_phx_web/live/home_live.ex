defmodule SoftwarePhxWeb.HomeLive do
  use SoftwarePhxWeb, :live_view

  @slides [
    %{
      img_src:
        "https://penguinui.s3.amazonaws.com/component-assets/carousel/default-slide-1.webp",
      img_alt: "Vibrant abstract painting with swirling blue and light pink hues on a canvas.",
      title: "O maior portifólio do mercado.",
      description: "Os melhores fabricantes em um só lugar.",
      cta_url: "https://example.com",
      cta_text: "Fale conosco"
    },
    %{
      img_src:
        "https://penguinui.s3.amazonaws.com/component-assets/carousel/default-slide-2.webp",
      img_alt: "Vibrant abstract painting with swirling red, yellow, and pink hues on a canvas.",
      title: "Back end developers",
      description:
        "Because not all superheroes wear capes, some wear headphones and stare at terminal screens",
      cta_url: "https://example.com",
      cta_text: "Become a Developer"
    },
    %{
      img_src:
        "https://penguinui.s3.amazonaws.com/component-assets/carousel/default-slide-3.webp",
      img_alt: "Vibrant abstract painting with swirling blue and purple hues on a canvas.",
      title: "Full stack developers",
      description: "Where &quot;burnout&quot; is just a fancy term for &quot;Tuesday&quot;.",
      cta_url: "https://example.com",
      cta_text: "Become a Developer"
    }
  ]

  @testimonials [
    %{
      text:
        "Excelente o atendimento da Software.com.br, desde o primeiro contato até a efetivação da minha compra. Com certeza será minha referência para futuras cotações/aquisições de software.",
      name: "Alexandre Canevazzi",
      title: "Diretor, Alex Shoes"
    },
    %{
      text:
        "Indico fortemente a Software.com.br! Sempre que precisei, fui bem atendido. E Parabéns pelo novo site, muito mais dinâmico e fácil de navegar!",
      name: "Juliano Simões",
      title: "Gerente de Compras, Spazio Escritórios"
    },
    %{
      text:
        "O Pitstop foi uma aquisição importantíssima para a gráfica. O processo de compra com a Software.com.br foi muito rápido! Produto imprescindível para garantir a qualidade dos nossos serviços!",
      name: "Wilson Moreira Jr",
      title: "VP de Marketing, Gráfica Águia"
    },
    %{
      text:
        "Encontrei uma burocracia muito menor na compra de software através da Software.com.br. O processo foi ágil e eficiente, superando minhas expectativas.",
      name: "Daniel",
      title: "Gerente de TI"
    },
    %{
      text:
        "A Software.com.br facilitou muito nossa aquisição de licenças. Recomendo para qualquer empresa que precise de software de qualidade.",
      name: "Maria Silva",
      title: "Diretora de Operações"
    }
  ]

  @clients [
    %{logo: "/images/home_live/clients/bradesco-logo.png", alt: "Bradesco"},
    %{logo: "/images/home_live/clients/uninove-logo.png", alt: "Uninove"},
    %{logo: "/images/home_live/clients/usp-logo.png", alt: "USP"},
    %{logo: "/images/home_live/clients/unicamp-logo.png", alt: "Unicamp"},
    %{logo: "/images/home_live/clients/basf-logo.png", alt: "BASF"},
    %{logo: "/images/home_live/clients/cemig-logo.png", alt: "Cemig"},
    %{logo: "/images/home_live/clients/petrobras-logo.png", alt: "Petrobras"},
    %{logo: "/images/home_live/clients/vale-logo.png", alt: "Vale"},
    %{logo: "/images/home_live/clients/furnas-logo.png", alt: "Furnas"}
  ]

  @events [
    %{
      date: NaiveDateTime.local_now(),
      title: "Evento | Minitab Exchange Brasil 2025",
      description:
        "Participe do Minitab Exchange Brasil 2025, um evento exclusivo para profissionais e entusiastas da análise estatística! Conheça tendências, casos reais e as novidades do Minitab em um dia repleto de conteúdo e networking."
    },
    %{
      date: NaiveDateTime.local_now(),
      title: "Articulate 360 Brasil 2025",
      description:
        "Vem aí a segunda edição do maior encontro presencial de design instrucional do Brasil: o Articulate 360 Brasil 2025! Endereço: Avenida Paulista, 2064 – Mezanino (Auditório Edifício Paulista)"
    },
    %{
      date: NaiveDateTime.local_now(),
      title: "Visual Suite 2.0 e todas as suas soluções",
      description:
        "Em nosso próximo webinar, vamos apresentar o Visual Suite 2.0 e todas as suas funcionalidades. Descubra como explorar todo o potencial da plataforma, otimizar sua produção com o Canva e ainda garantir seu certificado de participação."
    }
  ]

  def render(assigns) do
    assigns = assign(assigns, :slides, @slides)
    assigns = assign(assigns, :testimonials, @testimonials)
    assigns = assign(assigns, :clients, @clients)
    assigns = assign(assigns, :events, @events)

    ~H"""
    <Layouts.app flash={@flash}>
      <div class="bg-gray-50">
        <.hero slides={@slides} />
        <.section_solutions />
        <.section_cases testimonials={@testimonials} clients={@clients} />
        <.section_events events={@events} />
        <.section_software_guide />
        <.section_newsletter />
      </div>
    </Layouts.app>
    """
  end

  defp hero(assigns) do
    ~H"""
    <div
      id="hero-carousel"
      phx-update="ignore"
      x-data={"carousel({ slides: #{Jason.encode!(@slides)}, intervalTime: 4000 })"}
      x-init="autoplay()"
      x-on:mouseenter="pauseAutoplay()"
      x-on:mouseleave="resumeAutoplay()"
      class="relative w-full overflow-hidden h-[550px]"
    >
      
    <!-- previous button -->
      <button
        type="button"
        class="absolute left-5 top-1/2 z-20 flex rounded-full -translate-y-1/2 items-center justify-center bg-white/40 p-2 text-neutral-900 transition hover:bg-white/60 focus-visible:outline-2 focus-visible:outline-offset-2 focus-visible:outline-black active:outline-offset-0"
        aria-label="previous slide"
        x-on:click="previous(); setAutoplayIntervalTime(autoplayIntervalTime)"
      >
        <.icon name="ri-arrow-left-s-line" class="size-5 md:size-6 pr-0.5" />
      </button>
      
    <!-- next button -->
      <button
        type="button"
        class="absolute right-5 top-1/2 z-20 flex rounded-full -translate-y-1/2 items-center justify-center bg-white/40 p-2 text-neutral-900 transition hover:bg-white/60 focus-visible:outline-2 focus-visible:outline-offset-2 focus-visible:outline-black active:outline-offset-0"
        aria-label="next slide"
        x-on:click="next(); setAutoplayIntervalTime(autoplayIntervalTime)"
      >
        <.icon name="ri-arrow-right-s-line" class="size-5 md:size-6 pl-0.5" />
      </button>
      
    <!-- Pause/Play Button -->
      <button
        type="button"
        class="absolute bottom-5 right-5 z-20 rounded-full text-neutral-200 opacity-50 transition hover:opacity-80 focus-visible:opacity-80 focus-visible:outline-2 focus-visible:outline-offset-2 focus-visible:outline-white active:outline-offset-0"
        aria-label="pause carousel"
        x-on:click="(isPaused = !isPaused), setAutoplayIntervalTime(autoplayIntervalTime)"
        x-bind:aria-pressed="isPaused"
      >
        <span x-cloak x-show="!isPaused" aria-hidden="isPaused">
          <.icon name="ri-play-circle-fill" class="size-5 md:size-6" />
        </span>
        <span x-cloak x-show="isPaused" aria-hidden="!isPaused">
          <.icon name="ri-pause-circle-fill" class="size-5 md:size-6" />
        </span>
      </button>
      
    <!-- slides -->
    <!-- Change min-h-[50svh] to your preferred height size -->
      <div class="relative min-h-[50svh] w-full h-full">
        <template x-for="(slide, index) in slides">
          <div
            x-cloak
            x-show="currentSlideIndex == index + 1"
            class="absolute inset-0 h-full"
            x-transition.opacity.duration.1000ms
          >
            <!-- Title and description -->
            <div class="lg:px-32 lg:py-14 absolute inset-0 z-10 flex flex-col items-center justify-start gap-2 bg-linear-to-t from-neutral-950/85 to-transparent px-16 py-12 text-center gap-y-8">
              <h3
                class="w-full lg:w-[80%] text-balance text-2xl lg:text-6xl font-bold text-white"
                x-text="slide.title"
                x-bind:aria-describedby="'slide' + (index + 1) + 'Description'"
              >
              </h3>
              <p
                class="lg:w-1/2 w-full text-pretty text-sm lg:text-2xl text-neutral-300"
                x-text="slide.description"
                x-bind:id="'slide' + (index + 1) + 'Description'"
              >
              </p>
              <button
                type="button"
                x-cloak
                x-show="slide.cta_url !== null"
                class="inline-block px-4 py-2 lg:px-6 lg:py-4 rounded-lg text-[#fafafa] hover:brightness-105 bg-[#ff6a00] border border-[#ff6a00] bg-gradient-to-b from-[rgba(255,255,255,0.14)] text-lg to-transparent font-semibold tracking-wider"
                x-text="slide.cta_text"
              >
              </button>
            </div>

            <img
              class="absolute w-full h-full inset-0 object-cover text-neutral-600"
              x-bind:src="slide.img_src"
              x-bind:alt="slide.img_alt"
            />
          </div>
        </template>
      </div>
      <!-- indicators -->
      <div
        class="absolute rounded-sm bottom-3 md:bottom-5 left-1/2 z-20 flex -translate-x-1/2 gap-4 md:gap-3 px-1.5 py-1 md:px-2"
        role="group"
        aria-label="slides"
      >
        <template x-for="(slide, index) in slides">
          <button
            class="size-2 rounded-full transition"
            x-on:click="(currentSlideIndex = index + 1), setAutoplayIntervalTime(autoplayIntervalTime)"
            x-bind:class="[currentSlideIndex === index + 1 ? 'bg-neutral-300' : 'bg-neutral-300/50']"
            x-bind:aria-label="'slide ' + (index + 1)"
          >
          </button>
        </template>
      </div>
    </div>
    """
  end

  defp section_solutions(assigns) do
    ~H"""
    <div class="container mx-auto sm:px-6 lg:px-8 mt-18">
      <.section_heading>
        <:badge>Além de produtos</:badge>
        <:heading>Soluções sob medida para as necessidades da sua empresa.</:heading>
        <:description>
          Soluções completas para a sua empresa que vão além de aquisição de produtos
        </:description>
      </.section_heading>
    </div>
    """
  end

  defp section_cases(assigns) do
    ~H"""
    <div class="container mx-auto sm:px-6 lg:px-8 mt-18">
      <.section_testimonials testimonials={@testimonials} />
      <.section_clients clients={@clients} />
    </div>
    """
  end

  defp section_testimonials(assigns) do
    ~H"""
    <.section_heading>
      <:badge>{gettext("Cases reais")}</:badge>
      <:heading>{gettext("Histórias reais de sucesso impulsionadas por nós")}</:heading>
      <:description>
        {gettext(
          "Descubra ajudamos empresas a superar desafios, otimizar processos e alcançar resultados excepcionais."
        )}
      </:description>
    </.section_heading>

    <div
      id="testimonials-carousel"
      class="swiper testimonials-swiper mt-12"
      phx-hook=".SwiperTestimonials"
      phx-update="ignore"
    >
      <div class="swiper-wrapper">
        <%= for testimonial <- @testimonials do %>
          <div class="swiper-slide">
            <div class="bg-white rounded-lg border border-gray-200 shadow p-6 md:p-8 h-full flex flex-col">
              <p class="text-gray-500 text-sm mb-6 flex-grow">
                {testimonial.text}
              </p>
              <div>
                <p class="font-semibold text-gray-900 text-sm mb-1">
                  {testimonial.name}
                </p>
                <p class="text-gray-500 text-sm">
                  {testimonial.title}
                </p>
              </div>
            </div>
          </div>
        <% end %>
      </div>
      <div class="swiper-pagination mt-8"></div>
    </div>

    <script :type={Phoenix.LiveView.ColocatedHook} name=".SwiperTestimonials">
      import Swiper from "swiper"
      import { Pagination, Autoplay } from "swiper/modules"

      export default {
        mounted() {
          this.swiper = new Swiper(this.el, {
            modules: [Pagination, Autoplay],
            slidesPerView: 1.2,
            slidesPerGroup: 1,
            spaceBetween: 24,
            centeredSlides: false,
            autoplay: {
              delay: 4000,
              disableOnInteraction: false,
              pauseOnMouseEnter: true
            },
            pagination: {
              el: this.el.querySelector(".swiper-pagination"),
              clickable: true
            },
            breakpoints: {
              640: {
                slidesPerView: 2.2,
                slidesPerGroup: 1,
                spaceBetween: 24
              },
              1024: {
                slidesPerView: 3.2,
                slidesPerGroup: 1,
                spaceBetween: 32
              }
            }
          })
        },
        updated() {
          if (this.swiper) {
            this.swiper.update()
          }
        },
        destroyed() {
          if (this.swiper) {
            this.swiper.destroy(true, true)
          }
        }
      }
    </script>
    """
  end

  defp section_clients(assigns) do
    ~H"""
    <div class="mt-18">
      <h2 class="text-center text-xl md:text-2xl font-semibold text-neutral-800 mb-8">
        Simplificando processos para mais de 5.000 empresas
      </h2>

      <div
        id="clients-carousel"
        class="swiper clients-swiper"
        phx-hook=".SwiperClients"
        phx-update="ignore"
      >
        <div class="swiper-wrapper">
          <%= for client <- @clients do %>
            <div class="swiper-slide">
              <div class="flex items-center justify-center h-12 px-4">
                <img
                  src={client.logo}
                  alt={client.alt}
                  class="max-h-12 w-auto object-contain grayscale hover:grayscale-0 transition-all duration-300 opacity-70 hover:opacity-100"
                />
              </div>
            </div>
          <% end %>
        </div>
        <div class="swiper-pagination mt-8"></div>
      </div>

      <script :type={Phoenix.LiveView.ColocatedHook} name=".SwiperClients">
        import Swiper from "swiper"
        import { Pagination, Autoplay } from "swiper/modules"

        export default {
          mounted() {
            this.swiper = new Swiper(this.el, {
              modules: [Pagination, Autoplay],
              slidesPerView: 1,
              slidesPerGroup: 1,
              spaceBetween: 24,
              centeredSlides: false,
              autoplay: {
                delay: 5000,
                disableOnInteraction: false,
                pauseOnMouseEnter: true
              },
              pagination: {
                el: this.el.querySelector(".swiper-pagination"),
                clickable: true
              },
              breakpoints: {
                640: {
                  slidesPerView: 3,
                  slidesPerGroup: 1,
                  spaceBetween: 32
                },
                1024: {
                  slidesPerView: 5,
                  slidesPerGroup: 1,
                  spaceBetween: 40
                }
              }
            })
          },
          updated() {
            if (this.swiper) {
              this.swiper.update()
            }
          },
          destroyed() {
            if (this.swiper) {
              this.swiper.destroy(true, true)
            }
          }
        }
      </script>
    </div>
    """
  end

  defp section_events(assigns) do
    ~H"""
    <div class="container mx-auto px-4 sm:px-6 lg:px-8 mt-18">
      <.section_heading>
        <:badge>{gettext("Acompanhe nossas atividades")}</:badge>
        <:heading>{gettext("Eventos")}</:heading>
        <:description>
          {gettext(
            "AcomAcompanhe nossas palestras, workshops e feiras, e descubra como estamos contribuindo para o setor e se conectando com nossos clientes e parceiros."
          )}
        </:description>
      </.section_heading>
      <div class="grid grid-cols-1 md:grid-cols-2 lg:grid-cols-3 gap-4 mt-12">
        <%= for event <- @events do %>
          <.event_card event={event} />
        <% end %>
      </div>
    </div>
    """
  end

  defp event_card(assigns) do
    ~H"""
    <article class="group flex rounded-lg shadow flex-col overflow-hidden border border-neutral-300 bg-neutral-50 text-neutral-600">
      <div class="h-44 md:h-64 overflow-hidden">
        <img
          src="https://penguinui.s3.amazonaws.com/component-assets/card-img-1.webp"
          class="object-cover transition duration-700 ease-out group-hover:scale-105"
          alt="a penguin robot talking with a human"
        />
      </div>

      <div class="flex flex-col gap-4 p-6 flex-1">
        <span class="text-sm font-medium text-brand flex items-center gap-2">
          <.icon name="ri-calendar-2-fill" class="size-4" /> {@event.date}
        </span>
        <h3
          class="text-balance text font-medium text-neutral-900"
          aria-describedby="featureDescription"
        >
          {@event.title}
        </h3>
        <p id="featureDescription" class="text-pretty text-sm text-neutral-500">
          {@event.description}
        </p>
      </div>
      <div class="pb-6 px-6 flex-none flex items-start">
        <a
          href="#"
          class="flex items-center gap-2 justify-center whitespace-nowrap bg-transparent rounded text-brand border border-brand px-4 py-2 text-sm font-medium tracking-wide transition hover:opacity-75 text-center focus-visible:outline-2 focus-visible:outline-offset-2 focus-visible:outline-brand active:opacity-100 active:outline-offset-0 disabled:opacity-75 disabled:cursor-not-allowed"
        >
          {gettext("Saber mais")} <.icon name="ri-arrow-right-up-long-line" class="size-4" />
        </a>
      </div>
    </article>
    """
  end

  slot :badge, doc: "Badge content (optional)"
  slot :heading, required: true, doc: "Main heading content"
  slot :description, required: true, doc: "Description content"

  defp section_heading(assigns) do
    ~H"""
    <div class="flex flex-col items-center gap-6 text-center max-w-xl mx-auto">
      <.black_badge :if={@badge != []}>
        {render_slot(@badge)}
      </.black_badge>

      <%!-- Main heading in orange --%>
      <h2 class="text-xl md:text-2xl lg:text-3xl font-medium text-brand leading-tight">
        {render_slot(@heading)}
      </h2>

      <%!-- Description paragraph in dark gray --%>
      <p class="text-base md:text-lg text-neutral-500 max-w-2xl">
        {render_slot(@description)}
      </p>
    </div>
    """
  end

  slot :inner_block, required: true, doc: "Badge text content"

  defp black_badge(assigns) do
    ~H"""
    <div class="inline-flex items-center gap-2 rounded-full bg-gradient-to-b from-gray-700 to-gray-900 px-4 py-0.5">
      <span class="h-2 w-2 rounded-full bg-brand"></span>
      <span class="text-sm font-medium text-white">
        {render_slot(@inner_block)}
      </span>
    </div>
    """
  end

  attr :form, :any, required: true, doc: "Newsletter form"

  defp section_newsletter(assigns) do
    ~H"""
    <div class="container mx-auto px-4 sm:px-6 lg:px-8 mt-18 mb-18">
      <div class="relative overflow-hidden rounded-2xl bg-[#222222] flex flex-col lg:flex-row bg-[url(/images/home_live/newsletter.png)] bg-cover bg-right-top">
        <%!-- Left Section - Content and Form --%>
        <div class="flex-1 p-8 lg:p-10 xl:p-12 relative z-10">
          <div class="flex flex-col gap-6 max-w-2xl">
            <%!-- Badge --%>
            <div class="inline-flex items-center gap-2 rounded-full bg-white border border-gray-200 px-4 py-0.5 w-fit">
              <span class="h-2 w-2 rounded-full bg-brand"></span>
              <span class="text-sm font-medium text-gray-900">Software.com.br</span>
            </div>

            <%!-- Title --%>
            <h2 class="text-xl lg:text-2xl xl:text-3xl font-medium text-white tracking-wider">
              Fique Atualizado com a Software.com.br
            </h2>

            <%!-- Description --%>
            <p class="text-base lg:text-lg text-gray-300 leading-relaxed">
              Inscreva-se na nossa newsletter e seja o primeiro a aproveitar tudo o que temos a oferecer!
            </p>

            <div class="flex flex-col sm:flex-row gap-2">
              <div class="flex-1">
                <input
                  type="text"
                  id="newsletter-email"
                  label="Seu melhor e-mail"
                  placeholder="Exemplo@email.com"
                  class="w-full px-3 py-2 sm:px-4 sm:py-3 rounded-lg bg-white text-gray-900 placeholder-gray-400 border-0 focus:ring-2 focus:ring-brand focus:outline-none text-lg shadow-sm"
                  error_class="border-red-500 focus:border-red-500 focus:ring-red-500"
                />
              </div>
              <div class="flex items-center sm:items-start">
                <button
                  type="submit"
                  class="flex items-center gap-2 px-3 py-2 sm:px-4 sm:py-3 rounded-lg text-[#fafafa] hover:brightness-105 bg-[#ff6a00] border border-[#ff6a00] bg-gradient-to-b from-[rgba(255,255,255,0.14)] text-lg to-transparent font-semibold tracking-wider"
                >
                  <span>Enviar</span>
                  <.icon name="ri-arrow-right-line" class="size-5" />
                </button>
              </div>
            </div>
          </div>
        </div>

        <%!-- Right Section - Decorative Graphic --%>
        <div class="lg:w-1/3 xl:w-2/5 relative overflow-hidden">
          <div class="absolute inset-0 newsletter-sunburst"></div>
        </div>
      </div>
    </div>
    """
  end

  attr :poster_image, :string, default: "/images/software_guide/poster-2025.jpg"

  defp section_software_guide(assigns) do
    ~H"""
    <div class="container mx-auto px-4 sm:px-6 lg:px-8 mt-18">
      <div class="bg-white rounded-xl shadow border border-gray-200 overflow-hidden flex flex-col-reverse sm:flex-col lg:flex-row">
        <%!-- Left Section - Content --%>
        <div class="flex-1 p-8 lg:p-10 xl:p-12 flex flex-col">
          <div class="flex flex-col gap-4 items-start">
            <.black_badge>Nosso guia</.black_badge>

            <%!-- Main Heading --%>
            <h2 class="lg:text-3xl font-medium text-gray-900 leading-tight">
              Conheça o guia Software.com.br 2025
            </h2>

            <%!-- Subtitle --%>
            <p class=" text-gray-500 leading-relaxed">
              {gettext("Os melhores softwares para todos os segmentos do mercado")}
            </p>

            <%!-- Manufacturers Count --%>
            <p class="text-lg lg:text-xl text-gray-500 mt-4">
              {gettext("Mais de 10.000 Fabricantes")}
            </p>

            <%!-- Divider --%>
            <div class="w-full h-px bg-gray-200 my-1"></div>

            <%!-- AI Paragraphs --%>
            <p class="text-lg text-gray-900 leading-relaxed">
              {gettext(
                "Como a inteligência artificial tem feito parte das mais diversas soluções em nosso dia a dia."
              )}
            </p>

            <p class="text-gray-500 leading-relaxed">
              {gettext(
                "Saiba como as soluções tecnológicas mais recentes promovem a inovação e modernizam o ambiente de trabalho."
              )}
            </p>

            <%!-- E-book Button --%>
            <a
              href="https://drive.google.com/file/d/1FKvUrqUZejSZ8GVDYnOO4Jkd2pTLF1r0/view?usp=drive_link"
              target="_blank"
              class="inline-flex items-center gap-2 px-5 py-2.5 rounded-lg border-1 border-brand bg-white text-brand font-semibold text-sm lg:text-base hover:bg-brand hover:text-white transition-colors duration-200 w-fit mt-2"
            >
              <span>Abrir e-book</span>
              <.icon name="ri-arrow-right-up-long-line" class="size-4" />
            </a>

            <%!-- Social Media Section --%>
            <div class="flex flex-col gap-3 mt-6">
              <p class="text-sm lg:text-base text-gray-900 font-medium">
                Confira nossas redes sociais
              </p>

              <div class="flex items-center gap-4 text-brand">
                <a href="https://www.facebook.com/Software.com.br.1" target="_blank">
                  <.icon name="ri-facebook-circle-fill" class="size-8" />
                </a>
                <a href="https://www.instagram.com/software.com.br/" target="_blank">
                  <.icon name="ri-instagram-fill" class="size-8" />
                </a>
                <a href="https://www.linkedin.com/company/software-tecnologia/" target="_blank">
                  <.icon name="ri-linkedin-box-fill" class="size-8" />
                </a>
              </div>
            </div>
          </div>
        </div>

        <%!-- Right Section - Poster Image --%>
        <div class="lg:w-1/2 xl:w-1/3 flex-shrink-0 lg:min-h-[500px]">
          <a
            href="https://drive.google.com/file/d/1FKvUrqUZejSZ8GVDYnOO4Jkd2pTLF1r0/view?usp=drive_link"
            target="_blank"
          >
            <img
              src={~p"/images/home_live/capa.jpg"}
              alt="Guia SOFTWARE 2025 - 14ª edição"
              class="w-full h-full min-h-[400px] lg:min-h-[500px] object-cover"
            />
          </a>
        </div>
      </div>
    </div>
    """
  end
end
