// Banco de imagens de apoio ao professor, entregue junto com o caderno da
// sequência didática (pedido da Juliane, 10 dez. 2026). Cada imagem traz o
// nome, o local, o crédito e o nome do arquivo na pasta que acompanha o
// banco, com as imagens em resolução cheia.
//
// Os dados vêm de figuras/banco/imagens.csv, gerado com as cópias reduzidas
// das imagens por scripts/montar-banco.py a partir de figuras/candidatas/
// (imagens-candidatas.md). Os dois mapas do caderno (figuras/mapas/) abrem a
// seção de mapas.

#import "_comum.typ": *

#let titulo-banco = "Banco de imagens"
#set document(title: titulo-banco + ": " + titulo, author: autores)

#let margem = 18mm
#let titulo-curto = [Os biomas do Rio Grande do Sul · Banco de imagens]

#set page(
  paper: "a4",
  margin: (x: margem, top: margem, bottom: 22mm),
  footer: context {
    let n = here().page()
    if n > 1 {
      set text(size: 8.5pt, fill: apoio)
      line(length: 100%, stroke: 0.4pt + apoio.lighten(50%))
      v(-4pt)
      grid(columns: (1fr, auto), titulo-curto, str(n))
    }
  },
)
#set text(lang: "pt", region: "br", font: "Carlito", size: 11pt, fill: tinta, hyphenate: false)
#set par(justify: true, leading: 0.65em, spacing: 1em)
#set list(marker: text(fill: verde)[•], spacing: 0.6em)
// Com `lang: "pt"`, o Typst repetiria o hífen no início da linha seguinte.
#show link: set text(lang: "en")

#show heading.where(level: 1): it => {
  pagebreak(weak: true)
  block(below: 12pt, sticky: true, {
    set block(spacing: 0pt)
    block(box(width: 30pt, height: 3.5pt, fill: verde))
    v(8pt)
    block(text(size: 20pt, weight: "bold", fill: tinta, it.body))
  })
}
#show heading.where(level: 2): it => block(above: 16pt, below: 8pt, sticky: true, text(size: 13pt, weight: "bold", fill: verde, it.body))

#let imagens = csv("figuras/banco/imagens.csv", row-type: dictionary)

// Ficha de uma imagem: a imagem inteira, sem recorte, numa caixa de altura
// fixa, e abaixo o nome, o local, o crédito e o arquivo.
#let ficha(arquivo, nome, local, credito, nome-arquivo, observacao: "") = block(
  breakable: false, width: 100%, below: 0pt, {
    box(width: 100%, height: 50mm, fill: papel, radius: 3pt, clip: true,
      align(center + horizon, image(arquivo, width: 100%, height: 100%, fit: "contain")))
    block(above: 5pt, {
      set par(justify: false, leading: 0.42em, spacing: 0.4em)
      text(size: 10pt, weight: "bold", nome)
      if local != "" { text(size: 9pt, fill: apoio)[ · #emph(local)] }
      parbreak()
      text(size: 8pt, fill: apoio, credito)
      parbreak()
      text(size: 8pt, fill: apoio)[Arquivo: #raw(nome-arquivo)]
      if observacao != "" {
        parbreak()
        text(size: 8pt, fill: terracota, observacao)
      }
    })
  },
)

#let grade(..fichas) = grid(columns: (1fr, 1fr), column-gutter: 12pt, row-gutter: 14pt, ..fichas)

#let fichas-do-tema(tema) = grade(..imagens.filter(i => i.tema == tema).map(i => ficha(
  "figuras/banco/" + i.arquivo,
  i.nome,
  i.local,
  [Foto: #i.autor (#i.ano), #i.licenca, via Wikimedia Commons. #link(i.pagina)[Página do arquivo.]],
  i.na_pasta,
  observacao: i.observacao,
)))

// Temas, na ordem do banco, com o encontro em que cada um ajuda.
#let temas = (
  ("Mapas", [Para a visão geral e os Encontros 1 e 2.]),
  ("Paisagens do Pampa", [Para o Encontro 1 e o Texto 1.]),
  ("Paisagens da região e da Mata Atlântica", [Para o Encontro 2 e o Texto 2.]),
  ("Fauna do Pampa", [Animais citados no Texto 1 (Encontro 1).]),
  ("Fauna da Mata Atlântica", [Animais citados no Texto 2 (Encontro 2).]),
  ("Flora do Pampa", [Plantas citadas no Texto 1, para o Encontro 1 e a saída de campo (Encontro 3).]),
  ("Árvores da região", [Árvores citadas nos Textos 2 e 3, para o Encontro 2 e a saída de campo (Encontro 3).]),
  ("Ameaças", [Para o Encontro 4 e o Texto 3.]),
)

// ---------------------------------------------------------------- capa

#page(footer: none, margin: 0pt, {
  place(top + left, block(width: 100%, height: 70mm, fill: papel))
  place(top + left, dx: margem, dy: 18mm, {
    box(image("figuras/logo-educampo-sem-fundo.png", height: 2.4cm))
    h(10pt)
    box(image("figuras/logo-ufrgs-sem-fundo.png", height: 2.2cm))
  })
  place(top + left, dx: margem, dy: 90mm, block(width: 100% - 2 * margem, {
    set block(spacing: 0pt)
    block(text(size: 11pt, weight: "bold", fill: verde, tracking: 0.14em, upper[Sequência didática · Banco de imagens]))
    v(14pt)
    block(text(size: 34pt, weight: "bold", par(leading: 0.3em, titulo)))
    v(14pt)
    block(text(size: 14pt, fill: apoio)[Imagens de apoio ao professor])
    v(30pt)
    grid(columns: (40pt,) * 3, column-gutter: 4pt, ..momentos.map(m => box(width: 40pt, height: 6pt, fill: m.cor)))
  }))
  place(bottom + left, dx: margem, dy: -margem, block(width: 100% - 2 * margem, {
    set text(size: 10pt, fill: apoio)
    set par(justify: false, leading: 0.5em)
    text(size: 12pt, weight: "bold", fill: tinta, autores.join[ · ])
    parbreak()
    [Trabalho da disciplina #disciplina, \ #curso, UFRGS. Docente: #docente. \ 2026]
  }))
})

// ---------------------------------------------------------------- como usar

= Como usar este banco

Este banco reúne imagens para projetar ou imprimir nas aulas da sequência didática: mapas, paisagens, animais e plantas do Pampa e da Mata Atlântica e exemplos das ameaças aos dois biomas. Acompanha o caderno do professor e segue a ordem dos encontros.

Cada imagem traz o que mostra, onde foi feita, o crédito e o nome do arquivo. Os arquivos, em resolução cheia, estão na pasta que acompanha este banco, com os mesmos nomes; a lista `imagens.csv`, na mesma pasta, traz os créditos de todos.

== Licenças e créditos

Quase todas as imagens são do Wikimedia Commons, com licenças livres que permitem usá-las em aula, imprimi-las e projetá-las:

- *CC BY* pede que se dê o crédito: autor, ano e licença;
- *CC BY-SA* pede o crédito e que uma obra feita a partir da imagem (uma montagem, um cartaz) seja compartilhada pela mesma licença;
- *CC0* dispensa o crédito, mas convém dá-lo.

Ao usar uma imagem num slide ou num material impresso, copie o crédito que está abaixo dela.

== Onde as imagens foram feitas

Muitas fotos não são do Rio Grande do Sul: algumas espécies do Pampa foram fotografadas no Uruguai, na Argentina ou em outros estados. O local aparece ao lado do nome. Fotos feitas pela turma na saída de campo podem substituí-las e enriquecer o banco.

// ---------------------------------------------------------------- temas

#for (tema, uso) in temas [
  #heading(level: 1, tema)
  #text(fill: apoio, uso)

  #if tema == "Mapas" {
    grade(
      ficha("figuras/mapas/biomas-brasil.svg", [Biomas do Brasil], "", [Elaborado pelos autores com dados do IBGE (biomas 1:250 000, 2019; malhas geográficas).], "biomas-brasil.svg"),
      ficha("figuras/mapas/biomas-rs.svg", [Biomas do Rio Grande do Sul], "", [Com Guaíba, Eldorado do Sul, Mariana Pimentel e Barra do Ribeiro em destaque. Elaborado pelos autores com dados do IBGE (biomas 1:250 000, 2019; malhas geográficas).], "biomas-rs.svg"),
    )
    v(14pt)
  }
  #fichas-do-tema(tema)
]
