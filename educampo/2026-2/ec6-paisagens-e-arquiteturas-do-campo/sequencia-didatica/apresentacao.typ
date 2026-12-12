// Slides da apresentação da sequência didática para a turma da disciplina
// (procedimentos complementares do enunciado: textos e imagens
// obrigatórios). O público é o professor e os colegas da Licenciatura; a
// apresentação tem 20 minutos, divididos entre os três autores. O conteúdo
// vem do caderno (sequencia-didatica.typ), sem dado novo; as falas, os tempos
// e quem apresenta cada bloco estão nas notas (notas-de-apresentacao.typ); os
// títulos dos slides, em `slides` (_comum.typ).
//
// Formato 16:9, Carlito e a paleta de _comum.typ, a mesma do caderno. As
// fotos vêm de figuras/fotos/ (dados em _imagens.typ) e de figuras/banco/
// (dados em figuras/banco/imagens.csv), com o crédito no rodapé do slide.

#import "_comum.typ": *
#import "_imagens.typ": fotos

#set document(title: titulo, author: autores)
#set page(width: 10in, height: 5.625in, margin: 0pt)
#set text(lang: "pt", region: "br", font: "Carlito", size: 16pt, fill: tinta, hyphenate: false)
#set par(leading: 0.5em, spacing: 0.8em)
#set list(marker: text(fill: verde)[•], spacing: 0.7em)
// Com `lang: "pt"`, o Typst repetiria o hífen no início da linha seguinte.
#show link: set text(lang: "en")

#let margem = 40pt
#let banco = csv("figuras/banco/imagens.csv", row-type: dictionary)

// Número do slide, com dois dígitos, no canto inferior direito.
#let numero = context {
  let n = here().page()
  place(bottom + right, dx: -margem, dy: -18pt, text(size: 9pt, weight: "bold", fill: apoio, if n < 10 [0#n] else [#n]))
}

// Foto de figuras/fotos/ (chave de `fotos`) ou de figuras/banco/ (nome do
// arquivo), recortada para preencher a caixa.
#let foto(chave, width: 100%, height: 100%, radius: 4pt) = {
  let caminho = if chave.ends-with(".jpg") { "figuras/banco/" + chave } else { "figuras/fotos/" + chave + ".jpg" }
  box(width: width, height: height, radius: radius, clip: true,
    image(caminho, width: 100%, height: 100%, fit: "cover"))
}

// Crédito de uma foto, no formato das fichas do aluno.
#let credito(chave) = {
  if chave.ends-with(".jpg") {
    let f = banco.find(i => i.arquivo == chave)
    [#f.nome (#f.local), #f.autor, #f.ano, #f.licenca]
  } else {
    let f = fotos.at(chave)
    [#f.nome (#f.local), #f.autor, #f.ano, #f.licenca]
  }
}

// Rodapé com os créditos das fotos e dos mapas do slide.
#let creditos(chaves: (), mapa: false) = place(bottom + left, dx: margem, dy: -16pt, block(width: 100% - 2 * margem - 30pt, {
  set text(size: 7pt, fill: apoio)
  set par(leading: 0.35em)
  let partes = ()
  if chaves.len() > 0 {
    partes.push([Fotos: #chaves.map(credito).join[; ], via Wikimedia Commons])
  }
  if mapa { partes.push[Mapa: elaborado pelos autores com dados do IBGE] }
  partes.join[. ] + [.]
}))

#let capa() = page(fill: papel, {
  place(top + right, foto("campo-ibirapuita", width: 46%, height: 100%, radius: 0pt))
  place(top + left, dx: margem, dy: margem, block(width: 48%, {
    set block(spacing: 0pt)
    block(text(size: 10pt, weight: "bold", fill: verde, tracking: 0.12em, upper[Sequência didática · #etapa]))
    v(14pt)
    block(text(size: 30pt, weight: "bold", fill: tinta, par(leading: 0.3em, titulo)))
    v(14pt)
    grid(columns: (34pt,) * 3, column-gutter: 4pt, ..momentos.map(m => box(width: 34pt, height: 5pt, fill: m.cor)))
  }))
  place(bottom + left, dx: margem, dy: -margem, block(width: 48%, {
    set text(size: 10.5pt, fill: apoio)
    set par(leading: 0.4em)
    text(size: 12pt, weight: "bold", fill: tinta, autores.join(linebreak()))
    parbreak()
    [#disciplina \ #curso · UFRGS]
  }))
  place(bottom + right, dx: -6pt, dy: -5pt, text(size: 6.5pt, fill: white)[Foto: #credito("campo-ibirapuita"), via Wikimedia Commons.])
})

// Slide de título e conteúdo; o título vem de `slides`, pela posição. Com
// `momento`, uma faixa na cor do momento pedagógico do encontro; `rodape`
// recebe os créditos (`creditos`).
#let slide(n, corpo, momento: none, rodape: none) = page({
  place(top + left, dx: margem, dy: margem, block(width: 100% - 2 * margem, {
    set block(spacing: 0pt)
    let cor = if momento == none { verde } else { momentos.at(momento).cor }
    block(box(width: 26pt, height: 3pt, fill: cor))
    v(8pt)
    block(text(size: 24pt, weight: "bold", fill: tinta, slides.at(n)))
    if momento != none {
      v(6pt)
      block(text(size: 11pt, weight: "bold", fill: cor, upper(momentos.at(momento).nome)))
    }
    v(16pt)
    set block(spacing: 0.9em)
    corpo
  }))
  rodape
  numero
})

// Texto à esquerda e imagem à direita.
#let lado-a-lado(texto, imagem, proporcao: (1.1fr, 1fr), altura: 250pt) = grid(
  columns: proporcao, column-gutter: 22pt,
  texto,
  box(height: altura, imagem),
)

// ---------------------------------------------------------------- abertura

#capa()

#slide(1, lado-a-lado(
  [
    - Sequência didática de *4 encontros* de dois períodos de 50 min
    - Para o *7º ano* do Ensino Fundamental
    - Um *caderno do professor*, para os professores de Ciências de Guaíba, Eldorado do Sul, Mariana Pimentel e Barra do Ribeiro
    - Fichas do aluno para fotocopiar e um *banco de imagens*
  ],
  grid(rows: (1fr, 1fr), row-gutter: 8pt, foto("coxilhas"), foto("guaiba")),
), rodape: creditos(chaves: ("coxilhas", "guaiba")))

#slide(2, lado-a-lado(
  [
    - Os quatro municípios estão *por inteiro no Pampa* (IBGE)
    - Mas têm *matas de influência atlântica*: nas encostas dos morros e ao longo dos arroios
    - Campos, banhados e matas convivem: um *ecótono*, zona de transição entre dois biomas
  ],
  align(center + horizon, image("figuras/mapas/biomas-rs.svg", width: 100%, height: 100%, fit: "contain")),
  proporcao: (0.8fr, 1.2fr),
), rodape: creditos(mapa: true))

#slide(3, lado-a-lado(
  [
    #block(inset: (left: 10pt), stroke: (left: 3pt + palha), text(size: 15pt, style: "italic")[“Nossa noção de natureza preservada normalmente está associada à imagem de ambientes fartamente arborizados.”])
    #text(size: 11pt, fill: apoio)[Texto 1, adaptado de Bencke, Chomenko e Sant'Anna (2016)]

    - O campo nativo também é natureza a conhecer e a proteger
    - A sequência parte do *lugar onde os estudantes vivem* e dos saberes do meio rural
  ],
  grid(columns: (1fr, 1fr), column-gutter: 8pt, foto("campo-ibirapuita"), foto("itapua")),
), rodape: creditos(chaves: ("campo-ibirapuita", "itapua")))

#slide(4, {
  set text(size: 14pt)
  for h in habilidades [
    #block(below: 14pt, inset: (left: 10pt), stroke: (left: 3pt + verde))[*#h.codigo* · #h.texto]
  ]
  text(size: 11pt, fill: apoio)[Brasil (2018, p. 347)]
})

#slide(5, {
  grid(
    columns: (1fr,) * 3, column-gutter: 12pt,
    ..momentos.enumerate().map(((i, m)) => block(width: 100%, height: 190pt, fill: m.cor.lighten(85%), stroke: (top: 4pt + m.cor), inset: 12pt, {
      set par(leading: 0.4em)
      text(size: 15pt, weight: "bold", fill: m.cor, m.nome)
      v(10pt)
      set text(size: 13pt)
      for (j, e) in encontros.enumerate() {
        if e.momento == i [*Encontro #(j + 1)*: #e.tema \ ]
      }
    })),
  )
  v(8pt)
  text(size: 11pt, fill: apoio)[Delizoicov, Angotti e Pernambuco (2002)]
})

// ---------------------------------------------------------------- encontros

#slide(6, momento: encontros.at(0).momento, lado-a-lado(
  [
    - Abertura: _“O que tem mais aqui perto: campo aberto ou mato fechado?”_
    - Leitura do Texto 1 em blocos, ligando os termos às palavras de casa: _sanga_, _arroio_, _potreiro_
    - Chuva de ideias: que palavra resume o Pampa?
    - Ficha de Atividades 1
  ],
  grid(columns: (1fr, 1fr), rows: (1fr, 1fr), gutter: 8pt,
    foto("quero-quero"), foto("graxaim"), foto("butia"), foto("veado-campeiro")),
  altura: 210pt,
), rodape: creditos(chaves: ("quero-quero", "graxaim", "butia", "veado-campeiro")))

#slide(7, lado-a-lado(
  [
    - Texto 1, sobre o Pampa: adaptado de _Nosso Pampa desconhecido_
    - Texto 2, sobre a Mata Atlântica
    - Texto 3, sobre as ameaças: espécies exóticas, invasoras e monoculturas
    - Fotos com o nome e o lugar, e mapas do território
  ],
  align(center + horizon, image("figuras/mapas/aluno-rs.svg", width: 100%, height: 100%, fit: "contain")),
  proporcao: (0.8fr, 1.2fr),
), rodape: creditos(mapa: true))

#slide(8, momento: encontros.at(1).momento, lado-a-lado(
  [
    - Leitura do Texto 2 em blocos
    - Em grupo: um painel do que acontece no bioma em cada estação
    - Círculo de diálogo: os serviços da natureza e o “alerta vermelho”
    - Tarefa de casa: o que os estudantes já conhecem da região
  ],
  grid(columns: (1fr, 1fr), column-gutter: 8pt, foto("epifitas"), foto("tucano")),
  altura: 210pt,
), rodape: creditos(chaves: ("epifitas", "tucano")))

#slide(9, momento: encontros.at(2).momento, lado-a-lado(
  [
    - Entorno da escola, a pé: mata ciliar e campo nativo
    - Caderno de campo: o _Diário de Expedição Científica_
    - Investigação do solo e do sub-bosque
    - Identificação das árvores, com fotos e só folhas caídas
  ],
  grid(columns: (1fr, 1fr), rows: (1fr, 1fr), gutter: 8pt,
    foto("figueira"), foto("araca"), foto("guajuvira"), foto("camboata-vermelho")),
  altura: 185pt,
), rodape: creditos(chaves: ("figueira", "araca", "guajuvira", "camboata-vermelho")))

#slide(10, momento: encontros.at(3).momento, lado-a-lado(
  [
    - _“Toda árvore que vemos na rua ou na mata faz bem para a natureza?”_
    - Relatos da saída de campo e leitura do Texto 3
    - Quadro: nativas, exóticas e exóticas invasoras
    - Floresta nativa e plantio de pínus: o “deserto verde”
  ],
  grid(columns: (1fr, 1fr), column-gutter: 8pt, foto("eucaliptos-na-paisagem.jpg"), foto("lavoura-de-soja.jpg")),
  altura: 210pt,
), rodape: creditos(chaves: ("eucaliptos-na-paisagem.jpg", "lavoura-de-soja.jpg")))

// ---------------------------------------------------------------- fechamento

#slide(11, {
  set text(size: 14pt)
  grid(
    columns: (1fr, 1fr), column-gutter: 24pt,
    [
      *O que se avalia*
      - Participação
      - Cadernos de campo
      - Ficha de Atividades 1
      - Tarefa de casa de preparação para a saída
    ],
    [
      *Critérios*
      - Participação e envolvimento nas aulas
      - Registro e compreensão dos conceitos
      - Atividade prática de campo
    ],
  )
})

#slide(12, lado-a-lado(
  [
    - Passo a passo de cada encontro, com tempos
    - Quadros “Para o professor”
    - Fundamentação: bioma, ecossistema, ecótono, endemismo e serviços ambientais
    - Roteiro de campo adaptável a cada escola
    - Banco de imagens com créditos e licenças livres
  ],
  align(center + horizon, image("figuras/mapas/biomas-brasil.svg", width: 100%, height: 100%, fit: "contain")),
), rodape: creditos(mapa: true))

#slide(13, {
  set text(size: 18pt)
  for q in (
    [Como a saída de campo pode se adaptar a uma escola sem mata ou campo nativo por perto?],
    [Que saberes das famílias do campo podem entrar nas conversas sobre o Pampa?],
  ) [
    #block(below: 18pt, inset: (left: 12pt, y: 4pt), stroke: (left: 3pt + palha), q)
  ]
})

// Só as obras citadas nos slides.
#slide(14, {
  set text(size: 11pt)
  set par(leading: 0.4em, spacing: 0.9em)
  for r in ("bencke2016", "brasil2018", "delizoicov2002", "ibge2019", "ibgemalhas") [
    #referencias.at(r)

  ]
})
