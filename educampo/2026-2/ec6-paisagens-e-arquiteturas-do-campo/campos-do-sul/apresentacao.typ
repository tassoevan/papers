// Slides de apoio a um seminário de cerca de 20 minutos sobre os capítulos
// 13, 16 e 17 do livro Os Campos do Sul (Pillar; Lange, 2015), apresentados
// um de cada vez, na ordem do livro. As falas estão nas notas
// (notas-de-apresentacao.typ); os dados comuns, em _comum.typ.
//
// O visual toma o livro como referência: títulos em maiúsculas numa sem
// serifa humanista (o livro usa Corbel; aqui, a Carlito, da mesma família de
// fontes do ClearType), páginas brancas, fotos sangradas, legendas pequenas
// com uma câmera antes do nome do fotógrafo, a abertura de capítulo com o
// círculo colorido no alto e a faixa de quadrados coloridos no pé da capa.
// As cores vivas de cada capítulo do livro foram trocadas pela paleta
// terrosa de _comum.typ.
//
// Todas as fotos são do próprio livro, extraídas do PDF sem alteração além do
// recorte (as aberturas em página dupla foram reunidas numa só imagem), e
// levam o nome do fotógrafo, como no livro. O livro tem licença Creative
// Commons BY-NC-ND 4.0.
//
// Cada slide é uma página criada por uma das funções abaixo: `capa`,
// `abertura` (início de capítulo), `slide` (título e conteúdo, com fotos
// opcionais numa coluna à direita) e `fotografia` (foto em página inteira,
// com texto por cima). No conteúdo, `cartoes`, `ficha` e `destaque`.

#import "_comum.typ": *

#set document(title: titulo, author: apresentadores)
#set page(width: 10in, height: 5.625in, margin: 0pt)
#set text(lang: "pt", region: "br", font: "Carlito", size: 15pt, fill: tinta, hyphenate: false)
#set par(leading: 0.5em, spacing: 0.75em)
#set list(marker: text(fill: apoio)[•], body-indent: 6pt, spacing: 0.5em)
// Com `lang: "pt"`, o Typst repetiria o hífen no início da linha seguinte.
#show link: set text(lang: "en")

#let largura = 10in
#let altura = 5.625in
#let margem = 40pt

// Foto recortada para preencher a caixa, como `fit: "cover"`, mas com o
// ponto de foco escolhido: `x` e `y` vão de 0% (encostada à esquerda ou no
// alto) a 100%.
#let foto(caminho, w, h, x: 50%, y: 50%) = box(width: w, height: h, clip: true, context {
  let natural = measure(image(caminho))
  let escala = calc.max(w / natural.width, h / natural.height)
  let iw = natural.width * escala
  let ih = natural.height * escala
  place(top + left, dx: (w - iw) * (x / 100%), dy: (h - ih) * (y / 100%), image(caminho, width: iw, height: ih))
})

// Pequena câmera, como a que o livro põe antes do nome do fotógrafo.
#let camera(cor) = box(width: 0.95em, height: 0.68em, baseline: 0.02em, {
  place(top + left, dx: 0.2em, rect(width: 0.26em, height: 0.14em, fill: cor, radius: 0.03em))
  place(bottom + left, rect(width: 100%, height: 0.56em, fill: cor, radius: 0.08em))
  place(bottom + left, dx: 0.305em, dy: -0.11em, circle(radius: 0.17em, fill: white))
})

// Legenda de foto: o que é (opcional) e o fotógrafo.
#let legenda(cor: apoio, tamanho: 7pt, descricao, autor) = {
  set text(size: tamanho, fill: cor)
  set par(leading: 0.3em, spacing: 0.3em)
  if descricao != none [#descricao \ ]
  [#camera(cor)#h(0.3em)#autor]
}

// Número do slide, com dois dígitos, no canto inferior direito.
#let numero(cor, dx: -margem, dy: -18pt) = context {
  let n = here().page()
  place(bottom + right, dx: dx, dy: dy, text(size: 8pt, weight: "bold", fill: cor, if n < 10 [0#n] else [#n]))
}

// Rótulo do capítulo, acima do título: um fio curto na cor do capítulo e o
// número e o nome em maiúsculas espaçadas.
#let rotulo(cap) = {
  let c = capitulos.at(cap)
  set block(spacing: 0pt)
  block(box(width: 26pt, height: 3pt, fill: c.cor))
  v(7pt)
  block(text(size: 8pt, weight: "bold", fill: c.cor, tracking: 0.12em, upper[Capítulo #cap · #c.titulo]))
}

// ---------------------------------------------------------------- capa

// Capa à maneira da capa do livro: foto em cima, título em cinza e, à
// direita, os nomes (no livro, os editores), e a faixa de quadrados no pé.
#let capa(imagem: none, descricao: none, autor: none) = page({
  let alto = 222pt
  place(top + left, foto(imagem, largura, alto, y: 70%))
  place(top + right, dx: -10pt, dy: alto - 22pt, box(fill: rgb(255, 255, 255, 80%), inset: (x: 6pt, y: 4pt), radius: 2pt,
    legenda(cor: tinta, tamanho: 6.5pt, descricao, autor)))
  // Faixa de quadrados coloridos, como no pé da capa do livro.
  let cores = (verde, palha, ceu, terracota, palha-clara, verde.lighten(25%), terracota.darken(15%), ceu.lighten(30%), palha.darken(15%), verde.darken(20%), ceu.darken(15%), terracota.lighten(25%))
  let n = 24
  place(bottom + left, grid(
    columns: (largura / n,) * n,
    rows: 14pt,
    ..range(n).map(i => rect(width: 100%, height: 100%, fill: cores.at(calc.rem(i * 5, cores.len())))),
  ))
  place(top + left, dx: margem, dy: alto + 26pt, block(width: 400pt, {
    set block(spacing: 0pt)
    block(text(size: 9pt, weight: "bold", fill: verde, tracking: 0.12em, upper[Seminário · capítulos 13, 16 e 17]))
    v(9pt)
    block(text(size: 40pt, weight: "bold", fill: cinza-titulo, tracking: 0.04em, upper[Os Campos do Sul]))
    v(8pt)
    block(text(size: 15pt, fill: apoio)[Espécies invasoras, cidadania e políticas públicas])
  }))
  place(top + right, dx: -margem, dy: alto + 30pt, block(width: 250pt, align(right, {
    set block(spacing: 0pt)
    block(text(size: 7pt, weight: "bold", fill: apoio, tracking: 0.15em, upper[Apresentação]))
    v(5pt)
    for nome in apresentadores {
      block(below: 3pt, text(size: 12.5pt, weight: "bold", fill: tinta, nome))
    }
    v(12pt)
    set text(size: 7.5pt, fill: apoio)
    set par(leading: 0.35em)
    block[#disciplina \ #curso]
  })))
})

// ---------------------------------------------------------------- abertura

// Abertura de capítulo: foto sangrada à esquerda e, à direita, o círculo na
// cor do capítulo com o número (no livro, uma ilustração), o título, os
// autores e as páginas. `epigrafe` é uma frase do capítulo, em itálico.
#let abertura(cap, imagem: none, x: 50%, descricao: none, autor: none, epigrafe: none) = page({
  let c = capitulos.at(cap)
  let wf = 400pt
  place(top + left, foto(imagem, wf, altura, x: x))
  let wt = largura - wf - 2 * 32pt
  place(top + left, dx: wf + 32pt, dy: 0pt, block(width: wt, height: altura - 56pt, align(horizon, {
    set block(spacing: 0pt)
    block(circle(radius: 26pt, fill: c.cor, align(center + horizon, text(size: 24pt, weight: "bold", fill: white, cap))))
    v(16pt)
    block(text(size: 10pt, weight: "bold", fill: c.cor, tracking: 0.12em, upper[Capítulo #cap]))
    v(6pt)
    block(text(size: 25pt, weight: "bold", fill: c.cor, tracking: 0.03em, par(leading: 0.3em, upper(c.titulo))))
    v(12pt)
    block(text(size: 9.5pt, weight: "bold", fill: apoio, par(leading: 0.35em, c.autores)))
    v(6pt)
    block(text(size: 8.5pt, fill: apoio)[Pillar e Lange (2015, p. #c.paginas)])
    if epigrafe != none {
      v(18pt)
      block(stroke: (left: 2pt + palha), inset: (left: 10pt, y: 2pt),
        text(font: "Caladea", style: "italic", size: 11.5pt, fill: tinta, par(leading: 0.4em, epigrafe)))
    }
  })))
  place(bottom + left, dx: wf + 32pt, dy: -18pt, block(width: wt - 30pt, legenda(cor: c.cor, descricao, autor)))
  numero(c.cor, dx: -32pt)
})

// ---------------------------------------------------------------- slide

// Slide de conteúdo: rótulo do capítulo (opcional), título em maiúsculas e o
// conteúdo, centrado na altura que sobra. `fonte` vai no rodapé, à esquerda.
//
// `fotos` é uma lista de fotos, cada uma `(caminho, descrição, autor)` ou
// `(caminho, descrição, autor, foco-x, foco-y)`, empilhadas numa coluna à
// direita, de largura `coluna`, com a legenda abaixo de cada uma. Por padrão
// elas se recortam para preencher a altura do slide; com `proporcional: true`,
// mantêm a proporção original e ficam no alto. Esta opção é para as fotos
// pequenas do livro (cerca de 390 pixels de largura), que, ampliadas para a
// altura toda, ficariam borradas.
//
// `faixa`, `(caminho, descrição, autor)`, é uma foto larga sangrada no pé do
// slide, de altura `altura-faixa`.
#let slide(cap: none, titulo: none, fonte: none, fotos: (), coluna: 230pt, proporcional: false, faixa: none, altura-faixa: 96pt, conteudo) = {
  let cor = if cap == none { verde } else { capitulos.at(cap).cor }
  let com-fotos = fotos.len() > 0
  let base = if faixa != none { altura-faixa } else { 0pt }
  page(
    margin: (left: margem, right: if com-fotos { coluna + 28pt } else { margem }, top: 30pt, bottom: 44pt + base),
    background: {
      if com-fotos {
        let capH = 30pt
        let gap = 6pt
        let n = fotos.len()
        let h = (altura - n * capH - (n - 1) * gap) / n
        place(top + right, block(width: coluna, {
          set block(spacing: 0pt)
          for (i, f) in fotos.enumerate() {
            let (caminho, descricao, autor, ..foco) = f
            let fx = if foco.len() > 0 { foco.at(0) } else { 50% }
            let fy = if foco.len() > 1 { foco.at(1) } else { 50% }
            if proporcional {
              block(image(caminho, width: coluna))
            } else {
              block(foto(caminho, coluna, h, x: fx, y: fy))
            }
            block(height: capH, inset: (left: 10pt, right: 36pt, top: 5pt), legenda(cor: cor, descricao, autor))
            if i < n - 1 { v(gap) }
          }
        }))
      }
      if faixa != none {
        let (caminho, descricao, autor, ..foco) = faixa
        let fy = if foco.len() > 0 { foco.at(0) } else { 50% }
        place(bottom + left, foto(caminho, largura, altura-faixa, y: fy))
        place(bottom + right, dx: -14pt, dy: -8pt, box(fill: rgb(255, 255, 255, 80%), inset: (x: 6pt, y: 4pt), radius: 2pt,
          legenda(cor: tinta, tamanho: 6.5pt, descricao, autor)))
      }
    },
    foreground: {
      numero(cor, dx: if com-fotos { -14pt } else { -margem }, dy: -18pt - base)
      if fonte != none {
        place(bottom + left, dx: margem, dy: -18pt - base, text(size: 7pt, fill: apoio)[Fonte: #fonte.])
      }
    },
    {
      set block(spacing: 0pt)
      if cap != none { rotulo(cap); v(7pt) } else { v(17pt) }
      block(text(size: 23pt, weight: "bold", fill: tinta, tracking: 0.03em, upper(titulo)))
      v(16pt)
      v(1fr)
      block({
        set block(spacing: 0.8em)
        conteudo
      })
      v(1.4fr)
    },
  )
}

// Foto em página inteira, com um véu escuro à esquerda e o texto por cima.
#let fotografia(imagem, x: 50%, y: 50%, descricao: none, autor: none, conteudo) = page({
  place(top + left, foto(imagem, largura, altura, x: x, y: y))
  place(top + left, rect(width: 100%, height: 100%, fill: gradient.linear(
    rgb(20, 18, 12, 82%), rgb(20, 18, 12, 55%), rgb(20, 18, 12, 0%), angle: 0deg)))
  place(top + left, dx: margem, dy: 0pt, block(width: 420pt, height: altura, align(horizon, {
    set text(fill: white)
    conteudo
  })))
  place(bottom + right, dx: -14pt, dy: -12pt, box(fill: rgb(255, 255, 255, 80%), inset: (x: 6pt, y: 4pt), radius: 2pt,
    legenda(cor: tinta, tamanho: 6.5pt, descricao, autor)))
})

// ---------------------------------------------------------------- conteúdo

// Cartões lado a lado, de mesma altura, em fundo creme com um fio na cor do
// capítulo no alto. Cada cartão é `(titulo, corpo)`.
#let cartoes(cor: verde, colunas: none, tamanho: 14pt, ..itens) = {
  let itens = itens.pos()
  grid(
    columns: if colunas == none { (1fr,) * itens.len() } else { colunas },
    column-gutter: 12pt,
    row-gutter: 12pt,
    fill: papel,
    stroke: (top: 3pt + cor),
    inset: (x: 12pt, top: 12pt, bottom: 14pt),
    ..itens.map(((t, corpo)) => {
      set block(spacing: 0pt)
      block(below: 8pt, text(size: 11pt, weight: "bold", fill: cor, tracking: 0.08em, upper(t)))
      set text(size: tamanho)
      set par(leading: 0.42em, spacing: 0.55em)
      set list(spacing: 0.4em)
      corpo
    }),
  )
}

// Ficha de espécie, como nas Figs. 13.1 e 13.2 do livro: foto redonda, nome
// popular, nome científico e o texto.
#let ficha(cor: terracota, imagem, nome, cientifico, corpo) = {
  set block(spacing: 0pt)
  set align(center)
  block(box(width: 84pt, height: 84pt, radius: 42pt, clip: true, stroke: 2.5pt + cor, foto(imagem, 84pt, 84pt)))
  v(9pt)
  block(text(size: 15pt, weight: "bold", fill: cor, nome))
  v(3pt)
  block(text(size: 11pt, style: "italic", fill: apoio, cientifico))
  v(9pt)
  set align(left)
  set text(size: 12.5pt)
  set par(leading: 0.38em, spacing: 0.45em)
  set list(spacing: 0.35em, body-indent: 4pt)
  corpo
}

// Frase de destaque, em itálico serifado, com um fio amarelo-palha à esquerda.
#let destaque(tamanho: 16pt, corpo) = block(
  stroke: (left: 3pt + palha),
  inset: (left: 12pt, y: 3pt),
  text(font: "Caladea", style: "italic", size: tamanho, par(leading: 0.42em, corpo)),
)

// ================================================================= slides

#capa(
  imagem: "figuras/alecrim-do-campo.jpg",
  descricao: [Alecrim-do-campo (_Vernonanthura nudiflora_), São Vicente do Sul, RS],
  autor: [Valério Pillar],
)

#slide(
  titulo: [O livro e o recorte],
  fonte: [Pillar e Lange (2015)],
  fotos: (("figuras/ibirapuita.jpg", [APA do Rio Ibirapuitã, Santana do Livramento, RS], [Felipe Richter], 50%, 70%),),
)[
  #text(size: 16pt)[*Os Campos do Sul* (2015), organizado por Valério De Patta Pillar e Omara Lange, reúne pesquisadores da *Rede Campos Sulinos* em 17 capítulos e duas partes:]
  #v(4pt)
  #grid(
    columns: (1fr, 1fr),
    column-gutter: 12pt,
    text(size: 14pt, fill: apoio)[*Parte 1 · A importância dos campos* \ caps. 1–11: história, pecuária, fisionomia e biodiversidade],
    text(size: 14pt, fill: apoio)[*Parte 2 · O futuro dos campos* \ caps. 12–17: ameaças, manejo, recuperação e caminhos],
  )
  #v(10pt)
  #text(size: 14pt, weight: "bold", fill: tinta, tracking: 0.08em, upper[Nosso recorte, na Parte 2])
  #v(2pt)
  #cartoes(
    cor: palha,
    tamanho: 13pt,
    ([#text(fill: terracota)[13] · A ameaça], [Espécies exóticas invasoras]),
    ([#text(fill: verde)[16] · Cada um], [Cidadania e uso sustentável]),
    ([#text(fill: ceu)[17] · O Estado], [Políticas públicas para os campos]),
  )
]

// ---------------------------------------------------------- capítulo 13

#abertura(
  "13",
  imagem: "figuras/tojo.jpg",
  descricao: [Tojo (_Ulex europaeus_), uma das plantas invasoras do capítulo],
  autor: [Fábio Torchelsen],
  epigrafe: [A invasão de espécies exóticas nos ambientes naturais é uma das principais ameaças à perda de biodiversidade no mundo.],
)

#slide(
  cap: "13",
  titulo: [Exótica não é o mesmo que invasora],
  fonte: [Guido e Guadagnin (2015, p. 135)],
)[
  #cartoes(
    cor: terracota,
    tamanho: 16.5pt,
    ([Espécie exótica], [
      Encontrada fora da região onde ocorre naturalmente.
      - *De propósito:* comércio, lazer, ornamento, mascote.
      - *Sem querer:* com cargas, passageiros, produtos agrícolas ou animais.
    ]),
    ([Espécie invasora], [
      A exótica que, introduzida, *se reproduz e ocupa os ambientes naturais*, em geral prejudicando as espécies nativas ou o funcionamento do ecossistema.
    ]),
  )
  #v(10pt)
  #destaque(tamanho: 18pt)[O cultivo extensivo de _Pinus_ transforma campos em florestas: altera o solo, a água, a fauna e a flora, e espalha sementes sem parar sobre os campos ao redor.]
]

#slide(
  cap: "13",
  titulo: [Por que uma espécie invade?],
  fonte: [Guido e Guadagnin (2015, p. 135–136)],
)[
  #text(size: 15pt, fill: apoio)[É muito difícil prever. O sucesso de uma invasão combina vários fatores:]
  #v(4pt)
  #cartoes(
    cor: terracota,
    colunas: (1fr, 1fr, 1fr, 1fr),
    tamanho: 13pt,
    ([Ajuste climático], [Clima da região de origem parecido com o do lugar onde chegou.]),
    ([Escape dos inimigos], [Ausência de inimigos naturais e pouca riqueza nativa no lugar.]),
    ([Pressão de propágulos], [Quantas vezes e quantos indivíduos foram introduzidos.]),
    ([Ambientes humanos], [O estado de conservação do ecossistema invadido.]),
  )
  #v(10pt)
  #grid(
    columns: (1fr, 1fr),
    column-gutter: 18pt,
    destaque(tamanho: 15pt)[O melhor indicador: a espécie já ter invadido com sucesso outras regiões do planeta.],
    text(size: 14pt)[*Nos Campos Sulinos*, a invasão é facilitada pelo sobrepastoreio, pelo abandono de áreas após uso intensivo e pela introdução repetida de invasoras conhecidas, e porque a biodiversidade nativa é pouco conhecida e valorizada.],
  )
]

#slide(
  cap: "13",
  titulo: [Plantas invasoras],
  fonte: [Guido e Guadagnin (2015, p. 136–137); fotos de Anaclara Guido (Fig. 13.1)],
)[
  #grid(
    columns: (1fr,) * 4,
    column-gutter: 14pt,
    ficha("figuras/capim-annoni.jpg", [Capim-annoni], [Eragrostis plana])[
      - África; chegou por acidente nos anos 1950, misturado a sementes comerciais.
      - A invasora *mais importante* dos campos: o gado a evita, e a semente sobrevive à digestão.
    ],
    ficha("figuras/grama-bermuda.jpg", [Grama-bermuda], [Cynodon dactylon])[
      - África e Europa; trazida pelos ingleses no início do século XX, contra a erosão nas ferrovias.
      - Invade áreas muito perturbadas, sobretudo urbanas.
    ],
    ficha("figuras/senecio.jpg", [Senécio], [Senecio madagascariensis])[
      - África do Sul e Madagascar; chegou por acidente nos anos 1950.
      - *Tóxico para o gado*, pelos alcaloides das flores.
    ],
    ficha("figuras/tojo-flor.jpg", [Tojo], [Ulex europaeus])[
      - Europa; trazido de propósito nos anos 1990, como ornamental e cerca viva.
      - Arbusto espinhento de 1 a 3 m; invade beiras de estradas.
    ],
  )
]

#slide(
  cap: "13",
  titulo: [Animais invasores],
  fonte: [Guido e Guadagnin (2015, p. 137–138); fotos de Igor Coelho, Diogenes Machado, Thilanka Perera e Tiago Santos (Fig. 13.2)],
)[
  #grid(
    columns: (1fr,) * 4,
    column-gutter: 14pt,
    ficha("figuras/javali.jpg", [Javali], [Sus scrofa])[
      - Europa e Ásia; solto para alimento e caça.
      - Uma das *100 invasoras mais problemáticas* do planeta: erosão, predação, doenças.
    ],
    ficha("figuras/lebre-europeia.jpg", [Lebre europeia], [Lepus europaeus])[
      - Introduzida na Argentina em 1897; hoje do RS a MG.
      - Erradicar não parece factível: cabe manejo contínuo.
    ],
    ficha("figuras/cervo-chital-detalhe.jpg", [Cervo chital], [Axis axis])[
      - Vem do Uruguai e da Argentina e de solturas clandestinas.
      - Danifica lavouras e florestas e compete com os cervos nativos.
    ],
    ficha("figuras/ra-touro.jpg", [Rã-touro], [Lithobates catesbeianus])[
      - América do Norte; 300 casais trazidos ao Rio de Janeiro nos anos 1930, para criação.
      - Come quase tudo; os girinos competem com os nativos.
    ],
  )
]

#slide(
  cap: "13",
  titulo: [Consequências e o que fazer],
  fonte: [Guido e Guadagnin (2015, p. 138–139)],
  fotos: (("figuras/cervo-chital.jpg", [Cervo chital (_Axis axis_)], [Thilanka Perera], 45%, 50%),),
  coluna: 200pt,
)[
  #cartoes(
    cor: terracota,
    tamanho: 13pt,
    ([O que a invasão causa], [
      - Competição, predação e mudanças no ambiente.
      - Altera água, solo, biomassa, erosão e risco de incêndio.
      - Nos campos, pastagens exóticas *reduzem a riqueza nativa* e as plantas palatáveis: cai a produção vegetal e animal.
      - Benefícios iniciais viram problemas difíceis de reverter.
    ]),
    ([Como prevenir e controlar], [
      - Depois de estabelecida, é muito difícil conter: *prevenir, detectar e erradicar cedo*.
      - Valorizar as nativas e alertar a população.
      - Regular introduções; fiscalizar portos, aeroportos e fronteiras.
      - Manter os ambientes conservados e bem manejados.
    ]),
  )
]

// ---------------------------------------------------------- capítulo 16

#abertura(
  "16",
  imagem: "figuras/cima-da-serra.jpg",
  x: 55%,
  descricao: [Campos de Cima da Serra],
  autor: [Bianca Andrade],
  epigrafe: [Além das políticas públicas, as ações de caráter individual podem fazer a maior diferença e ajudar na conservação dos campos.],
)

#slide(
  cap: "16",
  titulo: [Consumo saudável e consciente],
  fonte: [Vélez-Martin et al. (2015a, p. 157–158)],
  fotos: (("figuras/para-que-lado-compadre.jpg", [Para que lado, compadre?], [Ronai Rocha]),),
  coluna: 210pt,
)[
  #text(size: 16pt)[*De onde vem a carne que você compra?* A etiqueta indica a procedência, que, enquanto não houver rastreabilidade, é um indício de como ela foi produzida.]
  #v(4pt)
  #cartoes(
    cor: verde,
    tamanho: 14pt,
    ([Norte e Centro-Oeste], [Em geral, áreas desmatadas da Amazônia ou do Cerrado, plantadas com gramíneas exóticas: *alto custo ambiental*.]),
    ([Campos nativos do Sul], [A produção não destrói a natureza e *ajuda a conservá-la*.]),
  )
  #v(8pt)
  #text(size: 14pt)[*E faz bem à saúde:* o gado que come muitas espécies nativas tem mais ômega 3 na gordura, e o leite de animais a pasto tem mais ácido linoleico conjugado (CLA).]
]

#slide(
  cap: "16",
  titulo: [Apostar na pecuária em campo nativo],
  fonte: [Vélez-Martin et al. (2015a, p. 158–159)],
  fotos: (("figuras/ovelhas-cacapava.jpg", [Caçapava do Sul, RS], [Eliege Fante]),),
  coluna: 210pt,
)[
  #destaque[A conservação dos campos em larga escala só é possível com a decisão individual e voluntária de cada proprietário rural de seguir com a atividade pastoril.]
  #v(6pt)
  - A pecuária é a atividade mais vocacionada para a região: dá *mais estabilidade* diante dos extremos do clima e das oscilações de preço de grãos e insumos.
  - Soja e milho não são hoje mais rentáveis que a pecuária em campo nativo bem manejado (cap. 12).
  - Os pecuaristas se organizam: a *Alianza del Pastizal* reúne produtores da Argentina, Brasil, Paraguai e Uruguai desde 2007; o Seminário "O Pampa e o Gado", em Lavras do Sul, acontece desde 2009.
]

#slide(
  cap: "16",
  titulo: [Manejo conservacionista],
  fonte: [Vélez-Martin et al. (2015a, p. 159–160)],
  fotos: (("figuras/campo-heterogeneo.jpg", [Campo heterogêneo, com plantas de arquiteturas distintas], [Eduardo Vélez]),),
  coluna: 220pt,
  proporcional: true,
)[
  #cartoes(
    cor: verde,
    colunas: (1fr, 1fr, 1fr),
    tamanho: 13pt,
    ([Mosaico de alturas], [
      Ajustar a carga animal ao pasto, diferir potreiros e fazer pastejo rotativo transformam um campo homogêneo num *mosaico*, bom para as aves.
    ]),
    ([Diversidade de plantas], [
      Conhecer as espécies e levar o gado a usar todas elas. O gado criado em campo diverso *aprende com as mães* a aproveitá-lo.
    ]),
    ([Diferimento], [
      Tirar o gado nos períodos críticos deixa as plantas *sementarem*, sobretudo as hibernais, que dão pasto no inverno.
    ]),
  )
  #v(10pt)
  #text(size: 13pt, fill: apoio)[*Outras ações:* introduzir sementes nativas (o próprio gado as espalha); manter touceiras, arbustos e gravatás como refúgio da fauna; controlar o excesso de arbustos e, cedo, as exóticas invasoras (cap. 13).]
]

#slide(
  cap: "16",
  titulo: [A polêmica do fogo],
  fonte: [Vélez-Martin et al. (2015a, p. 161)],
  faixa: ("figuras/queimada.jpg", [Queimada em vegetação campestre], [Valério Pillar], 40%),
)[
  #cartoes(
    cor: verde,
    tamanho: 13pt,
    ([Pesa contra], [
      - Emissões de CO#sub[2] e solo deteriorado.
      - Impede a sementação das hibernais e favorece plantas de pouco valor forrageiro.
      - Prejudica a reprodução das aves (queimadas de agosto e setembro).
    ]),
    ([Pesa a favor], [
      - Remove o pasto seco acumulado, que abafa as plantas baixas.
      - Reduz o risco de incêndios descontrolados.
      - Muitas espécies rebrotam ou germinam do banco de sementes.
    ]),
  )
  #v(10pt)
  #destaque(tamanho: 15.5pt)[A queimada não é um problema, mas o contexto e a forma como é praticada.]
  #v(2pt)
  #text(size: 12pt, fill: apoio)[Como rotina, é contraproducente; a lei só a admite com autorização do órgão ambiental.]
]

#slide(
  cap: "16",
  titulo: [Experiências na pequena e na grande propriedade],
  fonte: [Vélez-Martin et al. (2015a, p. 163–165)],
  fotos: (
    ("figuras/decio-e-irene.jpg", [Decio e Irene Pereira Franco, Caçapava do Sul, RS], [Eliege Fante], 50%, 35%),
    ("figuras/diferimento.jpg", [Diferimento na propriedade de Fernando Adauto, Lavras do Sul, RS], [Valério Pillar]),
  ),
  coluna: 190pt,
)[
  #cartoes(
    cor: verde,
    tamanho: 12.5pt,
    ([Irene e Decinho · 170 ha], [
      - Guaritas, Caçapava do Sul: ovelhas há quase 50 anos.
      - No projeto Alto Camaquã (Embrapa): sempre um potreiro vazio; menos verminose.
      - Deixaram o fogo há cerca de 20 anos.
      - Recebem turistas e estudantes nos cerros.
    ]),
    ([Fernando Adauto · Lavras do Sul], [
      - 1.300 bovinos, 50 equinos e 300 ovinos.
      - Cerca de 200 kg/ha/ano de ganho de peso vivo; mais da metade é lucro.
      - Diferimento que forma banco de sementes: azevém há mais de 30 anos sem semear.
    ]),
  )
  #v(10pt)
  #destaque(tamanho: 14.5pt)["O que destrói o campo tanto quanto o fogo é o sobrepastoreio, porque o gado não deixa sementar." (Fernando Adauto)]
]

// ---------------------------------------------------------- capítulo 17

#abertura(
  "17",
  imagem: "figuras/final-de-lida.jpg",
  x: 22%,
  descricao: [Final de lida],
  autor: [Ronai Rocha],
  epigrafe: [A Constituição Federal (art. 225) faz da defesa do meio ambiente um dever do poder público e da coletividade.],
)

#slide(
  cap: "17",
  titulo: [Unidades de Conservação],
  fonte: [Vélez-Martin et al. (2015b, p. 169)],
  fotos: (
    ("figuras/serra-geral.jpg", [Parque Nacional da Serra Geral], [Valério Pillar]),
    ("figuras/campos-de-palmas.jpg", [REVIS Campos de Palmas, PR], [Sérgio Campestrini]),
  ),
  coluna: 200pt,
)[
  #grid(
    columns: (1fr, 1fr),
    column-gutter: 12pt,
    text(size: 13pt)[*De domínio público:* Parques, Reservas Biológicas, Estações Ecológicas.],
    text(size: 13pt)[*Com propriedade privada e uso limitado:* REVIS, Monumentos Naturais, APAs, RPPNs.],
  )
  #v(8pt)
  #text(size: 14.5pt)[No Sul, as UCs foram criadas sobretudo para florestas e banhados: os campos estão *pouco representados*. Exceções:]
  #v(2pt)
  #{
    set text(size: 13pt)
    let linhas = (
      ([APA do Ibirapuitã, RS], [224 mil ha]),
      ([PN Aparados da Serra e Serra Geral, RS], [8 mil ha]),
      ([PN de São Joaquim, SC], [mais de 8 mil ha]),
      ([PN dos Campos Gerais, PR], [4,5 mil ha]),
      ([REVIS Campos de Palmas, PR], [mais de 3 mil ha]),
    )
    grid(
      columns: (1fr, auto),
      inset: (y: 3.5pt),
      stroke: (bottom: 0.5pt + palha-clara),
      ..linhas.map(((nome, area)) => (nome, text(weight: "bold", fill: ceu, area))).flatten(),
    )
  }
  #v(2pt)
  #text(size: 11pt, fill: apoio)[Área de campos em cada unidade. Novas unidades são imprescindíveis.]
]

#slide(
  cap: "17",
  titulo: [Por que manter o gado nas UCs de campo?],
  fonte: [Vélez-Martin et al. (2015b, p. 171)],
  fotos: (("figuras/acegua.jpg", [Campo com boas práticas, Aceguá, RS], [Valério Pillar]),),
  coluna: 220pt,
  proporcional: true,
)[
  #cartoes(
    cor: ceu,
    colunas: (1fr, 1fr, 1fr),
    tamanho: 13pt,
    ([Antes], [Por mais de 12 mil anos, a *megafauna* (cavalos ancestrais, preguiças gigantes, gliptodontes…) pastava os campos e os mantinha diversos. Extinguiu-se há cerca de 10 mil anos.]),
    ([Depois], [Cavalos, vacas e ovelhas, trazidos pelos europeus, devolveram o pastejo. O cavalo doméstico é da *mesma espécie* que se extinguiu aqui.]),
    ([Hoje], [Criada uma UC pública, a primeira medida é *tirar os animais*: o campo fica homogêneo e perde espécies, como perdizes e o maçarico-do-campo.]),
  )
  #v(10pt)
  #destaque(tamanho: 15pt)[Os planos de manejo deveriam manter o pastejo, com pequenas queimadas controladas. As categorias mais indicadas: Refúgio de Vida Silvestre e Área de Proteção Ambiental.]
]

#slide(
  cap: "17",
  titulo: [Incentivos ao uso sustentável],
  fonte: [Vélez-Martin et al. (2015b, p. 170–171)],
  fotos: (("figuras/icp.jpg", [Equipe da Alianza del Pastizal em treinamento para aplicar o ICP no RS], [Aníbal Parera]),),
  coluna: 220pt,
  proporcional: true,
)[
  #text(size: 14.5pt)[*O que falta:* assistência técnica, crédito, incentivos tributários, diferenciação no varejo, novos mercados e pagamento por serviços ambientais. Sem isso, grãos e celulose em alta empurram a troca da pecuária por lavouras.]
  #v(6pt)
  #{
    set text(size: 13pt)
    let marcos = (
      ([2006], [*Indicação de Procedência* "Pampa Gaúcho da Campanha Meridional" (APROPAMPA, pelo INPI).]),
      ([2014], [*ICP*, Índice de Conservação de Campos Nativos do Cone Sul (Alianza del Pastizal), reconhecido no RS pelo Decreto nº 51.882/2014.]),
      ([2014], [Primeiro remate só com animais de propriedades certificadas pelo ICP, em Lavras do Sul: preços acima dos convencionais.]),
      ([Em curso], [RS Biodiversidade ("conservar para produzir"), com a EMATER; Unidades Experimentais Participativas da Embrapa no Alto Camaquã.]),
    )
    grid(
      columns: (54pt, 1fr),
      column-gutter: 8pt,
      row-gutter: 7pt,
      ..marcos.map(((ano, texto)) => (text(weight: "bold", fill: ceu, ano), texto)).flatten(),
    )
  }
]

#slide(
  cap: "17",
  titulo: [Controle e monitoramento],
  fonte: [Vélez-Martin et al. (2015b, p. 172–173)],
)[
  #cartoes(
    cor: ceu,
    colunas: (1fr, 1fr, 1fr),
    tamanho: 13pt,
    ([Lei nº 12.651/2012], [
      Protege toda a vegetação nativa, inclusive os campos:
      - *APPs*: margens de rios e sangas, nascentes, encostas acima de 45°, topos de morro.
      - *Reserva Legal*: 20% da propriedade; a pecuária sustentável é compatível.
      - Tudo registrado no *CAR*.
    ]),
    ([Supressão de campo], [
      Converter campo nativo em lavoura, silvicultura ou pastagem cultivada depende de *autorização prévia* do órgão ambiental estadual (art. 26).

      Descumprir rende multa e sanções penais.
    ]),
    ([Lei da Mata Atlântica], [
      Lei nº 11.428/2006: os *Campos de Altitude* não podem ser suprimidos, salvo nos estágios iniciais de regeneração (Resolução CONAMA nº 423/2010).
    ]),
  )
  #v(10pt)
  #text(size: 14pt)[*Obstáculos:* órgãos sem estrutura para fiscalizar, prioridade às florestas e técnicos pouco treinados para reconhecer campos. *Caminho:* o CAR e o monitoramento por satélite, como na Amazônia.]
]

#slide(
  cap: "17",
  titulo: [Pesquisa científica],
  fonte: [Vélez-Martin et al. (2015b, p. 173)],
  fotos: (
    ("figuras/peld.jpg", [Sítio PELD em Lavras do Sul: manejo contínuo (à esquerda) e conservativo (à direita)], [Gerhard Overbeck]),
    ("figuras/amostragem.jpg", [Amostragem da vegetação campestre], [Valério Pillar]),
  ),
  coluna: 210pt,
)[
  #text(size: 15pt)[A *Rede Campos Sulinos* reúne pesquisadores de mais de vinte instituições do RS, SC e PR, com apoio do CNPq e da FAPERGS.]
  #v(6pt)
  #cartoes(
    cor: ceu,
    colunas: (1fr, 1fr, 1fr),
    tamanho: 12.5pt,
    ([SISBIOTA], [Plantas, artrópodes, anfíbios, aves e mamíferos em parcelas de 2 × 2 km, em *62 localidades*.]),
    ([PELD], [Pesquisa de longa duração: exclusão do gado × pastejo contínuo × manejo conservativo.]),
    ([PPBio], [Levantamentos padronizados em *13 localidades* de 5 × 5 km.]),
  )
]

// ---------------------------------------------------------- fechamento

#slide(
  titulo: [Síntese: três escalas de ação],
  fonte: [Pillar e Lange (2015); síntese dos apresentadores],
)[
  #cartoes(
    cor: palha,
    tamanho: 14pt,
    ([#text(fill: terracota)[13] · A ameaça], [
      Espécies invasoras avançam onde o campo é mal manejado. Depois de instaladas, quase não há volta: *prevenir* é a melhor estratégia.
    ]),
    ([#text(fill: verde)[16] · Cada um], [
      Quem consome escolhe a origem da carne; quem cria *maneja*: carga ajustada, diferimento, diversidade. A pecuária em campo nativo conserva.
    ]),
    ([#text(fill: ceu)[17] · O Estado], [
      UCs que mantenham o pastejo, *incentivos* a quem conserva, leis aplicadas e monitoradas, e pesquisa.
    ]),
  )
  #v(14pt)
  #destaque(tamanho: 17pt)[Nos três capítulos, o mesmo fio: nos campos, conservar e produzir caminham juntos, e o pastejo bem manejado faz parte da conservação.]
]

#fotografia(
  "figuras/barba-de-bode.jpg",
  x: 70%,
  descricao: [Campos de barba-de-bode, Quaraí, RS],
  autor: [Omara Lange],
)[
  #set block(spacing: 0pt)
  #block(text(size: 9pt, weight: "bold", fill: palha, tracking: 0.15em, upper[Para o debate]))
  #v(16pt)
  #set text(size: 18.5pt)
  #set par(leading: 0.45em)
  #block(below: 14pt)[Que espécies exóticas já chegaram aos campos da sua região, e como chegaram?]
  #block(below: 14pt)[Quais das práticas do capítulo 16 vocês reconhecem nas propriedades que conhecem?]
  #block[Que política pública faria mais diferença no seu território?]
]

#slide(titulo: [Referências])[
  #set text(size: 13pt)
  #set par(leading: 0.45em)
  #for r in referencias { block(below: 11pt, r) }
  #v(6pt)
  #text(size: 11pt, fill: apoio)[Todas as fotos são do livro, com o nome de cada fotógrafo. O livro está licenciado sob Creative Commons Atribuição-NãoComercial-SemDerivações 4.0 Internacional.]
]
