// Sequência didática para o 7º ano do Ensino Fundamental sobre os biomas do
// Rio Grande do Sul, Pampa e Mata Atlântica, a partir da realidade do
// território do Inventário da Realidade. Os dados comuns estão em _comum.typ.
//
// O documento é um caderno do professor, para os professores de Ciências da
// Natureza das redes públicas e privadas do território (procedimentos
// complementares do enunciado: o material deve ser impresso e divulgado para
// professores da região), em impressão colorida. Por isso não segue o leiaute
// de trabalho acadêmico de ../../../ABNT.md; as citações e as referências
// continuam na ABNT.
//
// Organização: capa com a identificação do trabalho; apresentação e modo de
// usar; visão geral dos encontros e da BNCC; texto de fundamentação para o
// professor; uma ficha por encontro (`ficha-encontro`), com o passo a passo
// (`passos`) e quadros de apoio (`para-o-professor`); a avaliação; as fichas
// do aluno, para fotocopiar (`ficha-aluno`); e as referências. As seções
// seguem os requisitos do enunciado (README.md).
//
// Os textos das propostas da Juliane e do Alexandre estão transcritos no
// próprio caderno, sem alterações na redação. Os trechos por escrever estão marcados com `a-fazer`.

#import "_comum.typ": *
#import "_caderno-de-campo.typ" as caderno-de-campo
#import "_imagens.typ": fotos

#set document(title: titulo, author: autores)

#let margem = 20mm
#let titulo-curto = [Os biomas do Rio Grande do Sul · Caderno do professor]

#set page(
  paper: "a4",
  margin: (x: margem, top: margem, bottom: 24mm),
  // Rodapé com o título e o número da página, menos na capa.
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
#set text(lang: "pt", region: "br", font: "Carlito", size: 11.5pt, fill: tinta, hyphenate: false)
#set par(justify: true, leading: 0.65em, spacing: 1em)
#set list(marker: text(fill: verde)[•], spacing: 0.6em)
#set enum(spacing: 0.6em)
// Com `lang: "pt"`, o Typst repetiria o hífen no início da linha seguinte.
#show link: set text(lang: "en")

// Seção primária: em nova página, com um fio verde acima do título.
#show heading.where(level: 1): it => {
  pagebreak(weak: true)
  block(below: 16pt, sticky: true, {
    set block(spacing: 0pt)
    block(box(width: 30pt, height: 3.5pt, fill: verde))
    v(8pt)
    block(text(size: 22pt, weight: "bold", fill: tinta, it.body))
  })
}
#show heading.where(level: 2): it => block(above: 18pt, below: 8pt, sticky: true, text(size: 14pt, weight: "bold", fill: verde, it.body))

// Quadro de apoio ao professor: conceitos, dicas e cuidados, com uma faixa
// verde à esquerda.
#let para-o-professor(corpo) = block(
  above: 12pt,
  below: 12pt,
  width: 100%,
  fill: papel,
  stroke: (left: 3pt + verde),
  inset: (x: 12pt, y: 10pt),
  {
    set text(size: 10.5pt)
    block(below: 6pt, text(weight: "bold", fill: verde)[Para o professor])
    corpo
  },
)

// Tabela-resumo com cabeçalho colorido. Os argumentos vão para `table`.
#let resumo(cor: verde, ..tabela) = {
  set text(size: 10pt)
  set par(justify: false)
  show table.cell.where(y: 0): set text(weight: "bold", fill: white)
  table(
    stroke: 0.5pt + apoio.lighten(40%),
    inset: 6pt,
    fill: (_, y) => if y == 0 { cor } else if calc.even(y) { papel },
    ..tabela,
  )
}

// Cabeçalho de cada encontro: faixa na cor do momento pedagógico, com o
// número, o tema, o momento e a duração.
#let ficha-encontro(n, e) = {
  let m = if e.momento == none { none } else { momentos.at(e.momento) }
  let cor = if m == none { apoio } else { m.cor }
  heading(level: 1, outlined: true, bookmarked: true)[Encontro #n: #e.tema]
  block(below: 14pt, width: 100%, fill: cor, inset: (x: 12pt, y: 8pt), radius: 2pt, {
    set text(fill: white, size: 10.5pt, weight: "bold")
    grid(
      columns: (1fr, auto),
      if m == none [Momento pedagógico a definir] else [#m.nome],
      [2 períodos de 50 min],
    )
  })
}

// Passo a passo do encontro: tempo previsto e atividade, em pares.
#let passos(..itens) = resumo(
  columns: (auto, 1fr),
  [Tempo], [Atividade],
  ..itens,
)

// ---------------------------------------------------------------- imagens

// Fotos usadas na ficha do aluno em curso, para os créditos no fim dela.
#let fotos-usadas = state("fotos-usadas", ())

// Foto de `fotos` (_imagens.typ), recortada para preencher a caixa.
#let foto(chave, width: 100%, height: auto, radius: 3pt) = {
  fotos-usadas.update(us => if chave in us { us } else { us + (chave,) })
  box(width: width, height: height, radius: radius, clip: true,
    image("figuras/fotos/" + chave + ".jpg", width: 100%, height: 100%, fit: "cover"))
}

// Faixa de foto na largura da página, com o que mostra e onde, por cima.
#let faixa(chave, height: 52mm) = block(above: 12pt, below: 12pt, {
  let f = fotos.at(chave)
  foto(chave, height: height)
  place(bottom + left, dx: 8pt, dy: -8pt, box(
    fill: tinta.transparentize(35%), radius: 2pt, inset: (x: 6pt, y: 3pt),
    text(size: 8pt, fill: white)[#f.nome · #f.local],
  ))
})

// Legenda de foto: o que mostra e onde.
#let legenda-foto(chave) = block(above: 4pt, {
  let f = fotos.at(chave)
  set text(size: 8pt, fill: apoio)
  set par(justify: false, leading: 0.45em)
  [#f.nome, ]
  text(style: "italic", f.local)
  [.]
})

// Fotos lado a lado, com legenda.
#let fotos-lado-a-lado(..chaves, height: 50mm) = block(breakable: false, above: 10pt, below: 12pt,
  grid(
    columns: (1fr,) * chaves.pos().len(), column-gutter: 10pt,
    ..chaves.pos().map(k => { foto(k, height: height); legenda-foto(k) }),
  ))

// Foto ao lado de um parágrafo, com legenda.
#let ao-lado(chave, corpo, largura: 52mm, altura: 74mm) = grid(
  columns: (1fr, largura), column-gutter: 12pt,
  corpo,
  { foto(chave, height: altura); legenda-foto(chave) },
)

// Mapa ao lado de um parágrafo, com legenda e crédito. Os mapas das fichas
// do aluno são versões simplificadas dos do caderno (scripts/gerar-mapas.py).
#let mapa-ao-lado(arquivo, corpo, legenda, largura: 60mm) = grid(
  columns: (1fr, largura), column-gutter: 12pt,
  corpo,
  {
    image("figuras/mapas/" + arquivo, width: 100%)
    block(above: 4pt, {
      set text(size: 8pt, fill: apoio)
      set par(justify: false, leading: 0.45em)
      legenda
      [ Mapa elaborado pelos autores com dados do IBGE.]
    })
  },
)

// Quadro de "guia de campo": fotos redondas com o nome e onde foram feitas.
#let galeria(titulo, chaves, colunas: 6, diametro: 23mm) = block(
  breakable: false, above: 10pt, below: 12pt, width: 100%,
  fill: papel, radius: 3pt, inset: (x: 10pt, top: 9pt, bottom: 10pt),
  {
    block(below: 9pt, text(size: 9pt, weight: "bold", fill: verde, tracking: 0.06em, upper(titulo)))
    grid(
      columns: (1fr,) * colunas, row-gutter: 9pt,
      ..chaves.map(k => {
        let f = fotos.at(k)
        set align(center)
        set par(justify: false, leading: 0.35em, spacing: 0.3em)
        box(stroke: 1.5pt + white, radius: 50%, foto(k, width: diametro, height: diametro, radius: 50%))
        v(3pt)
        text(size: 8.5pt, weight: "bold", f.nome)
        linebreak()
        text(size: 7pt, fill: apoio, f.local)
      }),
    )
  },
)

// Ficha do aluno, para fotocopiar: em página própria, com campos para nome e
// turma. `fontes` traz os nomes, em `referencias` (_comum.typ), das obras que
// a ficha usa: como a ficha circula sozinha, as referências vão no fim dela,
// assim como os créditos das fotos. `abertura` é uma foto de `fotos` e a
// altura da faixa em que ela abre a ficha. Com `identificacao: false`, o
// cabeçalho não traz os campos de nome e turma, para fichas que têm os seus.
#let ficha-aluno(titulo, corpo, fontes: (), abertura: none, identificacao: true) = {
  pagebreak(weak: true)
  block(width: 100%, below: 14pt, stroke: (bottom: 1pt + verde), inset: (bottom: 6pt), {
    set text(size: 9pt, fill: apoio)
    grid(
      columns: (1fr, auto),
      text(weight: "bold", fill: verde, tracking: 0.1em, upper[Ficha do aluno]),
      if identificacao [Nome: #box(width: 150pt, stroke: (bottom: 0.5pt)) #h(8pt) Turma: #box(width: 40pt, stroke: (bottom: 0.5pt))],
    )
  })
  block(below: 12pt, text(size: 18pt, weight: "bold", titulo))
  fotos-usadas.update(())
  if abertura != none { faixa(abertura.at(0), height: abertura.at(1)) }
  corpo
  context {
    let usadas = fotos-usadas.get()
    if fontes.len() > 0 or usadas.len() > 0 {
      block(above: 18pt, width: 100%, stroke: (top: 0.5pt + apoio.lighten(40%)), inset: (top: 6pt), {
        set text(size: 8.5pt, fill: apoio)
        set par(justify: false, leading: 0.45em, spacing: 0.8em)
        if fontes.len() > 0 {
          text(weight: "bold")[#if fontes.len() == 1 [Referência] else [Referências]]
          for f in fontes {
            parbreak()
            referencias.at(f)
          }
        }
        if usadas.len() > 0 {
          parbreak()
          set text(size: 7.5pt)
          text(weight: "bold")[Fotos] + [: ]
          usadas.map(k => {
            let f = fotos.at(k)
            [#f.nome (#f.local), #f.autor, #f.ano, #f.licenca]
          }).join([; ])
          [. Fotos do Wikimedia Commons, recortadas.]
        }
      })
    }
  }
}

// ---------------------------------------------------------------- capa

#page(footer: none, margin: 0pt, {
  // Faixa de cor no alto, com os logotipos.
  place(top + left, block(width: 100%, height: 70mm, fill: papel))
  place(top + left, dx: margem, dy: 18mm, {
    box(image("figuras/logo-educampo-sem-fundo.png", height: 2.4cm))
    h(10pt)
    box(image("figuras/logo-ufrgs-sem-fundo.png", height: 2.2cm))
  })
  place(top + left, dx: margem, dy: 90mm, block(width: 100% - 2 * margem, {
    set block(spacing: 0pt)
    block(text(size: 11pt, weight: "bold", fill: verde, tracking: 0.14em, upper[Sequência didática · Caderno do professor]))
    v(14pt)
    block(text(size: 34pt, weight: "bold", par(leading: 0.3em, titulo)))
    v(14pt)
    block(text(size: 14pt, fill: apoio)[Para o #etapa])
    v(30pt)
    // Faixa com as cores dos três momentos.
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

// ---------------------------------------------------------------- abertura

= Apresentação

// Texto impessoal, para todos os professores de Ciências da Natureza do
// território (README.md). A ligação com a Educação do Campo (requisito b) é
// partir da realidade do território. As afirmações sobre a região resumem os
// Textos 1 e 2; nada aqui traz dado novo.
Este caderno se destina aos #publico. Ele traz uma sequência didática de quatro encontros para o 7º ano do Ensino Fundamental sobre os dois biomas do Rio Grande do Sul: o Pampa e a Mata Atlântica.

A sequência parte do lugar onde os estudantes vivem. Como mostram os textos de leitura, a nossa região está oficialmente no Pampa, mas recebe forte influência da Mata Atlântica: os campos e os banhados convivem com as matas das encostas dos morros e das margens dos arroios. Essa zona de transição entre dois biomas, o ecótono, torna a região muito rica em biodiversidade, e é ela que os estudantes vão reconhecer nas leituras, na saída de campo e na conversa sobre as ameaças aos biomas.

A saída de campo do terceiro encontro percorre lugares próximos à escola, acessíveis a pé. O roteiro cita os de uma escola do território, como a mata ciliar do Arroio do Petim; cada escola pode trocá-los por lugares equivalentes do seu entorno: uma mata ciliar, uma área de campo nativo, uma paisagem onde se vejam os dois biomas.

== Como usar este caderno

A sequência se organiza pelos três momentos pedagógicos (Delizoicov; Angotti; Pernambuco, 2002). Na *problematização inicial*, o professor apresenta questões e situações reais que os estudantes conhecem e vivem, e eles expõem o que pensam sobre elas. Na *organização do conhecimento*, sob a orientação do professor, estudam-se os conhecimentos científicos necessários para compreender essas situações. Na *aplicação do conhecimento*, os estudantes usam o que aprenderam para analisar e interpretar tanto as situações iniciais quanto outras que possam ser explicadas pelo mesmo conhecimento. Neste caderno, cada momento tem uma cor:

#grid(
  columns: (1fr,) * 3,
  column-gutter: 8pt,
  ..momentos.map(m => block(width: 100%, fill: m.cor, inset: 8pt, radius: 2pt, text(size: 10pt, weight: "bold", fill: white, m.nome))),
)

A visão geral resume os encontros, as habilidades da BNCC, o objetivo e as estratégias da sequência. Cada encontro tem a sua ficha, com o momento pedagógico, os objetivos, os materiais e um passo a passo com o tempo previsto para cada atividade; os quadros "Para o professor" trazem conceitos, cuidados e sugestões. Depois dos encontros vem a avaliação, com os seus critérios.

No fim do caderno ficam as fichas do aluno, para fotocopiar: os três textos de leitura, a tarefa de casa de preparação para a saída de campo e o caderno de campo. Como cada ficha circula sozinha, ela traz as próprias referências e os créditos das fotos.

= Visão geral

== Os quatro encontros

#resumo(
  columns: (auto, 1fr, auto),
  [Encontro], [Tema], [Momento],
  ..encontros.enumerate().map(((i, e)) => (
    [#(i + 1)],
    e.tema,
    if e.momento == none [a definir] else { momentos.at(e.momento).nome },
  )).flatten(),
)

== Habilidades da BNCC

A sequência mobiliza as habilidades de Ciências do 7º ano a seguir (Brasil, 2018, p. 347).

#resumo(
  columns: (auto, 1fr),
  [Código], [Habilidade],
  ..habilidades.map(h => ([*#h.codigo*], h.texto)).flatten(),
)

== Objetivo

Possibilitar que o estudante reconheça as principais características desses biomas em relação ao clima, espécies animais e vegetais, principais relações ecológicas, sua fisionomia e localização geográfica. Relacionar os conhecimentos adquiridos com o ambiente onde vivem e trazer suas percepções para compor os conhecimentos sobre os biomas regionais (região centro-sul do Rio Grande do Sul e Costa Doce da Laguna dos Patos). Identificar e reconhecer as principais ameaças a esses biomas.

== Estratégias

Ao longo da sequência:

- desenvolver um pequeno texto como base para trabalhar em cada aula
- elaborar um caderno de campo com os alunos
- utilizar vídeos de até 10 minutos nas aulas expositivas
- trazer livros sobre cada bioma, que contenham muitas ilustrações
- trabalhar com 2 a 4 grupos, dependendo do tamanho da turma
- fazer apresentação em slides para expor uma grande variedade de imagens sobre os biomas

= Os biomas da nossa região

// Texto de fundamentação para o professor (requisito c do enunciado): os
// conceitos científicos que os textos de leitura usam sem definir. Não repete
// o conteúdo dos Textos 1 e 2. Fontes: Bencke; Chomenko; Sant'Anna (2016),
// Pillar et al. (2009), IBGE e legislação, conferidas em 10 dez. 2026
// (comentários em _comum.typ). Os textos de leitura chamam de "serviços
// ambientais" o que Bencke e a Lei 14.119/2021 chamam de "serviços
// ecossistêmicos"; o texto abaixo explica a diferença.
Os textos de leitura dos estudantes descrevem o Pampa e a Mata Atlântica e usam, sem defini-los, alguns termos científicos. Esta seção os explica para o professor, para que a conversa em sala vá além da leitura.

== Bioma, ecossistema e fisionomia

*Bioma* é, para o IBGE, um grande conjunto de vida vegetal e animal caracterizado pelo tipo de vegetação dominante (IBGE, [s. d.]b). O conceito une o de ecossistema, mais usado pelos biólogos, ao de paisagem, mais usado pelos geógrafos, e designa unidades geográficas contínuas, ainda que compostas por uma miríade de ecossistemas (Suertegaray; Silva, 2009, p. 44). O Brasil tem seis biomas continentais (IBGE, [s. d.]b). O Pampa só foi reconhecido oficialmente como bioma em 2004; até então era tratado como parte da Mata Atlântica, sob o nome de Campos Sulinos (Bencke; Chomenko; Sant'Anna, 2016, p. 17).

*Ecossistema* é um complexo dinâmico de comunidades de plantas, animais e microrganismos e do seu meio inorgânico, que interagem como uma unidade funcional (Brasil, 1998). Um bioma reúne muitos ecossistemas: o Pampa é um mosaico de campos de vários tipos, formações arbustivas, florestas e áreas úmidas, com predomínio dos campos, e as áreas mais acidentadas tendem a ter florestas e as mais planas, campos (Bencke; Chomenko; Sant'Anna, 2016, p. 66).

A *fisionomia* da vegetação é o que os estudantes vão descrever na saída de campo. A de um campo se caracteriza, entre outros aspectos, pela altura do estrato herbáceo (gramíneas e demais ervas), pelo número de camadas de vegetação, pela quantidade de plantas lenhosas, pelo percentual de solo descoberto e pelo hábito das gramíneas dominantes; o solo, o clima e o relevo também a definem, e ela varia ao longo do ano e com o manejo (Bencke; Chomenko; Sant'Anna, 2016, p. 62).

== Ecótono: o encontro de dois biomas

Entre dois tipos de vegetação costumam existir comunidades em que as floras se interpenetram: são os *ecótonos*, ou áreas de tensão ecológica. Não se confundem com os encraves, em que cada área mantém a sua identidade, sem se misturar. Como no ecótono as espécies de um e de outro tipo aparecem dispersas e misturadas, o contato é difícil de delimitar (IBGE, 2012, p. 141 do arquivo PDF). A linha que separa dois biomas num mapa é, portanto, uma simplificação.

No Rio Grande do Sul, o Pampa fica numa faixa de transição entre as zonas temperada e tropical e recebe marcante influência dos biomas florestais do norte. A vertente oriental da Serra do Sudeste, prolongamento da Mata Atlântica, já foi coberta por floresta estacional semidecidual, hoje fragmentada, e as matas de galeria, ao longo dos rios, avançam sobre os campos como "pontas de lança" (Bencke; Chomenko; Sant'Anna, 2016, p. 67). Na floresta estacional semidecidual, o inverno frio da zona subtropical provoca a queda parcial da folhagem: em geral, de 20% a 50% das árvores do conjunto florestal perdem as folhas (IBGE, 2012, p. 93 do arquivo PDF).

Na lista oficial do IBGE do bioma predominante em cada município, Guaíba, Eldorado do Sul, Mariana Pimentel e Barra do Ribeiro constam como Pampa (IBGE, 2024), e, sobre o mapa dos biomas na escala 1:250 000, o território dos quatro cai por inteiro no Pampa (IBGE, 2019). A região é, portanto, oficialmente campestre, mas com florestas de influência atlântica: um ecótono.

// Mapas desenhados pelos autores com os dados do IBGE (scripts/gerar-mapas.py).
#block(above: 14pt, below: 14pt, breakable: false, {
  grid(
    columns: (1fr, 1.25fr), column-gutter: 14pt, align: bottom,
    image("figuras/mapas/biomas-brasil.svg", width: 100%),
    image("figuras/mapas/biomas-rs.svg", width: 100%),
  )
  block(above: 6pt, {
    set text(size: 8.5pt, fill: apoio)
    set par(justify: false, leading: 0.45em)
    [Os biomas no Brasil e no Rio Grande do Sul, com os municípios de Guaíba, Eldorado do Sul, Mariana Pimentel e Barra do Ribeiro em destaque. Elaborado pelos autores com dados de IBGE (2019; [s. d.]a).]
  })
})

== Endemismo

Uma espécie é *endêmica* quando só ocorre em determinada área e não existe em nenhum outro lugar do planeta. O Pampa tem muitas espécies endêmicas, em especial de gramíneas (Bencke; Chomenko; Sant'Anna, 2016, p. 61). O endemismo, porém, sempre se refere a uma área: das 86 espécies ameaçadas do bioma, 19 são endêmicas do Rio Grande do Sul, entre elas 14 peixes anuais (Bencke; Chomenko; Sant'Anna, 2016, p. 72). Ao usar o termo em sala, vale perguntar: endêmica de onde?

== Serviços ambientais

Os *serviços ambientais* são as funções reguladoras dos ciclos de matéria e energia que os ecossistemas cumprem e de que dependem a manutenção da qualidade de vida e do ambiente (Tornquist; Bayer, 2009, p. 122). Nos textos de leitura, o termo nomeia benefícios como a purificação da água, o controle da erosão e a estocagem de carbono, que Bencke, Chomenko e Sant'Anna (2016, p. 19) chamam de serviços ecossistêmicos. A Lei nº 14.119/2021 distingue os dois termos: *serviços ecossistêmicos* são os benefícios relevantes que os ecossistemas geram para a sociedade, e *serviços ambientais*, as atividades, individuais ou coletivas, que favorecem a manutenção, a recuperação ou a melhoria desses serviços (Brasil, 2021, art. 2º, II e III). Vale avisar os estudantes dessa diferença de uso.

// ---------------------------------------------------------------- encontros

// Conteúdo de cada encontro, na ordem de `encontros` (_comum.typ). `passos`
// alterna tempo e atividade. `objetivos` e `professor` (o quadro "Para o
// professor") são opcionais: sem eles, o encontro mostra o que falta fazer.
// `complementares`, também opcional, traz materiais indicados como
// complemento, que o passo a passo não usa.
// Os encontros 3 e 4 juntam a proposta da Juliane e a do Alexandre: da Aula 3
// dele, a preparação (sem a entrega da Ficha de Investigação, trocada pelo
// caderno de campo), os cuidados e a investigação no campo; das Aulas 1 e 2,
// a problematização, o quadro comparativo e a comparação entre floresta
// nativa e plantio de pínus.
#let conteudo = (
  (
    // Objetivos do Encontro 1 escritos pelo Alexandre.
    objetivos: [Após a leitura e análise do texto, espera-se que os alunos compreendam a complexidade ecológica do Bioma Pampa, superando a concepção reducionista de que a preservação ambiental restringe-se aos ambientes densamente florestados. Objetiva-se que os estudantes identifiquem as características fitofisionômicas dos campos sulinos, as adaptações morfofisiológicas da flora nativa à restrição hídrica, às baixas temperaturas e ao pastoreio, bem como o papel ecológico do manejo pecuário sustentável na manutenção dessas paisagens. Ademais, busca-se que reconheçam a região inserida nos municípios de Guaíba, Eldorado do Sul, Mariana Pimentel e Barra do Ribeiro como um ecótono — zona de transição biogeográfica entre o Pampa e a Mata Atlântica —, articulando os conhecimentos científicos aos saberes empíricos do meio rural, de modo a promover a valorização da sociobiodiversidade e dos serviços ecossistêmicos fundamentais à sustentabilidade socioambiental e produtiva local.],
    materiais: [Cópias da ficha "Texto 1: O que é o Pampa?", uma por estudante. \ Livro recomendado para mostrar à turma: _Nosso Pampa desconhecido_ (Chomenko; Bencke, 2016), de onde vem o Texto 1.],
    // Vídeos indicados como complemento, fora do passo a passo.
    complementares: [Vídeos do canal de Paulo Jubilut no YouTube: "Pampa | Biomas do Brasil | Ep.3" (14 min) e "Pampa | Biomas do Brasil | Ep.4" (19 min).],
    // Passo a passo proposto pelo Claude e aceito pelo Tasso (10 dez. 2026);
    // a tertúlia é da Juliane, a pergunta da janela vem do quadro "Para o
    // professor".
    passos: (
      [10 min], [Inicie a aula com a pergunta: "O que tem mais aqui perto: campo aberto ou mato fechado?"],
      [30 min], [Leitura conjunta do Texto 1, em blocos, comentando as galerias de animais e plantas e traduzindo os conceitos.],
      [25 min], [Faça a dinâmica perguntando: "Depois de tudo o que lemos e discutimos hoje, qual palavra resume o que é o Pampa ou a nossa região?" Peça para os alunos fazerem uma "chuva de ideias" no quadro.],
      [35 min], [Ficha de Atividades 1.],
    ),
    professor: ([
      Antes de iniciar a leitura do texto, peça para os alunos olharem pela janela da sala ou lembrarem do trajeto de casa até a escola. Pergunte: "O que tem mais aqui perto: campo aberto ou mato fechado?"

      Faça a leitura em blocos, parando a cada parágrafo para traduzir os termos junto com a turma.

      Associe os termos do texto às palavras que eles usam em casa (ex.: ligar "cursos d'água" a sangas, arroios e vertentes; ligar "gramíneas" a pasto nativo ou potreiro).

      Conectar o texto científico à realidade do território:
      - Bioma Pampa
      - Endemismo (espécies endêmicas)
      - Adaptações morfofisiológicas
      - Manejo sustentável (pastoreio)
      ])
  ),
  (
    objetivos: [
      Compreender a Mata Atlântica como um bioma de alta biodiversidade e expressiva relevância socioambiental, reconhecendo suas características fisionômicas, dinâmicas sazonais e o estado crítico de conservação; e, por meio da análise crítica, identificar a presença e a influência na paisagem local, valorizando o conceito de ecótono e a importância da preservação dos serviços ecossistêmicos para o equilíbrio regional e global.
    ],
    materiais: [Cópias da ficha "Texto 2: O Bioma Mata Atlântica" e da ficha "Preparação para a saída de campo", uma por estudante; os cadernos de campo.],
    complementares: [Vídeos do canal de Paulo Jubilut no YouTube: "Mata Atlântica | Biomas do Brasil | Ep.7" (22 min) e "Mata Atlântica | Biomas do Brasil | Ep.8" (11 min).],
    passos: (
      [5 min], [Revisão da matéria anterior --- O que vimos?],
      [30 min], [Leitura conjunta do Texto 2 em blocos explicando os conceitos e ligando com os termos conhecidos pelos alunos.],
      [30 min], [Atividade em grupo --- Criar mapa conceitual ou painel descrevendo o que ocorre no bioma em cada estação.],
      [30 min], [
        Debate / Círculo de Diálogo --- "Os Serviços da Natureza e o Alerta Vermelho"

        - Por que um bioma tão rico em biodiversidade e espécies endêmicas (que não existem em nenhum outro lugar) tornou-se um dos mais devastados do planeta?
        - O texto cita que a Mata Atlântica oferece serviços vitais como: regulação do clima, proteção contra deslizamentos, estocagem de carbono e garantia de abastecimento de água. O que aconteceria com a nossa vida se esses serviços deixassem de existir devido à destruição das matas?
        - Diferente dos campos (onde o fogo e o pastoreio mantêm a vegetação baixa), o que a Mata Atlântica precisa para garantir sua regeneração natural? (Resposta: proteção contra queimadas e desmatamento)

      ],
      [5 min], [Distribuição da tarefa de casa "Preparação para a saída de campo".],
    ),
    professor: [
      Com base nas informações do texto, os alunos devem desenhar ou descrever o que acontece em cada estação:
      - Verão: Meses quentes e chuvosos, aumento da umidade, copas mais fechadas, intensificação da floração e frutificação para alimentar a fauna.
      - Outono/Inverno: Período mais frio e seco (especialmente na região sul e florestas estacionais); parte das árvores perde as folhas para economizar energia e água, permitindo que mais luz chegue ao solo.
      - Primavera: A floresta se renova com o surgimento de novos brotos e flores coloridas que atraem polinizadores.
    ],
  ),
  (
    objetivos: [Observar, identificar e registrar as espécies arbóreas presentes no ambiente, diferenciando características da vegetação e refletindo sobre a presença de espécies nativas, exóticas e potencialmente invasoras.],
    materiais: [Os cadernos de campo, com a tarefa de casa feita; cópias do caderno de campo "Diário de Expedição Científica", uma por estudante. \
    Embalagens diversas para coleta de materiais.],
    passos: (
      [10 min], [
        - Breve retomada das aulas anteriores.
        - Divisão da turma em equipes de 3 a 4 alunos.
        - Entrega do caderno de campo "Diário de Expedição Científica".
      ],
      [90 min], [
        Saída de campo --- entorno da escola, mata ciliar do Arroio do Petim, caminhada em área de campo nativo e observação das paisagens da região (áreas próximas à escola, acessíveis a pé).
        - tentar achar elementos que caracterizam os biomas Pampa e Mata Atlântica na nossa região
        - mostrar árvores, arbustos, gramíneas e outras plantas típicas da região

        *Investigação do Solo e Sub-bosque:* Os alunos observam o chão e abaixo das árvores. Há gramas, musgos, mudas jovens e insetos (sinal de equilíbrio) ou apenas uma camada espessa de folhas/agulhas secas sem vida vegetal (indício de alelopatia/acidificação típica de invasoras como pínus ou eucalipto)?

        *Identificação:* Com apoio do professor (ou aplicativos, se houver celular disponível), tentam identificar se há espécies citadas no texto (como pitangueira, ipê, angico, eucalipto, pínus, uva-do-japão ou acácia-negra).

        _Nota:_ Coletam apenas folhas caídas no chão (nunca arrancando galhos) para análise em sala.
      ],
    ),
    professor: [
      *Cuidados e orientações*
      - Realizar a atividade com acompanhamento do professor.
      - Não experimentar frutos ou sementes desconhecidos.
      - Não tocar em plantas desconhecidas ou potencialmente tóxicas.
      - Não retirar partes das plantas.
      - Utilizar fotografias e registros para posterior identificação das espécies.
    ],
  ),
  (
    objetivos: [Compreender por que uma espécie exótica se torna invasora e como ela prejudica o solo, a água e a biodiversidade local.],
    materiais: [Cópias da ficha "Texto 3: Ameaças aos biomas", uma por estudante; os cadernos de campo, com os Diários de Expedição preenchidos; fotos de uma floresta nativa e de um plantio de pínus, para projetar ou impressas.],
    passos: (
      [10 min], [Iniciar a aula questionando: _"Toda árvore que vemos na rua ou na mata faz bem para a natureza?"_ Levantar as hipóteses dos alunos sobre o que significa uma planta ser "nativa" ou "invasora".],
      [10 min], [Relatos e aprendizados da saída de campo.],
      [30 min], [Leitura do Texto 3.],
      [15 min], [
        Construir coletivamente a "chuva de ideias" e após, um quadro comparativo simples no caderno dividindo os exemplos citados no texto em três colunas:
        - *Nativas:* Coevoluíram no ecossistema local (araucária, erva-mate, angico-vermelho, pitangueira).
        - *Exóticas:* Introduzidas pelo ser humano de outros ecossistemas para uso econômico/agrícola (eucalipto, macieira).
        - *Exóticas invasoras:* Espécies sem predadores naturais locais que competem e eliminam as nativas (pínus, uva-do-japão, acácia-negra).
      ],
      [15 min], [
        Apresentar fotos (projetor ou impressas) de uma floresta nativa (com sub-bosque diverso, bromélias e várias espécies) ao lado de uma área invadida por _Pinus_ spp., mostrando o conceito de "deserto verde" e o tapete de agulhas que acidifica o solo.
      ],
      [10 min], [
        Pergunte o que está faltando na foto dos pinheiros. Aponte que na floresta nativa existem vários "andares" (árvores altas, arbustos, bromélias, musgos e samambaias), enquanto no pinhal há apenas troncos retos e um chão marrom uniforme.
      ],
      [10 min], [
        Feche conectando a ausência de plantas nativas à ausência de fauna (polinizadores, aves e pequenos mamíferos não encontram alimento nem abrigo).
      ],
    ),
    professor: [
      *Perguntas para os relatos da saída de campo.* De volta à sala de aula, cada grupo apresenta suas observações. O professor conduz a discussão com as seguintes questões:
      + Todas as árvores observadas são iguais? Quais diferenças foram percebidas?
      + Existem árvores nativas da Mata Atlântica ou do Pampa no local?
      + Foram encontradas espécies exóticas? Como podemos diferenciá-las das invasoras?
      + Qual a importância dessas árvores para a sombra, a fauna, o solo e o ambiente?
      + Tanto o eucalipto quanto o capim-annoni são espécies exóticas e hoje ameaçam os campos do Pampa. Explique, com suas palavras, um problema que o eucalipto causa ao ambiente e um problema que o capim-annoni causa aos campos ou ao gado.
    ],
  ),
)

#for (i, e) in encontros.enumerate() {
  let c = conteudo.at(i)
  ficha-encontro(i + 1, e)
  [
    == Objetivos
    #c.at("objetivos", default: a-fazer[o que os estudantes devem alcançar neste encontro.])

    == Materiais
    #c.materiais

    #if "complementares" in c [
      == Materiais complementares
      #c.complementares
    ]

    == Passo a passo
    #passos(..c.passos)

    #para-o-professor(c.at("professor", default: a-fazer[conceitos, dicas e cuidados para este encontro.]))
  ]
}

// ---------------------------------------------------------------- avaliação

= Avaliação

Avaliar participação, cadernos de campo e a Ficha de Atividades 1.

A tarefa de casa "Preparação para a saída de campo", feita no caderno de campo, é parte da avaliação.

== Critérios

// O quarto bloco da proposta do Alexandre, "Produção final e intervenção
// pedagógica", fica de fora enquanto a intervenção (Aula 4 da proposta) não
// for adotada; está na proposta do Alexandre.
*Participação e envolvimento nas aulas*
- Participação nas discussões e na chuva de ideias.
- Interesse durante a leitura e análise do texto.
- Capacidade de levantar hipóteses e fazer perguntas.

*Registro e compreensão dos conceitos*
- Qualidade do quadro comparativo construído no caderno.
- Diferenciação correta entre espécies nativas, exóticas e exóticas invasoras.
- Uso adequado dos conceitos de biodiversidade, bioma e impactos ambientais.

*Atividade prática de campo*
- Preenchimento da ficha de investigação.
- Observação e registro das características das espécies encontradas.
- Participação no trabalho em grupo.
- Capacidade de relacionar as observações com os conceitos estudados.

// ---------------------------------------------------------------- fichas do aluno

= Fichas do aluno

As fichas a seguir são para fotocopiar e entregar aos estudantes.

// Nos Textos 1 e 2, as fotos entram entre os parágrafos: as galerias depois do
// parágrafo que cita as plantas e os animais, as paisagens perto do parágrafo
// que fala delas. Cada texto deve caber em três páginas, para fotocopiar.
#ficha-aluno(fontes: ("bencke2016",), abertura: ("campo-ibirapuita", 52mm))[Texto 1: O que é o Pampa?][
  #text(size: 10pt, fill: apoio)[Adaptação feita a partir do capítulo “O que é o Pampa?”, do livro _Nosso Pampa desconhecido_ (Bencke; Chomenko; Sant'Anna, 2016).]

  A palavra Pampa vem do quéchua (quíchua), língua de povos originários da América do Sul, e significa “planície”.

  Nossa noção de natureza preservada normalmente está associada à imagem de ambientes fartamente arborizados. Porém, ao sul das paisagens tropicais da América do Sul, aproximadamente a partir do paralelo 30° de latitude sul, há um vasto espaço geográfico onde as árvores se limitam a formar uma moldura ao longo dos cursos d’água ou estão em áreas de relevo mais acidentado. Todo o resto constitui-se predominantemente de gramíneas (tipos de pastos) e outras plantas rasteiras adaptadas às condições climáticas e aos solos da região, formando um complexo sistema de campos naturais conhecido como Bioma Pampa, ou, simplesmente, Pampa. É um dos seis biomas brasileiros, sendo o único que se estende por um só estado, o Rio Grande do Sul, ocupando uma superfície de 178 mil km#super[2], o que representa 63% do território gaúcho e 2,1% do território nacional.

  O Pampa não é exclusivamente brasileiro. O Pampa gaúcho faz parte de uma extensa área natural que abrange todo o território do Uruguai e parte do território da Argentina e do Paraguai. Globalmente, os campos temperados são o bioma mais alterado, mais ameaçado e menos protegido do planeta. Esses campos temperados são, historicamente, um dos ambientes mais favoráveis ao estabelecimento humano e também um dos mais produtivos.

  O Pampa sustenta uma vida silvestre peculiar e diversificada, composta por organismos adaptados ao ambiente campestre. Na pré-história, já abrigou grandes herbívoros. Atualmente, existem diversas espécies de plantas e animais endêmicos do Pampa (o que significa que não existem em outros lugares do planeta). Essa biodiversidade é responsável por oferecer diversos serviços ambientais que contribuem para o sustento e bem-estar humano, como a purificação das águas, o controle de pragas agrícolas, a estocagem de carbono, o controle da erosão e a reposição da fertilidade do solo. O Pampa também é fonte de recursos genéticos pela diversidade de plantas forrageiras e ornamentais, além de proporcionar paisagens de grande beleza cênica e alto valor para o turismo e o lazer. O Pampa fronteiriço caracteriza-se pelas planuras e pelos horizontes infindos, onde o campo prevalece entremeado de outras formas de cobertura vegetal, como espinilhos, corticeiras, butiazal, maria-mole, capim-limão, gravatás, tunas, margaridas e carquejas, e campos limpos de diversas gramíneas e leguminosas, como o trevo e o pega-pega, onde vivem emas, seriemas, quero-queros, joões-de-barro, tatus, veados, graxains, capivaras, gatos-do-mato, gatos-mouriscos e gatos-palheiros. Nas matas das coxilhas, dos cerros e das serras (como a Serra do Sudeste, a Serra do Caverá e os Cerros do Jarau e do Maximiliano), encontramos os bugios e, às vezes, até alguma onça-parda. O bugio-preto aparece próximo às regiões de fronteira com a Argentina, e o bugio-ruivo na região central e próxima ao litoral. Essas espécies de animais, assim como o graxaim, o gambá, o zorrilho, o carcará e o lagarto teiú, ocorrem em ambos os biomas.

  #galeria([Alguns animais citados no texto], (
    "ema", "seriema", "quero-quero", "joao-de-barro", "tatu", "veado-campeiro",
    "graxaim", "capivara", "bugio-ruivo", "onca-parda", "carcara", "teiu",
  ))
  #galeria([Algumas plantas citadas no texto], (
    "corticeira", "butia", "maria-mole", "gravata", "tuna", "trevo",
  ))
  #fotos-lado-a-lado("coxilhas", "banhado", height: 45mm)

  Os campos mudam de tom durante o ano. No verão, podem ser amarelados devido ao ressecamento do solo, muito raso em várias áreas. No inverno, podem amarelar pelo frio e pela geada. Em tempos de primavera, o verde reaparece, o campo rebrota, as flores se espalham e, entre chircas e gravatás, explode a vida. Há também dias de muita chuva, em que mudam as cores do Pampa, e as várzeas se enchem de água e viram espelhos do céu. Na fronteira entre o Brasil e a Argentina, flui tranquilo e profundo o rio Uruguai, por onde navegam pequenas e grandes embarcações. Além do Uruguai, são rios importantes do Pampa gaúcho: o Camaquã, o Ibicuí, o Jacuí, o Santa Maria e o Vacacaí. Temos também as grandes lagoas, como a Laguna dos Patos, a Lagoa Mirim, a Lagoa Mangueira e seus cordões de pequenas lagoas, além das áreas úmidas de banhado, como o Taim. Mas, apesar dessa riqueza hídrica, o Pampa passa por períodos de estiagem e muitas de suas espécies vegetais têm adaptações para reduzir a perda de água e resistir a restrição hídrica e chuvas escassas --- folhas mais duras, com ceras, algumas com pelos; outras com estolões e outras estruturas subterrâneas de reserva, além de serem resistentes ao pastoreio e pisoteio, assim como ao fogo. O manejo do gado doméstico tem seu papel ecológico na manutenção das paisagens campestres, impedindo o avanço da vegetação lenhosa sobre os campos.

  #mapa-ao-lado("aluno-rs.svg", [A nossa região, especialmente os municípios de Guaíba, Eldorado do Sul, Mariana Pimentel e Barra do Ribeiro, tem a totalidade de seus territórios inseridos na delimitação oficial do Bioma Pampa. Porém, por estarem na borda leste da Serra do Sudeste e próximos à Bacia do Lago Guaíba, esses municípios apresentam-se sob influência do Bioma Mata Atlântica, com muitas áreas de Floresta Estacional Semidecidual (matas nativas densas nas encostas dos morros e matas ciliares ao longo dos arroios), além de banhados e restingas na faixa mais próxima à água. Essa situação de transição entre dois biomas é conhecida como #strong[ecótono].], [Os biomas no Rio Grande do Sul.], largura: 62mm)

  #faixa("itapua", height: 62mm)
]

#ficha-aluno[Ficha de Atividades 1][

#let linha(largura: 1fr) = box(width: largura, stroke: (bottom: 0.5pt + apoio))

#let pergunta(corpo) = block(above: 24pt, below: 12pt, sticky: true, text(weight: "bold", corpo))

#let secao(corpo) = block(above: 18pt, below: 8pt, sticky: true, width: 100%,
  stroke: (bottom: 1pt + verde), inset: (bottom: 4pt),
  text(size: 12pt, weight: "bold", fill: verde, corpo))

#secao[Explorando o Texto: "O que é o Pampa?"]

Com base na leitura do texto e nas nossas discussões em sala de aula, responda às questões abaixo relacionando o conteúdo científico com o que você observa no dia a dia da nossa região.

#pergunta[1. Desconstruindo a ideia de "natureza preservada"]
Quando pensamos em natureza preservada, muita gente imagina apenas florestas fechadas e cheias de árvores altas. De acordo com o texto, por que essa ideia não se aplica ao Pampa e como é formada a paisagem natural desse bioma?

#linha() \ #linha() \ #linha() \ #linha() \ #linha() \

#pergunta[2. Sobreviventes do campo]
O Pampa passa por períodos de seca no verão, geadas no inverno, além do pisoteio dos animais e do fogo. Cite duas adaptações das plantas nativas que permitem que elas resistam a essas condições:

#linha() \ #linha() \ #linha() \ #linha() \ #linha() \

#pergunta[3. O papel do gado no campo nativo]
Na vivência das propriedades rurais da nossa região, a criação de gado é uma atividade muito comum. Segundo o texto, qual é a importância ecológica do manejo adequado do gado doméstico para a manutenção das paisagens do Pampa?

#linha() \ #linha() \ #linha() \ #linha() \ #linha() \

#pagebreak()

#pergunta[4. Onde nós vivemos: uma área de transição]
 Os municípios de Guaíba, Eldorado do Sul, Mariana Pimentel e Barra do Ribeiro estão dentro do Bioma Pampa, mas recebem forte influência da Mata Atlântica (com matas densas nos morros, matas ciliares nos arroios e banhados).

a) Como se chama essa zona de encontro e transição entre dois biomas diferentes?

#linha() \

b) Perto da sua casa ou da escola, você consegue observar tanto áreas de campo aberto quanto áreas de mata fechada ou arroios? Descreva como é essa paisagem:

#linha() \ #linha() \ #linha() \ #linha() \ #linha() \

#pergunta[5. Saberes do Campo e Serviços Ambientais]
 O texto destaca que a biodiversidade do Pampa presta "serviços ambientais" fundamentais, como a purificação das águas, o controle de pragas, a fertilidade do solo e a proteção contra a erosão.
 Escolha um desses serviços e explique por que ele é importante para a vida e para a produção agrícola ou pecuária das famílias da nossa comunidade:

#linha() \ #linha() \ #linha() \ #linha() \ #linha() \
]

// Sem referência: os números do texto ainda não têm fonte (README.md).
#ficha-aluno(abertura: ("guaiba", 24mm))[Texto 2: O Bioma Mata Atlântica][
  A Mata Atlântica, cujo nome vem de sua localização ao longo do litoral brasileiro banhado pelo Oceano Atlântico, estende-se do Rio Grande do Norte até o Rio Grande do Sul, em um vasto e complexo espaço geográfico marcado por montanhas, planaltos, vales e planícies costeiras. Diferentemente das paisagens campestres abertas, esse ambiente constitui-se predominantemente de florestas densas e úmidas, com árvores de grande porte que formam copas fechadas e abrigam diferentes camadas de vegetação.

  #mapa-ao-lado("aluno-mata-atlantica.svg", [O Bioma Mata Atlântica é um dos seis biomas brasileiros e está presente em 17 estados, ocupando originalmente uma área de cerca de 1,3 milhão de quilômetros quadrados, o que representa aproximadamente 15% do território nacional. No Rio Grande do Sul, recobre cerca de 37% do estado, concentrando-se principalmente na metade norte e na faixa litorânea. Assim como o Pampa, a Mata Atlântica não é exclusivamente brasileira, estendendo-se também por partes do território da Argentina e do Paraguai. Globalmente, as florestas tropicais e subtropicais úmidas estão entre os ecossistemas mais ricos em espécies. No entanto, apesar de sua importância em termos de biodiversidade, a Mata Atlântica é também um dos biomas mais devastados e ameaçados do planeta, restando hoje apenas uma pequena fração de sua cobertura original devido à intensa ocupação urbana, agrícola e industrial ao longo da história. No Brasil, sobram 24% de sua cobertura original; no Rio Grande do Sul, em torno de 7,5%.], [A Mata Atlântica e o Pampa no Brasil.], largura: 40mm)

  A Mata Atlântica sustenta uma biodiversidade extraordinária e altamente especializada, adaptada aos ambientes sombreados, úmidos e de relevo variado. Essa riqueza biológica inclui milhares de espécies de plantas e animais endêmicos, ou seja, que não existem em nenhum outro lugar do mundo. Essa biodiversidade é responsável por oferecer serviços ambientais vitais para o bem-estar humano, como a regulação do clima, a proteção das encostas contra deslizamentos, a estocagem de carbono, o controle da erosão e a garantia do abastecimento de água para a maioria da população brasileira. Além disso, o bioma é uma fonte inestimável de recursos genéticos, plantas medicinais e alimentícias, e, assim como o Pampa, proporciona paisagens de enorme beleza cênica e grande valor para o ecoturismo e o lazer.

  A Mata Atlântica caracteriza-se pelas serras cobertas de verde e pelas matas fechadas, onde o dossel das árvores prevalece entremeado por uma grande variedade de formas vegetais, como figueiras, ipês, cedros, araucárias, palmeiras-juçara, bromélias, orquídeas, samambaias, cipós e liquens. Nesses ambientes vivem micos-leões, bugios, onças-pardas, jaguatiricas, quatis, tucanos, jacutingas, arapongas e uma infinidade de anfíbios e insetos. Seu relevo é marcado por importantes cadeias montanhosas, como a Serra do Mar, a Serra da Mantiqueira e a Serra Geral.

  A paisagem da floresta também se transforma ao longo das estações. Nos meses mais quentes e chuvosos de verão, a umidade aumenta, as copas ficam ainda mais fechadas e o ciclo de floração e frutificação se intensifica, alimentando a fauna. No outono e no inverno, especialmente nas regiões mais ao sul do Brasil e nas áreas de floresta estacional, como a nossa região, parte das árvores perdem suas folhas para economizar energia e água durante o período mais frio e seco, permitindo que mais luz chegue ao solo da mata. Na primavera, a floresta se renova com o surgimento de novos brotos e flores coloridas que atraem polinizadores.

  #galeria([Alguns animais citados no texto], diametro: 17mm, (
    "bugio-ruivo", "jaguatirica", "quati", "tucano", "jacutinga", "araponga",
  ))

  #ao-lado("epifitas", [A Mata Atlântica abriga algumas das mais importantes bacias hidrográficas do país, onde nascem e correm rios fundamentais como o Paraná, o Tietê, o Paraíba do Sul, o Doce, o Ribeira de Iguape e, no território gaúcho, o Sinos, o Caí, o Taquari e o Maquiné. Na faixa litorânea, o bioma integra-se aos ecossistemas costeiros, formando manguezais, restingas e lagoas costeiras. Para sobreviver às variações de luz, umidade e altitude, as plantas desenvolveram adaptações notáveis: muitas crescem sobre os troncos de outras árvores (as epífitas) para alcançar a claridade, enquanto outras possuem raízes aéreas ou folhas largas para captar o máximo de luz na penumbra da floresta. Ao contrário dos campos, onde o fogo e o pastoreio mantêm a vegetação baixa, a Mata Atlântica depende da proteção contra queimadas e desmatamento para que sua regeneração natural ocorra.], largura: 40mm, altura: 52mm)

  A nossa região, especialmente os municípios de Guaíba, Eldorado do Sul, Mariana Pimentel e Barra do Ribeiro, embora esteja oficialmente inserida nos limites do Bioma Pampa, sofre forte influência direta da Mata Atlântica. Por estarem situados na borda leste da Serra do Sudeste e próximos à Bacia do Lago Guaíba e da Laguna dos Patos, esses municípios apresentam extensas áreas de Floresta Estacional Semidecidual — com matas nativas densas nas encostas dos morros e matas ciliares ao longo dos arroios — além de restingas e banhados próximos à água. São árvores típicas da nossa região o cocão, o camboatá, a figueira, o açoita-cavalo, o camboim, o araçá, o ipezinho, a guajuvira, o sucará, o cambará, o pinheirinho-bravo, a caúna e tantas outras. Essa zona de encontro e transição entre os campos do Pampa e as florestas da Mata Atlântica forma um rico ecótono, unindo características e espécies dos dois biomas, como campos e banhados em planícies do Pampa e florestas e morros da Mata Atlântica. Essa condição torna a nossa região muito rica em biodiversidade.

  #galeria([Algumas árvores da nossa região citadas no texto], colunas: 8, diametro: 16mm, (
    "camboata-vermelho", "camboata-branco", "figueira", "araca",
    "guajuvira", "sucara", "cambara", "cauna",
  ))
]

#ficha-aluno[Preparação para a saída de campo][
  #text(size: 10pt, fill: apoio)[Preparação para a atividade de campo da próxima aula (para fazer em casa) --- parte da avaliação]

  + Que árvores você conhece e sabe identificar?
  + Quais animais você já viu ou sabe que existem em nossa região?
  + Você conhece alguns tipos de pastagens? Quais você sabe identificar no campo?
  + Em relação à paisagem, você pode descrever o que enxerga nos arredores do local onde mora? Faça um pequeno texto acompanhado de um desenho que represente a fisionomia da sua região.

  Todas as anotações devem ser realizadas no caderno de campo distribuído pelos professores. Trazer o caderno para a próxima aula.
]

// Caderno de campo da saída: um por estudante (_caderno-de-campo.typ).
#ficha-aluno(identificacao: false, caderno-de-campo.titulo, caderno-de-campo.diario)

// O texto do Alexandre completa o da Juliane, que pedia acrescentar as
// espécies exóticas, as invasoras e as monoculturas. As referências da
// proposta dele entram corrigidas pelas obras (_comum.typ).
#ficha-aluno(fontes: ("bourscheit2024", "freitas2024", "sosma2026", "horus2016", "perez2020"))[Texto 3: Ameaças aos biomas][
  // Texto da Juliane, incompleto: a proposta o introduz com "Acrescentar ao
  // texto sobre “Ameaças aos Biomas: espécies exóticas ,invasoras e as
  // monoculturas.", e o plano fala também em poluição química.
  Os javalis (_Sus scrofa_), originários da Europa, são animais exóticos e invasores que foram introduzidos no Brasil e estão causando vários prejuízos para o Bioma Pampa, pois se alimentam de raízes e de ovos de várias espécies de aves, resultando na queda da população desses animais, além de competir por alimento e espaço com animais nativos. Também causam prejuízos para a agricultura e a pecuária de ovinos. Na nossa região, o principal prejuízo econômico ocorre nos cultivos de batata-doce e mandioca, que podem ser completamente destruídos por bandos desses animais.

  A lebre-europeia (_Lepus europaeus_) é outra espécie exótica invasora no Brasil, que causa diversos danos às lavouras e desequilíbrios ambientais. Trazida para o Uruguai em 1884, ela se espalhou pelos campos, chegou ao Sul do Brasil há décadas e hoje avança por áreas abertas e desmatadas (Bourscheit, 2024). De hábitos noturnos, devora plantas jovens e brotos. No país e em nossa região, causa grandes prejuízos nos cultivos de hortaliças e plantas de lavoura, assim como na fruticultura, roendo os caules jovens das árvores. Assim como o javali, é uma espécie que se reproduz rapidamente e não possui predadores naturais eficazes nas regiões onde ocorre.

  #block(above: 16pt, below: 8pt, sticky: true, text(size: 13pt, weight: "bold", fill: verde)[Mata Atlântica e Pampa: Árvores nativas, exóticas e o desafio das invasoras])

  A Região Sul do Brasil abriga dois importantes biomas marcados pelo clima subtropical, com chuvas bem distribuídas ao longo do ano e invernos rigorosos: a Mata Atlântica, que cobre grande parte do Paraná, de Santa Catarina e a metade norte do Rio Grande do Sul, e o Pampa, restrito no país à metade sul do território gaúcho. Enquanto a Mata Atlântica se destaca por suas florestas densas e serranas, o Pampa caracteriza-se por extensos campos naturais entremeados por matas ciliares e capões florestais ao longo dos rios.

  A conservação da biodiversidade nesses dois ambientes depende diretamente da relação entre três grupos distintos de vegetação. As árvores nativas são as espécies originárias dos próprios biomas, adaptadas ao solo e ao clima regional ao longo de milhares de anos. Na Mata Atlântica sulista, destacam-se a araucária, a erva-mate, o palmito-juçara e o ipê-amarelo; já nas formações florestais e matas ribeirinhas do Pampa, sobressaem espécies como o angico-vermelho, o açoita-cavalo, a pitangueira, o salgueiro e o sarandi, fundamentais para proteger as margens dos rios e sustentar a fauna local.

  Por outro lado, as árvores exóticas são aquelas trazidas de outras regiões ou países pelo ser humano, geralmente para fins econômicos, agrícolas ou ornamentais. Quando cultivadas em áreas delimitadas e sob manejo adequado --- como ocorre nas plantações em pomares de macieiras e citros ---, cumprem seu papel produtivo sem necessariamente avançar sobre os ecossistemas naturais.

  O maior risco ambiental surge com as árvores exóticas invasoras, que se adaptam agressivamente ao ambiente, reproduzem-se sem predadores naturais e invadem áreas preservadas, sufocando a flora original. Na Mata Atlântica, destacam-se o pínus (_Pinus_ spp.), cujas agulhas formam uma camada espessa que acidifica o solo e impede a germinação de plantas nativas, e a uva-do-japão (_Hovenia dulcis_), que domina clareiras e bordas de mata. No Pampa, além do próprio pínus, preocupa o avanço da acácia-negra (_Acacia mearnsii_), que invade campos naturais e matas ciliares, alterando a estrutura do solo e reduzindo drasticamente a biodiversidade campestre e florestal.

  A expansão da silvicultura de eucalipto sobre o bioma Pampa representa uma grave ameaça socioambiental que substitui a rica biodiversidade dos campos nativos por extensos "desertos verdes". Ao transformar um ecossistema naturalmente aberto e rasteiro em monoculturas homogêneas de árvores exóticas, essa prática bloqueia a luz solar, sufocando a flora local e expulsando a fauna típica da região. Além de comprometer os recursos hídricos devido ao alto consumo de água das árvores e empobrecer o solo, o avanço do eucalipto descaracteriza a paisagem histórica e ameaça modos de vida tradicionais, privilegiando o lucro imediato da indústria de celulose em detrimento da conservação de um patrimônio natural único.

  A monocultura da soja no bioma impulsiona a supressão acelerada dos campos nativos, substituindo paisagens biodiversas por extensas lavouras uniformes, assim como a infestação do capim-annoni (Eragrostis plana) representa uma grave ameaça silenciosa, uma espécie exótica invasora agressiva que sufoca a flora nativa e destrói a qualidade das pastagens.

  Além da riqueza biológica, ambos os biomas garantem serviços ambientais vitais, como a proteção de nascentes, o abastecimento de água e a regulação do clima. Contudo, a forte perda de vegetação original --- restando no Rio Grande do Sul apenas cerca de 7,5% das florestas nativas da Mata Atlântica e menos da metade da cobertura natural do Pampa --- torna o controle das espécies invasoras e a restauração ecológica com mudas nativas medidas urgentes para salvar o patrimônio natural do Sul do Brasil.
]

// ---------------------------------------------------------------- referências

= Referências

// Referências conforme a NBR 6023: alinhadas à esquerda, em espaçamento
// simples, separadas por uma linha em branco.
#[
  #set par(justify: false, leading: 0.5em, spacing: 1.2em)
  #for r in referencias.values() [
    #r

  ]
]
