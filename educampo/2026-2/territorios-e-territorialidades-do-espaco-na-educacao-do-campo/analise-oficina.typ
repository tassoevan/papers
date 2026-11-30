// Segue a formatação do relatório de Manejo e Conservação de Recursos Naturais
// (../manejo-e-conservacao-de-recursos-naturais/relatorio.typ), que reproduz o
// "Modelo relatório.docx": A4, margens de 1 polegada, Inter 11pt, espaçamento
// 1,25 entre linhas e os logotipos do curso e da UFRGS no cabeçalho da
// primeira página. Nas demais páginas, o número fica no alto, à direita, como
// na ABNT.

#set document(title: "Análise das oficinas – Territórios e Territorialidades do Espaço na Educação do Campo")

// Caixa de linha com espaçamento `n`: `n` vezes a altura de linha da Inter
// (ascendente 0,96875em + descendente 0,2412em), com o acréscimo abaixo do
// texto, como o LibreOffice o distribui.
#let edges(n) = (top-edge: 0.96875em, bottom-edge: -0.2412em - (n - 1) * 1.2099em)

// Cores do modelo.
#let texto = rgb("#2d3748")
#let verde = rgb("#1a4d2e")

// Cabeçalho da primeira página: os logotipos ficam a 0,5in da borda superior,
// com 1,5pt de afastamento, e empurram o corpo do texto para 118pt da borda.
#let logos-top = 37.5pt
#let logos-height = 2.818cm
#let body-top = logos-top + logos-height + 1.5pt

#set page(
  paper: "a4",
  margin: 1in,
  background: context if here().page() == 1 {
    place(top + left, dx: 1in, dy: logos-top, block(
      width: 100% - 2in,
      height: logos-height,
      align(center + bottom, {
        set text(bottom-edge: "baseline")
        box(image("figuras/logo-educampo.png", height: logos-height))
        box(image("figuras/logo-ufrgs.png", height: 2.616cm))
      }),
    ))
  },
  // Conforme a ABNT NBR 14724, o número fica no canto superior direito, a 2cm
  // da borda superior, alinhado à margem direita, em 10pt. A primeira página
  // é contada, mas não numerada.
  foreground: context {
    let n = here().page()
    if n > 1 {
      set text(size: 10pt, fill: black, ..edges(1))
      place(top + right, dx: -1in, dy: 2cm, str(n))
    }
  },
)
#set text(
  lang: "pt",
  region: "br",
  font: "Inter",
  size: 11pt,
  fill: texto,
  hyphenate: false,
  kerning: false,
  ..edges(1.25),
)
// Quebra de linhas como no Word: linha a linha, sem comprimir os espaços.
// Os parágrafos ficam separados por 6pt, o mesmo espaço que segue os títulos
// primários.
#set par(
  justify: true,
  linebreaks: "simple",
  justification-limits: (spacing: (min: 100%, max: 1000%), tracking: (min: 0pt, max: 0pt)),
  leading: 0pt,
  spacing: 6pt,
)
// Com `lang: "pt"`, o Typst repetiria o hífen no início da linha seguinte.
#show "-": set text(lang: "en")
// Links ficam em inglês, para que o hífen não se repita na quebra de linha, e
// numa só linha quando cabem nela; os mais longos quebram nas barras.
#show link: set text(lang: "en")
#show link: it => context if measure(it).width <= page.width - 2in { box(it) } else { it }
// Como no modelo, a linha não se quebra depois de uma barra ("Guaíba/RS").
#show regex("[^\\s/]+/[^\\s/]+"): box
#set block(spacing: 0pt)

// Os espaços antes e depois dos títulos não se somam: entre dois parágrafos,
// prevalece o maior, como no LibreOffice.
#set heading(numbering: "1.1.")
#let heading-style(level) = if level == 1 { (size: 14pt, above: 24pt, below: 6pt) } else {
  (size: 12pt, above: 18pt, below: 4pt)
}
#show heading: it => {
  let style = heading-style(it.level)
  // Os títulos primários começam em nova página, exceto o primeiro, que segue
  // o cabeçalho da primeira página.
  if it.level == 1 {
    context {
      if it.location() != query(heading.where(level: 1)).first().location() {
        pagebreak(weak: true)
      }
    }
  }
  block(above: style.above, below: style.below, sticky: true, width: 100%, {
    set text(size: style.size, weight: "bold", fill: black, ..edges(1.15))
    // Os títulos daqui são longos e ocupam mais de uma linha; sem justificação,
    // não ficam com espaços largos.
    set par(justify: false)
    if it.numbering != none { counter(heading).display(it.numbering) + " " }
    // Os títulos primários saem em maiúsculas; no código-fonte, ficam com
    // inicial maiúscula, para que os marcadores do PDF sejam legíveis.
    if it.level == 1 { upper(it.body) } else { it.body }
  })
}

// Ilustrações conforme a ABNT (NBR 14724), como no relatório de Manejo,
// centralizadas e nas fontes e espaçamentos do texto: a legenda vem acima
// ("Figura 1 – Título", sem ponto final, em 11pt), separada da imagem por 6pt;
// a fonte vem logo abaixo, em 10pt e espaçamento simples. Uma linha em branco
// separa a figura do texto. No texto, as figuras são citadas por referência
// (`@fig-sao-paulo`).
#set figure(gap: 6pt)
#set figure.caption(position: top, separator: [ – ])
#show figure: set par(first-line-indent: 0pt, justify: false)
#show figure: it => {
  let linha = 1.25 * 1.2099 * 11pt
  block(above: linha, below: linha, breakable: false, width: 100%, it)
}
#let figura(path, width, titulo, fonte) = figure(kind: image, caption: titulo, {
  image(path, width: width)
  block(above: 6pt, text(size: 10pt, ..edges(1))[Fonte: #fonte.])
})

// Notas de rodapé (NBR 14724): 10pt, espaçamento simples, separadas do texto
// por um filete de 5 cm a partir da margem esquerda, com as linhas seguintes
// alinhadas abaixo da primeira letra do texto da nota.
#set footnote.entry(separator: line(length: 5cm, stroke: 0.5pt), clearance: 8pt, gap: 4pt, indent: 0pt)
#show footnote.entry: it => {
  set text(size: 10pt, ..edges(1))
  set par(first-line-indent: 0pt, justify: true)
  let n = numbering(it.note.numbering, ..counter(footnote).at(it.note.location()))
  grid(columns: (auto, 1fr), column-gutter: 1pt, super(n), it.note.body)
}

// Na primeira página, o texto começa abaixo dos logotipos.
#v(body-top - 1in)

#block(inset: (top: 24pt), below: 6pt, width: 100%, {
  set align(center)
  set text(size: 18pt, weight: "bold", fill: verde, ..edges(1))
  [ANÁLISE DAS OFICINAS \ "Territórios de Vida – cartografia afetiva"]
})

#align(center)[
  *DISCIPLINA: Territórios e Territorialidades do Espaço na Educação do Campo* \
  *CURSO: Licenciatura em Educação do Campo – Ciências da Natureza* \
  *ESTUDANTE(S):* Alexandre da Cruz, Juliane Nunes Hallal Cabral, \
  Tasso Evangelista Pinto
]

// Daqui em diante, o texto é preto, como o conteúdo do modelo.
#set text(fill: black)
// Recuo de 1,27 cm na primeira linha dos parágrafos, como na ABNT, inclusive
// no primeiro parágrafo depois de um título.
#set par(first-line-indent: (amount: 1.27cm, all: true))

= Síntese das Oficinas

Entre outubro e novembro de 2026, foram realizadas três oficinas de cartografia afetiva: duas com estudantes dos anos finais da EMEF São Paulo e uma com estudantes de diferentes idades da EEIEF Arasaty, ambas escolas do campo localizadas em Guaíba/RS. As atividades integraram as ações de extensão da disciplina Territórios e Territorialidades do Espaço na Educação do Campo, do curso de Licenciatura em Educação do Campo, e tiveram como objetivo identificar e representar os territórios de vida dos participantes, reconhecendo suas territorialidades, relações afetivas, experiências cotidianas e formas de apropriação dos espaços.

A proposta utilizou mapas desenhados sobre tecidos de algodão, em diferentes escalas, que foram customizados pelos estudantes com desenhos, pinturas, linhas, miçangas e outros materiais. Na EMEF São Paulo, os alunos localizaram suas moradias e identificaram lugares de que gostam, que frequentam com suas famílias e de que não gostam, sendo essas as principais categorias utilizadas pelas turmas. Os estudantes dos anos finais também representaram os trajetos dos ônibus escolares e trouxeram referências às atividades produtivas da região, como lavouras, engenhos de arroz e açudes (@fig-sao-paulo).

// Os rostos foram desfocados para preservar a identidade das crianças e
// adolescentes (ECA, art. 17); os originais ficam fora do repositório.
#figura(
  "figuras/oficina-emef-sao-paulo.jpg",
  100%,
  [Oficina de cartografia afetiva na EMEF São Paulo],
  [Os autores (2026). Rostos desfocados para preservar a identidade dos estudantes],
) <fig-sao-paulo>

A atividade evidenciou o bom conhecimento geográfico e o senso de localização dos estudantes, além do vínculo afetivo com o território. Houve intenso envolvimento nas conversas e na identificação dos lugares, embora tenha sido observada certa dificuldade na utilização dos materiais artísticos para personalizar os mapas. Entre os espaços mais citados estavam a escola, estabelecimentos comerciais e localidades da região. Também foram identificados lugares associados a experiências negativas, demonstrando que as relações com o território envolvem tanto pertencimento quanto conflitos e rejeições.

Na EEIEF Arasaty, localizada na Tekoa Tape Porã, comunidade Guarani Mbya, a oficina contou com dez estudantes, entre 6 e 15 anos. Foi utilizado um mapa em escala ampliada da área da aldeia, buscando compreender como a comunidade ocupa e utiliza seu território. Os estudantes demonstraram facilidade na localização espacial e grande desenvoltura na representação artística, realizando desenhos, pinturas e modelagens de maneira espontânea. As representações incluíram moradias, escola, fogueira de convivência, locais de caça, animais da região, pomar, campo de futebol e açudes. Durante a atividade, os participantes também expressaram a necessidade de uma casa de reza na comunidade. A oficina foi marcada pela participação coletiva e pelo uso do idioma Guarani nas interações entre os estudantes (@fig-arasaty).

#figura(
  "figuras/oficina-eeief-arasaty.jpg",
  100%,
  [Oficina de cartografia afetiva na EEIEF Arasaty],
  [Os autores (2026). Rostos desfocados para preservar a identidade dos estudantes],
) <fig-arasaty>

De modo geral, as oficinas permitiram reconhecer diferentes formas de vivenciar, compreender e representar o território, evidenciando que ele ultrapassa sua dimensão geográfica e envolve relações de pertencimento, memória, convivência, trabalho, cultura e identidade. As experiências também revelaram diferenças entre os grupos quanto às formas de expressão e apropriação dos materiais, reforçando a importância de considerar os contextos socioculturais de cada comunidade no planejamento das práticas educativas. A cartografia afetiva mostrou-se, assim, um instrumento potente para valorizar os saberes dos estudantes, dar visibilidade às suas experiências e compreender os territórios como espaços de vida e construção de identidades.

= Análise dos Resultados

A proposta das oficinas "Territórios de Vida – cartografia afetiva" trouxe um rico material para análise, especialmente pelo contraste entre duas realidades dentro do mesmo município: a EMEF São Paulo, escola no campo, que atende a várias comunidades do campo, com uma dinâmica regional onde os estudantes se deslocam de ônibus por um extenso território rural, e a EEIEF Arasaty, escola indígena da Tekoa Tape Porã, com forte centralidade na cultura e na relação cotidiana da comunidade Guarani Mbya da qual faz parte. Muito embora exista uma vida comunitária muito intensa na Tape Porã, isso não significa que a ela está apartada do território, pelo contrário; existem relações regionais importantes que, pela escala do mapa utilizado, não ficaram evidenciadas. Dessa forma, podemos dizer que as duas realidades representadas pelas escolas expressam diferentes formas de organização e articulação territorial.

Ao localizarem suas moradas, identificarem arroios, estradas, representarem lavouras, a fogueira em torno da qual a comunidade se reúne, os açudes de pescaria, os locais onde se colocam as armadilhas de caça e os animais que habitam o lugar, os estudantes revelam como o território é usado — quem circula, onde se trabalha, onde se reúnem, o que se cultiva ou caça — e explicitam em suas falas o que falta para a reprodução cultural e espiritual de suas comunidades. Para Milton Santos (1996), o território não deve ser lido apenas como um recorte administrativo ou estatal, mas exatamente como os estudantes o representaram: como território usado, constituído pelas práticas sociais que nele se desenvolvem. Essa perspectiva permite compreender o território como um conjunto indissociável de sistemas de objetos e sistemas de ações, ou seja, uma relação entre a materialidade que compõe o território e o uso que dele fazem diferentes sujeitos. É o espaço humano, habitado e produzido pelas práticas sociais cotidianas, espaço geográfico.

Seguindo nas contribuições que esse autor nos traz, o _lugar_ é representado como espaço vivido e de sentido. É o espaço da contiguidade e das relações diretas, onde se manifestam tanto os impactos de lógicas externas quanto as solidariedades e resistências cotidianas. Na EMEF São Paulo, a rejeição a determinados espaços e a valorização de outros mostram que o lugar não é neutro: ele é atravessado por tensões entre a rotina, o trabalho e os afetos.

Merece destaque analítico o fato de que quase nenhum espaço coletivo, além da escola, apareceu entre os lugares preferidos. Isso indica, possivelmente, a rarefação de equipamentos públicos ou espaços comunitários de convivência no território rural, reforçando o papel da escola como ponto de encontro e de socialização. Evidentemente, há limitações nos resultados identificados na oficina, porque estamos tratando de afetos, de lugares que tem significado para os sujeitos participantes - assim como há de se considerar a faixa etária do público envolvido. Destarte, soma-se à ausência de espaços coletivos, a identificação do supermercado Marques na categoria "lugares que gostamos / lugares que gosto de ir com a família". Essas duas constatações dialogam com outros dois conceitos de Milton Santos, o da "cidadania mutilada" (Santos, 1997) e a redução do cidadão à condição de consumidor (Santos, 2024). Segundo o autor, a cidadania encontra-se mutilada quando direitos básicos, embora garantidos por lei, são negados ou restringidos na prática para determinados grupos sociais. No caso da população do campo, essa condição se agrava pela desigualdade socioespacial na oferta de serviços públicos essenciais — como saúde, transporte, lazer e infraestrutura, frequentemente justificada pela suposta carência de recursos. Na esteira desse debate, Milton Santos argumenta que a cidadania no Brasil foi historicamente associada ao poder de compra, sobrepondo a lógica do mercado e do consumo à dignidade humana e substituindo o cidadão pelo consumidor. Trata-se de uma exclusão social estrutural e cumulativa, com raízes históricas relacionadas com a escravidão, que atinge de modo particularmente severo a população de baixa renda, com um recorte racial marcante.

Nesse sentido, as representações cartográficas dos estudantes, quando relacionadas aos demais dados do inventário da realidade, permitem problematizar as desigualdades na presença do poder público e na oferta de equipamentos coletivos no território, dialogando com Milton Santos: em um território onde há um vazio do Estado, representado pela precariedade ou ausência de equipamentos públicos, inexistem também locais de convivência para a juventude, levando-os a associar o lazer à espaços fora de seu território cotidiano. De fato, ao comentarmos com alguns alunos sobre a ausência de locais comunitários na região, houve surpresa e concordância com a constatação. De igual modo, o fato de um supermercado (situado às margens da BR-116 e frequentado tanto pela população rural quanto pela população periférica da região) figurar como espaço aprazível e de passeio familiar ilustra como o espaço privado passa a ocupar o vazio deixado pela falta de espaços públicos de encontro. A análise aqui proposta não busca culpar os sujeitos por apreciarem esse espaço, mas evidenciar como o comércio acaba absorvendo a função social de encontro, corroborando o entendimento de Milton Santos.

A subordinação da vida social às dinâmicas do mercado também ajuda a compreender a intensa mobilidade regional, muito conhecida por quem observa o cotidiano da região através dos seus estudantes. É bastante comum a mudança de moradia das famílias, às vezes mais de uma vez ao ano, para diferentes localidades e até municípios vizinhos, alguns alternando entre o campo e a periferia da cidade. Identificada por nosso grupo de inventário, essa dinâmica constituiu a base para compreender a área rural entre os municípios de Guaíba, Eldorado do Sul, Barra do Ribeiro e Mariana Pimentel como um "território compartilhado", no qual as escolas desempenham papel fundamental para a permanência dessa população no campo, pois sua existência e localização garantem condições de continuidade e fluidez pelo território. Trata-se de uma construção analítica que reconhece a continuidade das relações sociais, educacionais, econômicas e culturais para além das fronteiras municipais.

Observados por suas causas, esses deslocamentos podem ser considerados verdadeiras migrações forçadas, decorrentes de um cenário em que o jogo de mercado não encontra contrapeso na garantia efetiva dos direitos à cidadania, sendo esses deslocamentos condicionados por restrições econômicas, sociais e pela insuficiência de políticas públicas. Assim, como destaca Milton Santos, a localização das pessoas no território é, na maioria das vezes, produto de uma combinação entre forças de mercado e decisões de governo (Santos, 2024).

À luz das contribuições de Rogério Haesbaert (2021), o território dos estudantes da EMEF São Paulo expressa fortemente a multiterritorialidade dos fluxos regionais e da mobilidade entre localidades. Essa relação, entretanto, não se manifesta apenas nos deslocamentos cotidianos, mas também nas histórias de vida dos estudantes, que revelam a vivência e a apropriação de um território amplo, cujas relações ultrapassam os limites das localidades onde habitam e dos limites municipais. No caso das crianças e jovens da Arasaty, o território representado manifesta uma territorialidade fortemente ancorada na vida comunitária da aldeia e no _Ñande Reko_ (Noelli _et al._, 2019). No mapa em tecido, essa vivência aparece de forma concreta: as casas organizadas em relação à fogueira, em torno da qual a comunidade se reúne para conversar; a escola, o campo de futebol, o pomar de peras, os açudes, os locais de armadilhas para caça e a presença da fauna local. Esses elementos representam a vida cotidiana e as relações que constituem esse território.

É importante, contudo, não interpretar esse contraste como uma oposição entre duas formas de pertencimento. Isso não significa que a região onde se localiza a aldeia não seja também constituída por outros lugares de representação afetiva, assim como não significa que os estudantes da EMEF São Paulo não possuam uma relação comunitária igualmente viva e significativa com seus lugares de convivência. Há também um limite no próprio método adotado para as oficinas: as escalas dos mapas utilizados foram diferentes, o que certamente influenciou as possibilidades de representação e os resultados produzidos. Naquele momento, não tínhamos clareza sobre o que a utilização de diferentes escalas produziriam de resultados. Entretanto, a experiência nos proporcionou diferentes ferramentas de diagnóstico da realidade, permitindo observar aspectos que talvez não fossem evidenciados caso tivéssemos utilizado uma única escala para os dois contextos. Foram duas possibilidades diferentes de olhar e representar o território. Essa constatação também nos levou a compreender que a cartografia não é um instrumento neutro: as escolhas metodológicas, inclusive a escala de representação, interferem naquilo que conseguimos visualizar, reconhecer e interpretar sobre os territórios. A leitura crítica da cartografia afetiva, em diálogo com as reflexões de Caio Cezar Cunha (Cunha; Antonello, 2023) sobre os mapas como instrumentos de visibilidade das vivências e demandas territoriais, permite perceber que esse instrumento nos revela também contextos, necessidades e tensões, contribuindo para aproximar a realidade dos dados quantitativos produzidos e utilizados pela gestão pública.

Essa leitura torna-se ainda mais complexa quando consideramos a trajetória histórica e política dos Guarani Mbya na região. Embora a comunidade da Tekoa Tape Porã tenha conquistado recentemente o direito a uma terra própria, isso não significa a superação imediata da sua _cidadania mutilada_. Historicamente marcados pela expropriação territorial, por longos períodos de espera pela regularização fundiária e pela permanência precária às margens de rodovias, os Guarani Mbya vivenciam uma cidadania historicamente negada e ainda incompleta. No caso indígena, a mutilação da cidadania não se limita à carência de infraestrutura ou serviços públicos, mas atinge as próprias condições materiais e simbólicas necessárias à reprodução do seu modo de viver. Vale lembrar, porém, que essa interpretação sobre a cidadania dos povos originários não é feita em Milton Santos, mas se trata de uma extrapolação de sua teoria feita por nós. A fala dos estudantes ao apontarem a ausência de uma casa de reza (_opy_) revela essa condição: para os Guarani, o território só se realiza plenamente quando comporta os espaços sagrados e comunitários que sustentam sua espiritualidade e organização social.

Analisando ainda a experiência Guarani Mbya, sob a perspectiva de Rogério Haesbaert (2021), essa também oferece um diálogo possível com o conceito de multiterritorialidade. Na cultura Guarani Mbya a articulação entre múltiplos territórios possui uma raiz própria e ancestral. Por meio do caminhar (_oguata_) e das redes de parentesco que conectam diferentes _tekoa_ ao longo de toda a região sul-americana, os Guarani constroem historicamente um território-rede (Haesbaert, 2004), no qual a vivência local da aldeia articula-se continuamente com outros espaços de memória, troca e espiritualidade. O território Guarani, pode se dizer, é o próprio caminho. Ao mesmo tempo, essa multiterritorialidade tradicional convive com os efeitos das desterritorializações impostas pela sociedade contemporânea, que fragmentou seus territórios originais e restringiu suas áreas de circulação, fazendo da conquista e da consolidação da terra na Tekoa Tape Porã um marco fundamental de resistência e afirmação territorial. Esse movimento de conquista de um lugar pode ser entendido como uma reterritorialização, pois a comunidade que compõe a aldeia é formada por pessoas que já viviam na região, a maioria oriunda do acampamento do Petim, que ficava na margem da BR 116, bem próxima ao arroio Petim (informação verbal)#footnote[Informação fornecida por Leandro da Silva Gomes, cacique da Tekoa Tape Porã, aos autores, em 7 de outubro de 2026.].

Existe uma ideia latente que se expressa de forma sutil na maneira como os jovens de ambas as escolas se manifestam em relação ao seu território: eles parecem mais plenos quando se situam nesse lugar. Essa percepção nos remete ao conceito de corpo-território, cunhado no contexto das lutas dos feminismos comunitários latino-americanos, especialmente nas formulações de Lorena Cabnal (2010). A ideia central de corpo-território é que o corpo não está apenas dentro de um território: o corpo é o primeiro território, onde se inscrevem os afetos, os cansaços, as línguas, as memórias, as violências e as resistências. As experiências dos jovens em relação ao seu território de vida trazem muito dessa relação direta do corpo com o lugar. A luta que muitas famílias travam cotidianamente para permanecer nesse território, sejam indígenas ou não, nos fala sobre a re-existência. Esse termo, que ganha força especialmente com autores como Albán Achinte (2021) e Rogério Haesbaert (2021), ao pensar para além da mera resistência defensiva, nos remete às formas criativas e cotidianas de continuar existindo, reinventando a vida e afirmando outros modos de ser e habitar o mundo apesar das pressões do Estado e do mercado.

Sob essa mesma perspectiva, observa-se que o pertencimento e a apropriação do território se manifesta em dimensões semelhantes nos dois contextos. Na EMEF São Paulo, o pertencimento expressa-se no domínio detalhado da geografia local e no entusiasmo manifestado pelos estudantes ao se representarem no mapa, ver os amigos representados, demonstrar o conhecimento dos caminhos e do modo de vida no campo, todos elementos comuns a eles. Já na EEIEF Arasaty, a apropriação do espaço revela-se intensamente comunitária e sensível. O uso cotidiano da língua guarani e a representação de alguns costumes como a fogueira, as armadilhas de caça e os espaços de cultivo demonstram um pertencimento enraizado, no qual a luta pela permanência passa também pela reprodução dos seus modos de viver. O que os mapas mostraram, não são apenas registros de elementos geográficos de ambas as comunidades; são manifestações de um modo de existência, de uma territorialidade que envolve corpo, comunidade, espiritualidade e continuidade cultural. Esses achados também dialogam com as noções de corpo-território e re-existência, que permitem compreender como as experiências, os afetos e as lutas pela continuidade da vida se inscrevem nos corpos e nas práticas cotidianas dos sujeitos. Assim, tanto na escola do campo quanto na escola indígena, o mapeamento afetivo evidencia que habitar o território é também um exercício cotidiano de re-existir e produzir sentidos próprios de vida.

Por fim, as reflexões de Caio Cezar Cunha (Cunha; Antonello, 2023) sobre mapas afetivos e territórios — especialmente no que diz respeito às relações entre experiência vivida, percepção do lugar, apropriação, pertencimento e permanência — oferecem chaves importantes para interpretar as nuances encontradas nas oficinas. Como destaca o autor, a percepção sobre um mesmo espaço não é uniforme, mas profundamente mediada pelas vivências de cada sujeito. Isso explica por que, na EMEF São Paulo, a própria escola pôde figurar tanto entre os lugares apreciados quanto entre os rejeitados, dependendo de como cada estudante experimenta o cotidiano escolar — ora como espaço de encontro e convivência comunitária, ora como restrição pelo confinamento na sala de aula. Da mesma forma, a rejeição a localidades como Logradouro, Bom Retiro, Boca da Serra ou Estrada do Conde vincula-se diretamente às memórias de moradia, às distâncias percorridas e às relações sociais ali vivenciadas.

Evidentemente, as análises aqui propostas são o princípio de uma reflexão sobre essas relações territoriais e seus sujeitos, que precisam ser aprofundadas para serem melhor compreendidas. Sobretudo, estamos tentando compreender não apenas onde os estudantes vivem, mas o que significa viver e poder continuar vivendo nesse território. Além das observações das oficinas, as análises recebem reforços das vivências de um dos componentes do grupo de inventário, que mora na região e convive em algumas escolas da região, através dos filhos e como estagiária da Licenciatura em Educação do Campo na EMEF São Paulo. A partir das experiências desse cotidiano, muitos questionamentos afloram e diversas percepções complementam as observações de campo. Obviamente, essas percepções são mediadas por afetos; mas também, tornam mais viva e original a pesquisa.

Nesse sentido, a cartografia afetiva não se mostrou apenas como uma atividade pedagógica de localização espacial, mas como um instrumento de investigação da realidade, de reconhecimento dos sujeitos e de identificação das contradições e potencialidades dos territórios educativos e desse grande território compartilhado pelas duas escolas.

A escola, como instituição, é parte constitutiva desse território. Nas duas experiências, a escola aparece como espaço de produção de conhecimento sobre o território, mas também como lugar, no sentido miltoniano, que participa de sua continuidade social, cultural e política. Essa conclusão dialoga diretamente com a Educação do Campo e com a perspectiva de território educativo que atravessa nosso trabalho.

#heading(numbering: none)[Referências]

// As referências não têm recuo.
#set par(justify: false, first-line-indent: 0pt)

// Referências conferidas em 29 nov. 2026; o que foi verificado, onde, e o que
// ficou em aberto está em README.md.
ALBÁN ACHINTE, Adolfo. Territorio y memoria: dos apuestas por la re-existencia. _In_: ANTÚÑA, Jesús; GIORDANO, Verónica; MOLINARI, Eduardo (comp.). *Comunidad, territorio, futuro*: prácticas de investigación y activismo en la convergencia de arte y ciencias sociales. Buenos Aires: Teseo, 2021.

CABNAL, Lorena. Acercamiento a la construcción de la propuesta de pensamiento epistémico de las mujeres indígenas feministas comunitarias de Abya Yala. _In_: ACSUR-LAS SEGOVIAS. *Feminismos diversos*: el feminismo comunitario. [_S. l._]: ACSUR-Las Segovias, 2010. p. 10-25.

CUNHA, Caio Cezar; ANTONELLO, Ideni Terezinha. Cartografia social e mapas afetivos: uma proposta metodológica para as políticas sociais. *Geographia Opportuno Tempore*, v. 9, n. 2, e48840, 2023.

HAESBAERT, Rogério. *O mito da desterritorialização*: do "fim dos territórios" à multiterritorialidade. Rio de Janeiro: Bertrand Brasil, 2004.

HAESBAERT, Rogério. *Território e descolonialidade*: sobre o giro (multi)territorial/de(s)colonial na "América Latina". Buenos Aires: CLACSO, 2021.

NOELLI, Francisco Silva _et al._ Ñande reko: fundamentos dos conhecimentos tradicionais ambientais Guaraní. *Revista Brasileira de Linguística Antropológica*, v. 11, n. 1, p. 13-45, jul. 2019.

SANTOS, Milton. *A natureza do espaço*: técnica e tempo, razão e emoção. São Paulo: Hucitec, 1996.

SANTOS, Milton. As cidadanias mutiladas. _In_: LERNER, Júlio (ed.). *O preconceito*. São Paulo: Imprensa Oficial do Estado, 1997. p. 133-143.

SANTOS, Milton. *O espaço do cidadão*. 7.~ed. São Paulo: Editora da Universidade de São Paulo, 2024.
