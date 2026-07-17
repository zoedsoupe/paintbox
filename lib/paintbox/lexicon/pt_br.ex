defmodule Paintbox.Lexicon.PtBr do
  @moduledoc """
  Curated PT-BR lexicon.

  LEXICON AUTHORING RULES (PT-BR, gender-neutral by construction)

  1. SUBJECTS are complete, internally-agreed noun phrases. Grammatical
     gender lives INSIDE the entry and never leaks out.
       OK:  "uma raposa sonolenta"
       OK:  "um bule de porcelana lascado"
       OK:  "duas xicaras esquecidas"        (plural is fine too)

  2. ACTIONS are gerund phrases. Gerunds agree with nothing.
       OK:  "dormindo sob folhas de outono"
       OK:  "flutuando em uma poca de luz"
       OUT: "enrolada sob folhas de outono"  (participle, agrees)
       OUT: "sentado na chuva"               (participle, agrees)

  3. SETTINGS are prepositional/adverbial phrases. Articles inside them
     refer to their own nouns, which is fine - agreement is contained.
       OK:  "perto de uma janela chuvosa"
       OK:  "sob a luz de um abajur antigo"
       OUT: "sozinha na varanda"             (adjective, agrees)

  4. MOODS are prepositional/noun phrases, NEVER bare adjectives -
     most PT adjectives inflect and you will not remember which do not.
       OK:  "com luz suave de fim de tarde"
       OK:  "em clima de domingo preguicoso"
       OUT: "serena"  OUT: "aconchegante"    (banned as a class)

  5. MEDIA are noun phrases naming the technique.
       OK:  "aquarela"
       OK:  "guache, tracos soltos"

  Test: any subject must be able to precede any compatible action/
  setting/mood with no change to either string.

  (The rules above are ASCII on purpose; the actual data strings use
  proper accents - "poça", "xícaras", "traços".)
  """

  @behaviour Paintbox.Lexicon

  @categories [:animals, :landscapes, :objects, :clothes, :food, :plants, :fantasy]

  @subjects [
    # animals
    %{
      id: :sleepy_fox,
      text: "uma raposa sonolenta",
      category: :animals,
      traits: [:animate, :cozy, :small],
      weight: 2
    },
    %{
      id: :round_cat,
      text: "um gato redondo e felpudo",
      category: :animals,
      traits: [:animate, :cozy, :small],
      weight: 2
    },
    %{
      id: :striped_snail,
      text: "um caracol de conchinha listrada",
      category: :animals,
      traits: [:animate, :small],
      weight: 1
    },
    %{
      id: :gentle_whale,
      text: "uma baleia antiga e gentil",
      category: :animals,
      traits: [:animate, :vast],
      weight: 1
    },
    %{
      id: :golden_bees,
      text: "duas abelhas de patinhas douradas",
      category: :animals,
      traits: [:animate, :small],
      weight: 1
    },
    %{
      id: :duck_parade,
      text: "uma família de patos em fila",
      category: :animals,
      traits: [:animate, :cozy, :small],
      weight: 1
    },

    # landscapes
    %{
      id: :misty_valley,
      text: "um vale coberto de névoa da manhã",
      category: :landscapes,
      traits: [:inanimate, :vast],
      weight: 2
    },
    %{
      id: :lavender_field,
      text: "um campo de lavanda ao entardecer",
      category: :landscapes,
      traits: [:inanimate, :vast],
      weight: 2
    },
    %{
      id: :quiet_cove,
      text: "uma enseada quieta de águas verdes",
      category: :landscapes,
      traits: [:inanimate, :vast],
      weight: 1
    },
    %{
      id: :snowy_village,
      text: "um vilarejo coberto de neve fofa",
      category: :landscapes,
      traits: [:inanimate, :vast, :cozy],
      weight: 1
    },
    %{
      id: :starry_hill,
      text: "uma colina sob um céu cheio de estrelas",
      category: :landscapes,
      traits: [:inanimate, :vast],
      weight: 1
    },

    # objects
    %{
      id: :chipped_teapot,
      text: "um bule de porcelana lascado",
      category: :objects,
      traits: [:inanimate, :cozy, :small],
      weight: 1
    },
    %{
      id: :forgotten_cups,
      text: "duas xícaras esquecidas na mesa",
      category: :objects,
      traits: [:inanimate, :cozy, :small],
      weight: 1
    },
    %{
      id: :paper_boat,
      text: "um barquinho de papel dobrado",
      category: :objects,
      traits: [:inanimate, :small],
      weight: 1
    },
    %{
      id: :old_radio,
      text: "um rádio antigo de botões dourados",
      category: :objects,
      traits: [:inanimate, :cozy, :small],
      weight: 1
    },
    %{
      id: :yellow_umbrella,
      text: "um guarda-chuva amarelo meio torto",
      category: :objects,
      traits: [:inanimate, :small],
      weight: 1
    },

    # clothes
    %{
      id: :butter_sweater,
      text: "um suéter de lã cor de manteiga",
      category: :clothes,
      traits: [:inanimate, :wearable, :cozy],
      weight: 2
    },
    %{
      id: :dotted_scarf,
      text: "um lenço de bolinhas vermelhas",
      category: :clothes,
      traits: [:inanimate, :wearable, :small],
      weight: 1
    },
    %{
      id: :rain_boots,
      text: "um par de botas de chuva amarelas",
      category: :clothes,
      traits: [:inanimate, :wearable, :small],
      weight: 1
    },
    %{
      id: :straw_hat,
      text: "um chapéu de palha com fita azul",
      category: :clothes,
      traits: [:inanimate, :wearable, :small],
      weight: 1
    },

    # food
    %{
      id: :strawberry_cake,
      text: "um bolo de morango com uma fatia faltando",
      category: :food,
      traits: [:inanimate, :edible, :cozy, :small],
      weight: 2
    },
    %{
      id: :warm_bread,
      text: "um pãozinho de casquinha dourada",
      category: :food,
      traits: [:inanimate, :edible, :cozy, :small],
      weight: 1
    },
    %{
      id: :jam_jars,
      text: "três potes de geleia coloridos",
      category: :food,
      traits: [:inanimate, :edible, :small],
      weight: 1
    },
    %{
      id: :hot_cocoa,
      text: "uma caneca de chocolate quente fumegante",
      category: :food,
      traits: [:inanimate, :edible, :cozy, :small],
      weight: 2
    },
    %{
      id: :watermelon_slice,
      text: "uma fatia de melancia bem vermelha",
      category: :food,
      traits: [:inanimate, :edible, :small],
      weight: 1
    },

    # plants
    %{
      id: :overflowing_fern,
      text: "uma samambaia transbordando do vaso",
      category: :plants,
      traits: [:inanimate, :cozy, :small],
      weight: 1
    },
    %{
      id: :sunflower_pair,
      text: "dois girassóis virados um para o outro",
      category: :plants,
      traits: [:inanimate, :small],
      weight: 1
    },
    %{
      id: :mossy_stone,
      text: "uma pedra coberta de musgo macio",
      category: :plants,
      traits: [:inanimate, :small],
      weight: 1
    },
    %{
      id: :cherry_branch,
      text: "um galho de cerejeira em flor",
      category: :plants,
      traits: [:inanimate, :small],
      weight: 2
    },
    %{
      id: :tiny_cactus,
      text: "um cactinho em um vaso de bolinhas",
      category: :plants,
      traits: [:inanimate, :cozy, :small],
      weight: 1
    },

    # fantasy
    %{
      id: :teacup_dragon,
      text: "um dragãozinho enroscado em uma xícara",
      category: :fantasy,
      traits: [:animate, :magical, :cozy, :small],
      weight: 2
    },
    %{
      id: :cloud_castle,
      text: "um castelo flutuando entre nuvens cor-de-rosa",
      category: :fantasy,
      traits: [:inanimate, :magical, :vast],
      weight: 2
    },
    %{
      id: :mushroom_house,
      text: "uma casinha de cogumelo com janelas redondas",
      category: :fantasy,
      traits: [:inanimate, :magical, :cozy, :small],
      weight: 1
    },
    %{
      id: :star_fisher,
      text: "uma pessoinha pescando estrelas na beira da lua",
      category: :fantasy,
      traits: [:animate, :magical, :small],
      weight: 1
    },
    %{
      id: :shy_ghost,
      text: "um fantasminha tímido de bochechas rosadas",
      category: :fantasy,
      traits: [:animate, :magical, :cozy, :small],
      weight: 1
    }
  ]

  @actions [
    %{
      id: :sleeping_leaves,
      text: "dormindo sob folhas de outono",
      requires: [:animate],
      weight: 2
    },
    %{id: :floating_light, text: "flutuando em uma poça de luz", requires: [:animate], weight: 1},
    %{id: :chasing_petals, text: "perseguindo pétalas ao vento", requires: [:animate], weight: 1},
    %{id: :sun_nap, text: "cochilando em um raio de sol", requires: [:animate, :cozy], weight: 2},
    %{
      id: :watching_rain,
      text: "observando a chuva pela janela",
      requires: [:animate],
      weight: 2
    },
    %{
      id: :balancing_teacups,
      text: "equilibrando uma pilha de xícaras",
      requires: [:animate],
      weight: 1
    },
    %{
      id: :sipping_tea,
      text: "tomando chá de camomila bem devagar",
      requires: [:animate],
      weight: 1
    },
    %{
      id: :counting_stars,
      text: "contando estrelas antes de dormir",
      requires: [:animate],
      weight: 1
    },
    %{
      id: :hugging_star,
      text: "abraçando uma estrela cadente",
      requires: [:animate, :magical],
      weight: 1
    },
    %{
      id: :baking_cookies,
      text: "assando biscoitos em um forno a lenha",
      requires: [:animate, :cozy],
      weight: 1
    },
    %{
      id: :leaf_sailing,
      text: "navegando em uma folha de outono",
      requires: [:animate, :small],
      weight: 1
    },
    %{
      id: :collecting_shells,
      text: "colecionando conchas do mar",
      requires: [:animate],
      weight: 1
    },
    %{id: :rain_dancing, text: "dançando na chuva de verão", requires: [:animate], weight: 1},
    %{
      id: :soap_bubbles,
      text: "fazendo bolhas de sabão enormes",
      requires: [:animate],
      weight: 1
    },
    %{id: :flowery_book, text: "lendo um livro de capa florida", requires: [:animate], weight: 1}
  ]

  @settings [
    %{id: :rainy_window, text: "perto de uma janela chuvosa", requires: [], weight: 2},
    %{id: :lamp_glow, text: "sob a luz de um abajur antigo", requires: [:small], weight: 2},
    %{id: :dew_garden, text: "em um jardim molhado de orvalho", requires: [], weight: 1},
    %{id: :early_kitchen, text: "em uma cozinha de manhã cedinho", requires: [:small], weight: 1},
    %{
      id: :dusty_bookshop,
      text: "dentro de uma livraria empoeirada",
      requires: [:small],
      weight: 1
    },
    %{
      id: :high_windowsill,
      text: "no parapeito de uma janela alta",
      requires: [:small],
      weight: 1
    },
    %{id: :wildflower_meadow, text: "entre flores silvestres altas", requires: [], weight: 1},
    %{id: :moonlit_lake, text: "à beira de um lago enluarado", requires: [], weight: 1},
    %{id: :patchwork_quilt, text: "sob uma coberta de retalhos", requires: [:small], weight: 1},
    %{id: :autumn_park, text: "em um parque forrado de folhas secas", requires: [], weight: 1},
    %{id: :calm_sea, text: "diante de um mar bem calmo", requires: [], weight: 1},
    %{id: :grandma_attic, text: "no sótão da casa da avó", requires: [:small], weight: 1},
    %{id: :slow_train, text: "na janela de um trem bem lento", requires: [:small], weight: 1},
    %{
      id: :mushroom_shade,
      text: "sob a sombra de um cogumelo gigante",
      requires: [:small],
      weight: 1
    },
    %{id: :fairy_lights, text: "entre luzinhas de festa penduradas", requires: [], weight: 1}
  ]

  @moods [
    %{id: :soft_dusk, text: "com luz suave de fim de tarde", requires: [], weight: 2},
    %{id: :lazy_sunday, text: "em clima de domingo preguiçoso", requires: [], weight: 2},
    %{id: :cotton_sky, text: "sob um céu de algodão-doce", requires: [], weight: 1},
    %{id: :candle_warmth, text: "com um brilho quentinho de vela", requires: [], weight: 1},
    %{id: :fine_rain, text: "durante uma chuva fininha", requires: [], weight: 1},
    %{id: :first_snow, text: "durante a primeira neve do ano", requires: [], weight: 1},
    %{id: :golden_hour, text: "na luz dourada do fim do dia", requires: [], weight: 2},
    %{id: :hushed_night, text: "em uma noite quieta e estrelada", requires: [], weight: 1},
    %{id: :morning_mist, text: "com névoa de começo de manhã", requires: [], weight: 1},
    %{id: :tea_hour, text: "na hora do chá da tarde", requires: [], weight: 1},
    %{id: :rain_scent, text: "com cheiro de chuva no ar", requires: [], weight: 1},
    %{id: :melted_candles, text: "à luz de velas derretidas", requires: [], weight: 1},
    %{id: :lullaby_pace, text: "em ritmo de canção de ninar", requires: [], weight: 1},
    %{id: :wool_socks_winter, text: "em pleno inverno de meias de lã", requires: [], weight: 1},
    %{id: :firefly_blink, text: "entre vagalumes piscando devagar", requires: [], weight: 1}
  ]

  @media [
    %{id: :watercolor, text: "aquarela", weight: 3},
    %{id: :loose_gouache, text: "guache, traços soltos", weight: 2},
    %{id: :soft_pastel, text: "pastel seco esfumadinho", weight: 1},
    %{id: :colored_pencil, text: "lápis de cor com camadas leves", weight: 1},
    %{id: :ink_wash, text: "nanquim aguado", weight: 1},
    %{id: :mini_oil, text: "óleo em tela bem pequena", weight: 1},
    %{id: :digital_soft, text: "pintura digital de pinceladas macias", weight: 1},
    %{id: :crayon, text: "giz de cera sem medo", weight: 1},
    %{id: :watercolor_ink, text: "aquarela com contorno de caneta", weight: 2},
    %{id: :gouache_flat, text: "guache de cores chapadas", weight: 1}
  ]

  @templates [
    %{
      id: :subject_action,
      parts: [:subject, " ", :action],
      requires: [:animate],
      medium_chance: 0.6,
      weight: 3
    },
    %{
      id: :subject_setting,
      parts: [:subject, " ", :setting],
      requires: [],
      medium_chance: 0.5,
      weight: 3
    },
    %{
      id: :subject_setting_mood,
      parts: [:subject, " ", :setting, ", ", :mood],
      requires: [],
      medium_chance: 0.5,
      weight: 3
    },
    %{
      id: :subject_action_setting,
      parts: [:subject, " ", :action, " ", :setting],
      requires: [:animate],
      medium_chance: 0.4,
      weight: 2
    },
    %{
      id: :subject_mood,
      parts: [:subject, ", ", :mood],
      requires: [],
      medium_chance: 0.7,
      weight: 2
    },
    %{
      id: :subject_action_mood,
      parts: [:subject, " ", :action, ", ", :mood],
      requires: [:animate],
      medium_chance: 0.5,
      weight: 2
    },
    %{
      id: :bare_subject_medium,
      parts: [:subject],
      requires: [],
      medium_chance: 1.0,
      weight: 1
    }
  ]

  @impl Paintbox.Lexicon
  def subjects, do: @subjects

  @impl Paintbox.Lexicon
  def actions, do: @actions

  @impl Paintbox.Lexicon
  def settings, do: @settings

  @impl Paintbox.Lexicon
  def moods, do: @moods

  @impl Paintbox.Lexicon
  def media, do: @media

  @impl Paintbox.Lexicon
  def templates, do: @templates

  @impl Paintbox.Lexicon
  def categories, do: @categories
end
