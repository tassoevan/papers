// Roteiro de uma atividade prática investigativa sobre o motor Stirling,
// escrito para professores de Ensino Médio de escolas do campo. As seções
// seguem as três partes do trabalho (tema e alinhamento, estruturação da
// atividade, avaliação), mas o texto não se refere ao enunciado. O roteiro é a
// fonte do conteúdo da apresentação (apresentacao.typ), que importa daqui os
// autores, o título e o diagrama do ciclo; as questões em aberto estão em
// pendencias.md. A formatação segue as convenções ABNT
// dos trabalhos do Educampo (../../ABNT.md): A4, Arial 12pt (por meio da
// Liberation Sans, de métricas compatíveis), espaçamento 1,5 entre linhas e
// texto justificado. Em vez de capa, a primeira página traz um cabeçalho como
// o do relatório de Manejo e Conservação de Recursos Naturais: os logotipos do
// curso e da UFRGS, o título em verde e a identificação do trabalho.

#let autores = ("Alexandre da Cruz", "Juliane Nunes Hallal Cabral", "Tasso Evangelista Pinto")
#let titulo = "O motor Stirling e o papel do gradiente térmico"

#set document(title: titulo, author: autores)

// Caixa de linha com espaçamento `n`: `n` vezes a altura de linha da fonte
// (ascendente + descendente + entrelinha), com o texto apoiado na base.
#let edges(n) = (top-edge: n * 1.1499em - 0.212em, bottom-edge: -0.212em)
// Altura de uma linha de espaçamento 1,5 em 12pt.
#let pitch = 1.5 * 1.1499 * 12pt
// Margens da ABNT NBR 14724.
#let margins = (left: 30mm, right: 20mm, top: 30mm, bottom: 20mm)
// Cabeçalho da primeira página, nas medidas do relatório de Manejo: os
// logotipos ficam a 0,5in da borda superior, centrados na largura do texto, e o
// texto começa 1,5pt abaixo deles.
#let logos-top = 37.5pt
#let logos-height = 2.818cm
#let body-top = logos-top + logos-height + 1.5pt
#let verde = rgb("#1a4d2e")

#set page(
  paper: "a4",
  margin: margins,
  background: context if here().page() == 1 {
    place(top + left, dx: margins.left, dy: logos-top, block(
      width: 100% - margins.left - margins.right,
      height: logos-height,
      align(center + bottom, {
        set text(bottom-edge: "baseline")
        box(image("figuras/logo-educampo.png", height: logos-height))
        box(image("figuras/logo-ufrgs.png", height: 2.616cm))
      }),
    ))
  },
  // A primeira página é contada, mas não numerada; o número fica no canto
  // superior direito, a 2 cm da borda superior, alinhado à margem direita, em
  // 10pt.
  foreground: context {
    let n = here().page()
    if n > 1 {
      set text(size: 10pt, ..edges(1))
      place(top + right, dx: -margins.right, dy: 20mm, str(n))
    }
  },
)
#set text(lang: "pt", region: "br", font: "Liberation Sans", size: 12pt, hyphenate: false, ..edges(1.5))
#set par(justify: true, leading: 0pt, spacing: 0pt, first-line-indent: (amount: 1.27cm, all: true))
#set block(spacing: 0pt)
// Em português, o hífen se repete no início da linha seguinte quando a quebra
// cai nele; num endereço, isso o alteraria.
#show link: set text(lang: "en")

// Títulos conforme o modelo da UFRGS: o indicativo numérico fica alinhado à
// margem esquerda e as linhas seguintes do título se alinham ao início dele.
// Uma linha em branco de espaçamento 1,5 separa cada título do texto que o
// precede e do que o sucede; entre dois títulos seguidos, fica uma só. No
// código-fonte, os títulos têm só a inicial maiúscula. Nenhum título fica
// sozinho no pé da página (`sticky`).
#set heading(numbering: "1.1")
#show heading: set text(size: 12pt)
#let titulo-numerado(it, distancia, corpo) = par(
  first-line-indent: 0pt,
  hanging-indent: distancia,
  justify: false,
  [#box(width: distancia, counter(heading).display(it.numbering))#corpo],
)
// Seção primária: em nova página, exceto a primeira, que segue o cabeçalho; em
// negrito e maiúsculas. Sem indicativo numérico (Referências, Apêndice A – …),
// o título fica centralizado.
#show heading.where(level: 1): it => {
  context {
    if it.location() != query(heading.where(level: 1)).first().location() {
      pagebreak(weak: true)
    }
  }
  // Sem `width: 100%`, o bloco fica da largura do título, e a centralização
  // não tem efeito.
  block(width: 100%, below: pitch, sticky: true, strong(if it.numbering == none {
    align(center, upper(it.body))
  } else {
    titulo-numerado(it, 6.3mm, upper(it.body))
  }))
}
// Seção secundária: em maiúsculas, sem negrito.
#show heading.where(level: 2): set text(weight: "regular")
#show heading.where(level: 2): it => block(above: pitch, below: pitch, sticky: true, titulo-numerado(it, 10mm, upper(it.body)))
// Seção terciária: em negrito.
#show heading.where(level: 3): it => block(above: pitch, below: pitch, sticky: true, titulo-numerado(it, 12.5mm, it.body))

// Alíneas, indicadas por letras minúsculas seguidas de parêntese, recuadas
// como o início dos parágrafos.
#set enum(numbering: "a)", indent: 1.27cm, body-indent: 0.5em, spacing: 0pt)
#show enum: set par(first-line-indent: 0pt)

// Ilustrações: a legenda vem acima ("Quadro 1 – Título", sem ponto final), em
// espaçamento 1,5 e com as linhas seguintes alinhadas depois do travessão; a
// fonte vem logo abaixo, em 10pt e espaçamento simples. Uma linha em branco
// separa a ilustração do texto. No texto, cite-as por referência
// (`@quadro-bncc`).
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

#set figure(gap: 6pt)
#set figure.caption(position: top)
#show figure: set align(left)
#show figure: it => block(above: pitch, below: pitch, it)
#show figure.caption: it => context {
  let prefixo = [#it.supplement #it.counter.display(it.numbering) – ]
  par(first-line-indent: 0pt, hanging-indent: measure(prefixo).width, prefixo + it.body)
}
// Quadro: tabela de texto, fechada dos quatro lados, com o cabeçalho em
// negrito, em 10pt e espaçamento simples. Os argumentos que seguem `fonte`
// vão para `table` (`columns` e as células).
#let quadro(titulo, fonte, ..tabela) = figure(
  kind: "quadro",
  supplement: [Quadro],
  caption: titulo,
  {
    set text(size: 10pt, ..edges(1))
    set par(first-line-indent: 0pt, justify: false)
    show table.cell.where(y: 0): strong
    table(stroke: 0.5pt, inset: 4pt, ..tabela)
    // Sem esse respiro, as maiúsculas encostariam na borda do quadro.
    block(above: 3pt, par[Fonte: #fonte.])
  },
)

// Tabela de dados numéricos, aberta nas laterais, com fios só acima e abaixo
// do cabeçalho e no fim, em 10pt e espaçamento simples. Os argumentos que
// seguem `fonte` vão para `table`.
#let tabela(titulo, fonte, ..dados) = figure(
  kind: table,
  supplement: [Tabela],
  caption: titulo,
  {
    set text(size: 10pt, ..edges(1))
    set par(first-line-indent: 0pt, justify: false)
    show table.cell.where(y: 0): strong
    table(
      stroke: (_, y) => (top: if y <= 1 { 0.5pt }, bottom: 0.5pt),
      inset: 4pt,
      ..dados,
    )
    block(above: 3pt, par[Fonte: #fonte.])
  },
)

// Espaço para preencher, numa linha de texto ou em linhas inteiras.
#let campo(largura) = box(width: largura, height: 0.8em, stroke: (bottom: 0.5pt))
#let linhas(n) = for _ in range(n) { block(width: 100%, height: pitch, breakable: false, stroke: (bottom: 0.5pt)) }
// Célula em branco de quadro, com altura mínima para a escrita à mão. Uma
// altura fixa na linha da tabela faria o texto das outras células vazar.
#let vazio = block(height: 56pt)

// Título interno do roteiro entregue aos estudantes (Apêndice B), em negrito,
// sem entrar na numeração das seções.
#let topico(corpo) = block(above: pitch, below: pitch, sticky: true, par(first-line-indent: 0pt, strong(corpo)))

// Figura, com a fonte logo abaixo, em 10pt e espaçamento simples.
#let figura(titulo, fonte, corpo) = figure(kind: image, supplement: [Figura], caption: titulo, {
  corpo
  set text(size: 10pt, ..edges(1))
  set par(first-line-indent: 0pt, justify: false)
  block(above: 3pt, par[Fonte: #fonte.])
})

// Marca numerada das etapas do ciclo.
#let selo(n, cor, raio: 6.5pt) = box(baseline: 20%, circle(
  radius: raio,
  fill: cor,
  inset: 0pt,
  align(center + horizon, text(size: raio * 1.3, weight: "bold", fill: white, str(n))),
))

// Diagrama pressão × volume do ciclo Stirling ideal, fora de escala, o
// mesmo da apresentação: duas isotérmicas (p proporcional a T/V) ligadas por
// duas transformações a volume constante. As etapas 1 e 2 ocorrem junto à
// fonte quente e as 3 e 4 junto à fria; a área sombreada é o trabalho líquido
// de cada volta.
#let diagrama-pv(largura, altura, quente: [_T_#sub[q]], fria: [_T_#sub[f]], tamanho: 10pt) = {
  let (quente-cor, fria-cor, area, fio, eixo) = (rgb("#a33b3b"), rgb("#1266a0"), rgb("#f2b705"), rgb("#b8bcc4"), rgb("#59636e"))
  let (v1, v2, vmax) = (1.0, 2.2, 2.75)
  let (tf, tq, pmax) = (1.0, 3.0, 3.4)
  let (ml, mr, mt, mb) = (18pt, 52pt, 8pt, 22pt)
  let x(v) = ml + v / vmax * (largura - ml - mr)
  let y(p) = mt + (1 - p / pmax) * (altura - mt - mb)
  let ponto(v, p) = (x(v), y(p))
  let isoterma(t, va, vb, n: 30) = range(n + 1).map(i => {
    let v = va + (vb - va) * i / n
    ponto(v, t / v)
  })
  let tracado(pontos, ..estilo) = place(top + left, curve(
    ..estilo,
    curve.move(pontos.first()),
    ..pontos.slice(1).map(p => curve.line(p)),
  ))
  let seta(a, b, cor) = {
    let ((x1, y1), (x2, y2)) = (a, b)
    let ang = calc.atan2((x2 - x1).pt(), (y2 - y1).pt())
    let (cx, cy) = ((x1 + x2) / 2, (y1 + y2) / 2)
    let gira((p, q)) = (
      cx + (p * calc.cos(ang) - q * calc.sin(ang)) * 1pt,
      cy + (p * calc.sin(ang) + q * calc.cos(ang)) * 1pt,
    )
    place(top + left, polygon(fill: cor, stroke: none, ..((5.5, 0), (-4, 4), (-4, -4)).map(gira)))
  }
  let marca(n, cor, (px, py), dx, dy) = place(top + left, dx: px + dx - 6.5pt, dy: py + dy - 6.5pt, selo(n, cor))
  let a = ponto(v1, tf / v1)
  let b = ponto(v1, tq / v1)
  let c = ponto(v2, tq / v2)
  let d = ponto(v2, tf / v2)
  let superior = isoterma(tq, v1, v2)
  let inferior = isoterma(tf, v2, v1)
  block(width: largura, height: altura, {
    set text(size: tamanho, fill: black, top-edge: "cap-height", bottom-edge: "baseline")
    place(top + left, polygon(fill: area.transparentize(70%), stroke: none, ..superior, ..inferior))
    for (t, rotulo) in ((tq, quente), (tf, fria)) {
      let pontos = isoterma(t, calc.max(t / pmax * 1.05, 0.35), vmax - 0.1)
      tracado(pontos, stroke: (paint: fio, thickness: 0.8pt, dash: "dashed"))
      place(top + left, dx: pontos.last().at(0) + 4pt, dy: pontos.last().at(1) - 0.35em, rotulo)
    }
    let origem = ponto(0, 0)
    place(top + left, line(start: origem, end: (largura - mr + 22pt, origem.at(1)), stroke: 0.8pt + eixo))
    place(top + left, line(start: origem, end: (origem.at(0), mt - 4pt), stroke: 0.8pt + eixo))
    place(top + left, dx: largura - mr + 26pt, dy: origem.at(1) - 0.35em, [_V_])
    place(top + left, dx: origem.at(0) - 12pt, dy: mt - 6pt, [_p_])
    for (v, nome) in ((v1, [_V_#sub[1]]), (v2, [_V_#sub[2]])) {
      place(top + left, line(start: ponto(v, tf / v), end: ponto(v, 0), stroke: (paint: fio, thickness: 0.6pt, dash: "dotted")))
      place(top + left, dx: x(v) - 6pt, dy: origem.at(1) + 6pt, nome)
    }
    place(top + left, line(start: a, end: b, stroke: 2pt + quente-cor))
    tracado(superior, stroke: 2pt + quente-cor)
    place(top + left, line(start: c, end: d, stroke: 2pt + fria-cor))
    tracado(inferior, stroke: 2pt + fria-cor)
    seta(a, b, quente-cor)
    seta(superior.at(14), superior.at(16), quente-cor)
    seta(c, d, fria-cor)
    seta(inferior.at(14), inferior.at(16), fria-cor)
    marca(1, quente-cor, ((a.at(0) + b.at(0)) / 2, (a.at(1) + b.at(1)) / 2), -14pt, 0pt)
    marca(2, quente-cor, superior.at(15), 8pt, -12pt)
    marca(3, fria-cor, ((c.at(0) + d.at(0)) / 2, (c.at(1) + d.at(1)) / 2), 14pt, 0pt)
    marca(4, fria-cor, inferior.at(15), -6pt, 13pt)
    place(top + left, dx: x((v1 + v2) / 2) - 6pt, dy: y((tq / 1.6 + tf / 1.6) / 2) - 0.35em, text(weight: "bold")[_W_])
  })
}

// Na primeira página, o texto começa abaixo dos logotipos, com o título e a
// identificação do trabalho centralizados.
#v(body-top - margins.top)

#block(inset: (top: 24pt), below: 6pt, width: 100%, {
  set align(center)
  set text(size: 18pt, weight: "bold", fill: verde, ..edges(1))
  [ROTEIRO DE ATIVIDADE PRÁTICA]
})

#block(below: pitch, width: 100%, {
  set align(center)
  set par(first-line-indent: 0pt, justify: false)
  // Cada nome fica inteiro numa linha.
  [
    *DISCIPLINA: Educação em Ciências da Natureza 7 – Energia e Ambientes* \
    *CURSO: Licenciatura em Educação do Campo – Ciências da Natureza* \
    *DOCENTE:* Daniele Raupp \
    *ESTUDANTE(S):* #autores.map(box).join[, ] \
    *ATIVIDADE:* #titulo \
    *ETAPA:* Ensino Médio, 2º ano (termodinâmica e máquinas térmicas)
  ]
})

= Tema e alinhamento pedagógico

== Tema e recorte investigativo

Esta atividade prática investigativa trabalha conceitos de energia: transformações de energia química e térmica em energia mecânica, trocas de calor entre fontes térmicas, papel do gradiente de temperatura e eficiência energética em protótipos aplicáveis à realidade do campo. Destina-se ao 2º ano do Ensino Médio, no estudo de termodinâmica e máquinas térmicas.

O recorte investigativo é o papel do gradiente térmico e das propriedades dos materiais no rendimento de máquinas térmicas, sintetizado na pergunta: "O que faz o motor Stirling girar mais rápido ou parar?"

== Alinhamento com a BNCC

A atividade articula as competências específicas 1 e 3 da área de Ciências da Natureza e suas Tecnologias da Base Nacional Comum Curricular (Brasil, 2018) ao mobilizar modelos termodinâmicos e propriedades dos materiais para investigar soluções energéticas contextualizadas. O @quadro-bncc apresenta as duas competências, as habilidades mobilizadas em cada uma e o modo como cada habilidade se articula na prática.

// Cada competência específica abre uma linha que ocupa as três colunas,
// seguida das habilidades dela.
#let competencia(numero, texto) = table.cell(colspan: 3, fill: luma(235))[*Competência específica #numero:* "#texto"]
#quadro(
  [Competências e habilidades da BNCC mobilizadas na atividade],
  [Elaboração própria, com base em Brasil (2018, p. 540-545)],
  columns: (auto, 1fr, 1fr),
  [Código], [Habilidade], [Articulação na prática],
  competencia(1)[Analisar fenômenos naturais e processos tecnológicos, com base nas relações entre matéria e energia, para propor ações individuais e coletivas que aperfeiçoem processos produtivos, minimizem impactos socioambientais e melhorem as condições de vida em âmbito local, regional e/ou global.],
  [EM13CNT102],
  ["Realizar previsões, avaliar intervenções e/ou construir protótipos de sistemas térmicos que visem à sustentabilidade, com base na análise dos efeitos das variáveis termodinâmicas e da composição dos sistemas naturais e tecnológicos."],
  [Os estudantes manipulam variáveis termodinâmicas (temperatura das fontes quente e fria) no protótipo do motor Stirling para prever e testar como a diferença térmica governa o trabalho mecânico realizado.],
  competencia(3)[Analisar situações-problema e avaliar aplicações do conhecimento científico e tecnológico e suas implicações no mundo, utilizando procedimentos e linguagens próprios das Ciências da Natureza, para propor soluções que considerem demandas locais, regionais e/ou globais, e comunicar suas descobertas e conclusões a públicos variados, em diversos contextos e por meio de diferentes mídias e tecnologias digitais de informação e comunicação (TDIC).],
  [EM13CNT301],
  ["Construir questões, elaborar hipóteses, previsões e estimativas, empregar instrumentos de medição e representar e interpretar modelos explicativos, dados e/ou resultados experimentais para construir, avaliar e justificar conclusões no enfrentamento de situações-problema sob uma perspectiva científica."],
  [Orienta a formulação de hipóteses, o controle de variáveis nos ensaios e a medição da rotação e do tempo de operação do volante.],
  [EM13CNT306],
  ["Avaliar os riscos envolvidos em atividades cotidianas, aplicando conhecimentos das Ciências da Natureza, para justificar o uso de equipamentos e comportamentos de segurança, visando à integridade física, individual e coletiva, e socioambiental."],
  [Fundamenta os cuidados obrigatórios no manuseio de chama aberta (vela), superfícies metálicas aquecidas e ferramentas de corte e perfuração durante a montagem e os testes.],
  [EM13CNT307],
  ["Analisar as propriedades específicas dos materiais para avaliar a adequação de seu uso em diferentes aplicações (industriais, cotidianas, arquitetônicas ou tecnológicas) e/ou propor soluções seguras e sustentáveis."],
  [Analisa-se a função física de cada material alternativo empregado na construção: a alta condutividade térmica do alumínio das latas na troca de calor, a estrutura porosa e metálica da palha de aço (Bombril) no pistão deslocador e a elasticidade da borracha da bexiga no diafragma de trabalho.],
) <quadro-bncc>

== Objetivos de aprendizagem

Os objetivos estão estruturados em progressão cognitiva, segundo a Taxonomia de Bloom revisada (Anderson; Krathwohl, 2001), que vai de lembrar a criar (lembrar → compreender → aplicar → analisar → avaliar → criar), e seguem a composição condição + verbo + objeto da ação + critério:

+ lembrar (identificar): a partir do vídeo tutorial e das peças do kit, _identificar_ as partes do motor Stirling (fonte quente, fonte fria, câmara, pistão deslocador, diafragma e volante), reconhecendo quais ficam em contato com a vela e quais com a água gelada;
+ compreender (explicar): a partir da observação do protótipo em funcionamento, _explicar_ as etapas de expansão e contração do ar confinado no interior da câmara do motor Stirling, relacionando-as às transferências de calor entre a zona quente (vela) e a zona fria (água gelada);
+ aplicar (experimentar): utilizando o protótipo construído com materiais reutilizáveis, _experimentar_ alterações controladas na diferença de temperatura entre a base e o topo da câmara (sem água, com água em temperatura ambiente e com água gelada ou gelo), registrando os efeitos sobre a rotação do volante;
+ analisar (investigar): com base nos dados empíricos coletados nos testes, _investigar_ como as propriedades físicas dos materiais (condutividade térmica do alumínio, área superficial da palha de aço no pistão deslocador e elasticidade da membrana de látex) interferem no ciclo termodinâmico do motor;
+ avaliar (justificar): diante das perdas de energia observadas no funcionamento do protótipo (atrito no virabrequim, dissipação térmica para o ambiente e aquecimento progressivo da zona fria), _justificar_ por que nenhuma máquina térmica converte integralmente o calor recebido em trabalho mecânico, conectando o fenômeno à Segunda Lei da Termodinâmica;
+ criar (propor): em grupos colaborativos, _propor_ melhorias estruturais ou substituições de materiais no protótipo para ampliar a diferença térmica e aumentar sua velocidade de rotação, fundamentando cada proposta nos conceitos físicos investigados.

= Estruturação da atividade prática

A atividade adota a abordagem de investigação (Oliveira, 2010): os estudantes levantam hipóteses, planejam e realizam os ensaios e discutem explicações, enquanto o professor orienta as atividades, incentiva e questiona as decisões da turma.

== Fundamentação didático-metodológica

A metodologia de ensino é o ensino por investigação articulado à aprendizagem baseada em problemas (ABP), em que uma situação-problema desafiadora antecede a formalização conceitual e mobiliza os estudantes a levantar hipóteses, testar variáveis e argumentar a partir de evidências.

As estratégias didáticas são a experimentação investigativa e a utilização de modelos físicos (protótipo do motor Stirling tipo beta), combinadas ao trabalho colaborativo em pequenos grupos e à socialização coletiva dos resultados.

O vídeo tutorial do canal Manual do Mundo (Construa..., 2016) atua como recurso didático de apoio técnico à montagem, juntamente com os insumos de baixo custo: latas de alumínio e de atum, palha de aço, CDs ou DVDs, conectores elétricos, bexiga, linha de pesca, vela e água gelada. Já o texto teórico (Apêndice A), o roteiro investigativo e a ficha de registro (Apêndice B) constituem os materiais didáticos elaborados para mediar a investigação. O texto teórico é entregue depois dos ensaios, como apoio à sistematização: lido antes, anteciparia as explicações que os estudantes devem construir a partir das próprias hipóteses.

Schulz ([2010]) propõe um roteiro experimental semelhante, elaborado no Colégio Espírito Santo, em Canoas (RS): a montagem de um motor Stirling com latas de refrigerante, joelho de PVC, balões de festa e CD, seguida da discussão, em grupo, de como e por que o motor funciona. Esse roteiro pode servir de apoio a quem queira variar o modelo do protótipo.

== O motor Stirling

O motor Stirling, cuja patente foi pedida em 1816 pelo escocês Robert Stirling (1790–1878), é uma máquina térmica de combustão externa e ciclo fechado: o calor vem de uma fonte externa (uma chama, a luz do sol concentrada, o calor residual de um fogão) e atravessa a parede do motor até uma massa fixa de gás, que nunca é trocada. Nos protótipos escolares, esse gás é o próprio ar; em motores de alto desempenho, usam-se hélio ou hidrogênio, que trocam calor com mais facilidade. Como não há explosões internas nem válvulas, o motor é silencioso e aceita qualquer fonte de calor, desde que haja diferença de temperatura entre uma zona quente e uma zona fria (Bromberg, 2010; Thombare; Verma, 2008).

Todo motor Stirling combina as mesmas peças: uma zona quente e uma zona fria; um deslocador, peça folgada que empurra o gás de uma zona para a outra sem realizar trabalho; um pistão de potência, ou um diafragma, que recebe a pressão do gás e realiza trabalho; e um virabrequim com volante, que mantém o movimento entre um ciclo e outro e defasa o deslocador e o pistão em cerca de um quarto de volta (90°). Muitos motores têm ainda um regenerador, material poroso entre as zonas, que guarda calor do gás quando ele vai para o lado frio e o devolve quando ele volta para o lado quente.

Conforme a disposição dessas peças, os motores Stirling classificam-se em três configurações (Kongtragool; Wongwises, 2003; Thombare; Verma, 2008), representadas na @fig-configuracoes:

+ alfa: dois pistões de potência, cada um em seu cilindro, um na zona quente e outro na zona fria, ligados ao mesmo virabrequim; não há deslocador, e são os próprios pistões que transferem o gás de um cilindro para o outro;
+ beta: o deslocador e o pistão de potência ficam no mesmo cilindro, alinhados, e a haste do deslocador atravessa o pistão de potência;
+ gama: o deslocador e o pistão de potência ficam em cilindros separados, ligados por um canal; é a configuração mais simples de construir, mas o volume do canal reduz a compressão do gás e, com ela, a potência.

No protótipo deste roteiro, o cilindro é a latinha de alumínio. O fundo dela, sobre a vela, é a zona quente; o alto, envolvido pela lata de atum com água gelada, é a zona fria. O deslocador de palha de aço corre dentro da latinha e, além de deslocar o ar, funciona como um regenerador rudimentar. O elemento de potência não é um pistão, mas um diafragma: a bexiga esticada sobre a boca da latinha, que sobe e desce com a pressão do ar e move o virabrequim por meio de hastes de clipe. Como a linha do deslocador atravessa o centro do diafragma, deslocador e diafragma ficam alinhados no mesmo cilindro: o protótipo é um motor Stirling do tipo beta, com um diafragma no lugar do pistão de potência.

// Esquemas das três configurações, fora de escala: zona quente em vermelho,
// zona fria em azul, deslocador hachurado e pistão de potência em cinza
// escuro, todos ligados ao virabrequim no alto.
#let configuracoes = {
  let quente = rgb("#a33b3b")
  let frio = rgb("#1266a0")
  let parede = 1pt + rgb("#3a414a")
  let escuro = rgb("#4a4f57")
  let (largura, altura) = (130pt, 170pt)
  let ret(x, y, w, h, ..estilo) = place(dx: x, dy: y, rect(width: w, height: h, ..estilo))
  let traco(a, b, espessura: 1.2pt, cor: escuro) = place(line(start: a, end: b, stroke: (paint: cor, thickness: espessura, cap: "round")))
  let deslocador(x, y, w, h) = ret(x, y, w, h, fill: tiling(
    size: (4pt, 4pt),
    place(line(start: (0pt, 0pt), end: (4pt, 4pt), stroke: 0.6pt + rgb("#6b727c"))),
  ), stroke: 0.6pt + rgb("#6b727c"))
  let pistao(x, y, w) = ret(x, y, w, 9pt, fill: escuro)
  let cilindro(x, y, w, h, zonas) = {
    // `zonas`: lista de (início, fim, cor), em frações da altura.
    for (a, b, cor) in zonas { ret(x, y + a * h, w, (b - a) * h, fill: cor.lighten(75%)) }
    ret(x, y, w, h, stroke: parede)
  }
  let virabrequim(c) = place(dx: c.at(0) - 11pt, dy: c.at(1) - 11pt, circle(radius: 11pt, stroke: 1pt + rgb("#8a93a0")))
  let painel(nome, corpo) = box(width: largura, {
    box(width: largura, height: altura, corpo)
    align(center, text(size: 10pt, weight: "bold", nome))
  })
  let alfa = painel[Alfa][
    #let c = (65pt, 24pt)
    #virabrequim(c)
    #cilindro(14pt, 52pt, 36pt, 92pt, ((0, 1, quente),))
    #cilindro(80pt, 52pt, 36pt, 92pt, ((0, 1, frio),))
    #traco((32pt, 144pt), (32pt, 158pt), espessura: 4pt, cor: rgb("#9aa1ab"))
    #traco((32pt, 158pt), (98pt, 158pt), espessura: 4pt, cor: rgb("#9aa1ab"))
    #traco((98pt, 158pt), (98pt, 144pt), espessura: 4pt, cor: rgb("#9aa1ab"))
    #pistao(15pt, 70pt, 34pt)
    #pistao(81pt, 92pt, 34pt)
    #traco((32pt, 70pt), (58pt, 28pt))
    #traco((98pt, 92pt), (72pt, 28pt))
  ]
  let beta = painel[Beta][
    #let c = (65pt, 24pt)
    #virabrequim(c)
    #cilindro(44pt, 46pt, 42pt, 112pt, ((0, 0.45, frio), (0.45, 1, quente)))
    #deslocador(48pt, 108pt, 34pt, 26pt)
    #pistao(45pt, 62pt, 40pt)
    #traco((65pt, 108pt), (62pt, 30pt), espessura: 0.8pt)
    #traco((73pt, 62pt), (72pt, 30pt))
  ]
  let gama = painel[Gama][
    #let c = (65pt, 24pt)
    #virabrequim(c)
    #cilindro(12pt, 46pt, 42pt, 112pt, ((0, 0.45, frio), (0.45, 1, quente)))
    #deslocador(16pt, 108pt, 34pt, 26pt)
    #cilindro(84pt, 66pt, 32pt, 56pt, ((0, 1, frio),))
    #traco((54pt, 70pt), (70pt, 70pt), espessura: 4pt, cor: rgb("#9aa1ab"))
    #traco((70pt, 70pt), (70pt, 135pt), espessura: 4pt, cor: rgb("#9aa1ab"))
    #traco((70pt, 135pt), (100pt, 135pt), espessura: 4pt, cor: rgb("#9aa1ab"))
    #traco((100pt, 135pt), (100pt, 122pt), espessura: 4pt, cor: rgb("#9aa1ab"))
    #pistao(85pt, 82pt, 30pt)
    #traco((33pt, 108pt), (58pt, 30pt), espessura: 0.8pt)
    #traco((100pt, 82pt), (72pt, 30pt))
  ]
  let legenda(amostra, nome) = box[#box(baseline: 15%, amostra) #h(3pt) #nome]
  align(center, {
    grid(columns: 3, column-gutter: 18pt, alfa, beta, gama)
    v(8pt)
    set text(size: 9pt)
    legenda(rect(width: 10pt, height: 8pt, fill: quente.lighten(75%), stroke: 0.5pt + quente))[zona quente]
    h(12pt)
    legenda(rect(width: 10pt, height: 8pt, fill: frio.lighten(75%), stroke: 0.5pt + frio))[zona fria]
    h(12pt)
    legenda(rect(width: 10pt, height: 8pt, fill: tiling(size: (3pt, 3pt), place(line(start: (0pt, 0pt), end: (3pt, 3pt), stroke: 0.5pt + rgb("#6b727c")))), stroke: 0.5pt + rgb("#6b727c")))[deslocador]
    h(12pt)
    legenda(rect(width: 10pt, height: 8pt, fill: escuro))[pistão de potência]
    h(12pt)
    legenda(circle(radius: 4.5pt, stroke: 1pt + rgb("#8a93a0")))[virabrequim]
  })
}

#figura(
  [Configurações alfa, beta e gama do motor Stirling],
  [Elaboração própria. Esquemas fora de escala],
  configuracoes,
) <fig-configuracoes>

== O ciclo Stirling

O motor Stirling funciona com uma massa de ar fechada que passa, alternadamente, por uma região quente e por uma região fria. No modelo ideal, esse ar percorre um ciclo de quatro transformações, que a @fig-ciclo representa no diagrama pressão × volume: duas isotérmicas, nas temperaturas da fonte quente (_T_#sub[q]) e da fonte fria (_T_#sub[f]), ligadas por duas transformações a volume constante.

#figura(
  [Ciclo Stirling ideal no diagrama pressão × volume],
  [Elaboração própria],
  diagrama-pv(310pt, 220pt),
) <fig-ciclo>

As quatro etapas do ciclo são:

+ aquecimento a volume constante (1): o deslocador leva o ar para a zona quente, onde ele recebe calor; temperatura e pressão sobem de _T_#sub[f] a _T_#sub[q], sem variação de volume;
+ expansão isotérmica (2): à temperatura _T_#sub[q], o ar continua recebendo calor e se expande, empurrando o diafragma; é nessa etapa que o motor realiza trabalho;
+ resfriamento a volume constante (3): o deslocador leva o ar para a zona fria, onde ele cede calor; temperatura e pressão caem de _T_#sub[q] a _T_#sub[f];
+ compressão isotérmica (4): à temperatura _T_#sub[f], o ar é comprimido pelo diafragma, impulsionado pelo volante, e cede calor à fonte fria.

A área delimitada pelo ciclo, sombreada na @fig-ciclo, corresponde ao trabalho líquido realizado a cada volta. Como a expansão ocorre a uma pressão maior que a compressão, o trabalho obtido na expansão supera o consumido na compressão, e, quanto maior a diferença entre _T_#sub[q] e _T_#sub[f], maior essa área. No protótipo, a vela faz o papel da fonte quente, e a água gelada, o da fonte fria; a palha de aço do deslocador, além de mover o ar, ajuda nas trocas de calor entre as duas zonas. O protótipo não percorre exatamente o ciclo ideal, mas o modelo orienta a sistematização teórica: explica por que o motor acelera com água gelada e desacelera quando a água esquenta.

Esse ganho tem um limite. Pela Segunda Lei da Termodinâmica, nenhuma máquina que opere entre duas fontes supera o rendimento de Carnot, _η_ = 1 − _T_#sub[f]/_T_#sub[q], com as temperaturas em kelvin; o ciclo Stirling ideal, com regeneração perfeita, atinge exatamente esse limite (Thombare; Verma, 2008). Com o lado quente a cerca de 200 °C, por exemplo (uma estimativa para o fundo da latinha, que fica bem mais frio que a chama da vela, acima de 1000 °C), o rendimento máximo é de cerca de 42% com água gelada (0 °C) e de cerca de 37% com água em temperatura ambiente (25 °C): resfriar o lado frio aumenta o trabalho que se pode obter do mesmo calor, como mostra o gráfico do Apêndice A. O protótipo fica muito abaixo desse limite, por causa do atrito, dos vazamentos e da regeneração imperfeita da palha de aço.

== Preparação da aula

Como a cola branca usada para vedar a câmara (junção da lata de alumínio com a lata de atum) e unir os CDs do volante exige cerca de dois dias para secagem completa, a construção do protótipo se divide em dois encontros. No primeiro, os grupos preparam e colam as peças; no segundo, ao menos dois dias depois, fazem a montagem final das partes móveis, a formulação de hipóteses e a experimentação investigativa. O @quadro-montagem, no Apêndice B, guia os estudantes nas duas partes. Os cortes com abridor de lata e estilete e os furos com furadeira ficam a cargo do professor.

== Papéis na abordagem

=== Papel do professor

Cabe ao professor:

+ apresentar o problema disparador ("O que faz o motor Stirling girar mais rápido ou parar?");
+ assegurar os protocolos de segurança no uso de fontes de calor e ferramentas cortantes (EM13CNT306);
+ circular entre os grupos formulando questões mediadoras sem antecipar respostas, como "Por que o motor perde velocidade se a água superior esquentar?" e "Qual seria o efeito de compactar demais ou retirar a palha de aço?";
+ conduzir a sistematização teórica final sobre ciclos termodinâmicos e propriedades dos materiais, com apoio do texto teórico (Apêndice A), entregue só depois dos ensaios.

=== Papel do aluno

Cabe aos estudantes:

+ construir o protótipo, em dois encontros, seguindo o passo a passo do Apêndice B;
+ trabalhar em equipe para levantar hipóteses explicativas;
+ planejar ensaios controlando uma variável por vez;
+ realizar os testes práticos no protótipo;
+ registrar dados quantitativos (rotações por minuto e tempo de funcionamento) e qualitativos;
+ defender suas conclusões com base nos resultados obtidos.

=== Formato do roteiro

O roteiro investigativo entregue aos estudantes (Apêndice B) é semiestruturado: aberto quanto à elaboração de hipóteses, ao desenho dos testes comparativos e à análise dos resultados, contém as normas de segurança e a estrutura da tabela de coleta de dados. Traz também o passo a passo da construção do protótipo (@quadro-montagem), com uma ressalva: construir o motor é preparar o instrumento, etapa que antecede a investigação e não entra na classificação do @quadro-etapas. As condições de teste do @quadro-registro e o modo de medir a rotação aparecem como sugestões, que cada grupo pode adotar ou substituir ao planejar seus ensaios.

== Categoria do experimento e nível de participação

Pella (1961 _apud_ De Jong, 1998) classifica as atividades experimentais em seis categorias, conforme quem realiza cada etapa do procedimento, o professor (P) ou o aluno (A): da categoria I, em que os estudantes apenas tiram conclusões, à VI, em que eles mesmos identificam e formulam o problema a investigar. Esta atividade enquadra-se na categoria V (nível 5, investigação): o professor propõe o problema, e os estudantes assumem as demais etapas, como mostra o @quadro-etapas.

#quadro(
  [Responsável por cada etapa do procedimento],
  [Elaboração própria, com base em Pella (1961 _apud_ De Jong, 1998)],
  columns: (auto, auto, 1fr),
  [Etapa do procedimento], [Responsável], [Justificativa pedagógica],
  [Levantar um problema], [P (professor)], [O professor propõe a questão-problema central ("O que faz o motor girar mais rápido ou parar?") para garantir o alinhamento ao tema da energia e às habilidades EM13CNT102 e EM13CNT307.],
  [Formular hipóteses], [A (aluno)], [Os estudantes elaboram previsões próprias sobre como a variação de temperatura e as propriedades dos materiais alteram a expansão e a contração do ar na câmara.],
  [Planejar um experimento], [A (aluno)], [Cada grupo decide a sequência de ensaios, define quais variáveis manter constantes (por exemplo, mesma vela e mesmo impulso inicial) e escolhe como medir a rotação.],
  [Realizar um experimento], [A (aluno)], [Os alunos operam o protótipo, ajustam o alinhamento do virabrequim e dos pistões e executam os testes térmicos e de materiais.],
  [Registrar dados/observações], [A (aluno)], [Os grupos cronometram os ensaios, contam as rotações do volante e anotam anomalias (por exemplo, travamento por atrito ou perda de vedação).],
  [Tirar conclusões], [A (aluno)], [Os estudantes interpretam os dados coletados, validam ou refutam suas hipóteses iniciais e explicam o papel do gradiente térmico e dos materiais.],
) <quadro-etapas>

// Nas questões, as alternativas são indicadas por letras maiúsculas, como no
// gabarito.
#[
#set enum(numbering: "A)")

= Instrumento de avaliação

Para verificar a apropriação teórica dos estudantes, propõe-se um bloco de avaliação complementar com cinco questões fechadas, contextualizadas na realidade do campo. Cada questão traz o gabarito comentado, com a justificativa da alternativa correta e a análise dos distratores.

== Questão 1

Em uma propriedade da agricultura familiar, um grupo de estudantes do Ensino Médio investigou a possibilidade de aproveitar o calor residual da chapa de um fogão a lenha para acionar um pequeno motor Stirling destinado a ventilar uma estufa de secagem de sementes. Durante os testes com o protótipo construído com latas de alumínio, os estudantes notaram que, após 15 minutos de operação contínua sem reposição de água fria no reservatório superior, o volante desacelerou gradualmente até parar, mesmo com a fonte quente mantendo a mesma intensidade.

Com base nos princípios da Termodinâmica, o motor parou porque:

+ o ar confinado no interior da câmara escapou totalmente através da membrana de borracha devido à alta pressão térmica.
+ o calor conduzido pelas paredes metálicas aqueceu a parte superior do motor, reduzindo a diferença de temperatura (Δ#emph[T]) entre as zonas quente e fria.
+ a palha de aço do pistão deslocador sofreu fusão parcial ao entrar em contato contínuo com a base aquecida da lata.
+ o aumento da temperatura da zona fria elevou excessivamente o rendimento térmico da máquina, travando o virabrequim por excesso de torque.

*Gabarito comentado: alternativa B.* O motor Stirling opera a partir de ciclos de expansão e contração de um gás confinado entre uma fonte quente e uma fonte fria. À medida que o calor é conduzido pela lata de alumínio e transferido para a parte superior sem renovação do resfriamento, a temperatura da zona fria aumenta, diminuindo o gradiente térmico (Δ#emph[T]) necessário para contrair o gás e sustentar o ciclo mecânico.

_Alternativa A, incorreta:_ em um sistema devidamente vedado, a parada ocorre pela equalização térmica interna, e não pela perda total da massa de gás.

_Alternativa C, incorreta:_ a palha de aço fica dentro da câmara, longe da chama, e a base da lata não chega perto do ponto de fusão do aço (acima de 1300 °C): se chegasse, o próprio alumínio da lata, que funde a cerca de 660 °C, derreteria antes.

_Alternativa D, incorreta:_ pelo contrário, o rendimento máximo de uma máquina térmica (rendimento de Carnot, _η_ = 1 − _T_#sub[f]/_T_#sub[q]) _diminui_ quando a temperatura da fonte fria (_T_#sub[f]) se aproxima da temperatura da fonte quente (_T_#sub[q]).

== Questão 2

Durante uma oficina de tecnologias sociais em uma Escola Família Agrícola (EFA), estudantes construíram um motor Stirling utilizando uma lata de alumínio, uma lata de atum, um pistão deslocador de palha de aço (Bombril) e um diafragma elástico feito com bexiga de látex. Ao analisar a sequência de transformações energéticas e mecânicas durante um ciclo completo de operação, um estudante descreveu o movimento interno dos componentes.

Assinale a alternativa que descreve corretamente a relação física entre o aquecimento/resfriamento do gás e o movimento das peças móveis do protótipo:

+ Quando o ar interno é aquecido pela vela, ele se contrai, puxando a bexiga para baixo e empurrando o pistão de palha de aço contra a chama.
+ A vela gera uma corrente elétrica por indução na lata de alumínio, que magnetiza a palha de aço e faz girar o volante de CDs.
+ Ao ser aquecido na base, o ar se expande e empurra a bexiga para cima; ao mesmo tempo, o pistão de palha de aço desloca o ar para a zona resfriada superior, provocando sua contração e o retorno da bexiga.
+ A água gelada colocada na parte superior reage quimicamente com o alumínio da lata, liberando gás hidrogênio que movimenta o virabrequim.

*Gabarito comentado: alternativa C.* O funcionamento termomecânico ocorre em ciclo fechado: o calor da chama provoca a expansão térmica do ar interno, que pressiona o diafragma de bexiga para cima e aciona o virabrequim; simultaneamente, o deslocamento da palha de aço movimenta o ar para a região superior resfriada pela água gelada, fazendo o ar esfriar, contrair e puxar a bexiga para baixo, reiniciando o ciclo.

_Alternativa A, incorreta:_ inverte o comportamento térmico dos gases: ao ser aquecido, o ar confinado _aumenta_ de volume (expande), e não se contrai.

_Alternativa B, incorreta:_ o motor Stirling é uma máquina térmica (converte energia térmica em mecânica), não um motor eletromagnético.

_Alternativa D, incorreta:_ não há reação química geradora de hidrogênio; a água gelada atua exclusivamente como reservatório térmico (fonte fria) para retirar calor do sistema.

== Questão 3

Na construção de protótipos térmicos sustentáveis para comunidades rurais, a seleção adequada de materiais de baixo custo depende diretamente de suas propriedades físicas (EM13CNT307). No motor Stirling artesanal, três materiais desempenham funções críticas: o alumínio na câmara principal, a palha de aço no pistão deslocador e a borracha de látex na tampa superior.

A associação correta entre o material empregado, sua propriedade física predominante e sua função no motor está expressa em:

+ Alumínio: baixa condutividade térmica, impedindo que o calor da vela chegue ao ar interno da câmara.
+ Palha de aço: estrutura metálica porosa com grande área de contato, permitindo a passagem do ar e auxiliando nas trocas rápidas de calor entre as zonas quente e fria.
+ Borracha de látex: alta rigidez mecânica, impedindo qualquer variação de volume na câmara de ar durante o aquecimento.
+ Palha de aço: excelente isolante térmico, bloqueando completamente a transferência de calor entre a base e o topo da lata.

*Gabarito comentado: alternativa B.* O pistão deslocador feito com palha de aço aberta precisa correr livremente dentro da lata permitindo que o ar flua através de seus interstícios entre a parte inferior (quente) e a superior (fria), atuando inclusive como um regenerador térmico rudimentar devido à grande área superficial dos fios metálicos.

_Alternativa A, incorreta:_ o alumínio possui _alta_ condutividade térmica, característica essencial na base da lata para transferir rapidamente o calor da vela para o ar confinado.

_Alternativa C, incorreta:_ a bexiga de látex precisa ter _alta elasticidade_ para deformar-se reversivelmente (estufar e retrair) a cada variação de pressão/volume do gás.

_Alternativa D, incorreta:_ o aço é um condutor térmico, e a função do deslocador não é bloquear o fluxo de ar, mas movimentá-lo alternadamente entre as duas zonas térmicas.

== Questão 4

Ao comparar o motor Stirling movido a biomassa local com um motor convencional a diesel utilizado em uma propriedade agrícola, estudantes discutiram por que apenas uma fração do calor liberado na queima do combustível se transforma efetivamente em movimento útil no eixo do volante.

De acordo com as leis da Termodinâmica, essa limitação ocorre porque:

+ a Primeira Lei da Termodinâmica proíbe que a energia térmica seja convertida em energia cinética de rotação.
+ toda máquina térmica operando em ciclos precisa rejeitar parte do calor absorvido para uma fonte fria, além de sofrer perdas por atrito mecânico e dissipação para o ambiente (Segunda Lei da Termodinâmica).
+ o princípio da conservação da energia determina que o trabalho mecânico produzido deve ser sempre maior do que o calor fornecido pela chama.
+ a energia térmica da vela é totalmente destruída durante a contração do ar na parte superior do motor.

*Gabarito comentado: alternativa B.* Segundo o enunciado de Kelvin-Planck da Segunda Lei da Termodinâmica, é impossível construir uma máquina térmica que, operando em ciclos, converta integralmente em trabalho todo o calor recebido de uma fonte quente; parte da energia térmica deve ser obrigatoriamente cedida à fonte fria (água gelada), somando-se às dissipações por atrito no virabrequim e perdas para o ar externo.

_Alternativa A, incorreta:_ a Primeira Lei estabelece a conservação da energia e permite a conversão de calor em trabalho (Δ#emph[U] = _Q_ − _W_), desde que respeitado o balanço energético.

_Alternativa C, incorreta:_ pela conservação da energia, o trabalho útil nunca pode superar o calor absorvido da fonte quente (_W_ < _Q_#sub[q]).

_Alternativa D, incorreta:_ a energia não é destruída (Princípio da Conservação da Energia), mas transferida na forma de calor para a água da fonte fria e para a vizinhança.

== Questão 5

Para investigar experimentalmente a influência do gradiente térmico no desempenho do motor Stirling (EM13CNT301), estudantes de uma escola do campo realizaram três ensaios mantendo idênticos o protótipo, o tipo de vela, o tempo de pré-aquecimento (45 segundos) e o impulso inicial dado ao volante. Os resultados médios obtidos estão registrados na @tabela-ensaios.

#tabela(
  [Resultados médios dos ensaios com o motor Stirling],
  [Elaboração própria],
  columns: (auto, 2fr, 1fr, 1fr, 1fr),
  align: (center, left, center, center, center),
  [Ensaio], [Condição do reservatório superior (zona fria)], [Temperatura inicial da água (°C)], [Rotação média do volante (RPM)], [Tempo de operação contínua (min)],
  [I], [Sem água (apenas ar ambiente)], [—], [42], [3,5],
  [II], [Água de poço em temperatura ambiente], [24], [78], [9,0],
  [III], [Água resfriada com cubos de gelo], [3], [126], [16,5],
) <tabela-ensaios>

Analisando o planejamento experimental e os dados obtidos pelos estudantes, conclui-se que:

+ o experimento apresentou falha metodológica grave, pois os estudantes deveriam ter trocado simultaneamente a vela e a temperatura da água em cada ensaio.
+ a presença de água com gelo no Ensaio III aumentou a capacidade de retirada de calor na zona fria e ampliou a diferença de temperatura com a base, elevando tanto a frequência de rotação quanto a autonomia do motor.
+ a água em temperatura ambiente (Ensaio II) apresentou pior desempenho do que o sistema sem água (Ensaio I), pois o peso da água impediu o movimento do pistão deslocador.
+ a velocidade de rotação do motor independe da temperatura da zona fria, variando apenas em função do diâmetro do CD utilizado como volante.

*Gabarito comentado: alternativa B.* O controle adequado de variáveis isolou o efeito da temperatura da fonte fria. No Ensaio III, a água a 3 °C (e o calor latente de fusão do gelo) mantém a zona fria em temperatura baixa por mais tempo, maximizando o gradiente térmico (Δ#emph[T]) e acelerando a contração do ar interno, o que resultou em maior rotação (126 RPM) e maior tempo de operação (16,5 min).

_Alternativa A, incorreta:_ manter a vela e o pré-aquecimento constantes é justamente o procedimento correto de controle de variáveis em uma investigação científica.

_Alternativa C, incorreta:_ os dados da tabela mostram o oposto: o Ensaio II teve desempenho superior ao Ensaio I (78 RPM contra 42 RPM), e a água fica na parte externa à câmara selada (dentro da lata de atum, ao redor do alto da câmara), sem tocar nem pesar sobre o pistão interno.

_Alternativa D, incorreta:_ os dados empíricos comprovam forte dependência entre a temperatura da zona fria e a rotação do volante (42, 78 e 126 RPM).
]

// Referências que o texto teórico (Apêndice A) também cita: a versão avulsa
// dele (texto-teorico.typ) as repete no quadro "Para saber mais".
#let referencias-do-texto = (
  ashworth: [ASHWORTH, William B. Robert Stirling. *Scientist of the Day*, Kansas City: Linda Hall Library, 25 out. 2019. Disponível em: https://www.lindahall.org/about/news/scientist-of-the-day/robert-stirling. Acesso em: 26 nov. 2026.],
  bromberg: [BROMBERG, Howard. Robert Stirling. In: BENSON, Alvin K. (ed.). *Great lives from history*: inventors and inventions. Pasadena: Salem Press, 2010. v. 4, p. 1037-1039.],
  dreier: [DREIER, Casey. NASA just cancelled its advanced spacecraft power program. *The Planetary Society*, [_S. l._], 15 nov. 2013. Disponível em: https://www.planetary.org/articles/20131115-nasa-just-cancelled-its-asrg-program. Acesso em: 26 nov. 2026.],
  kongtragool: [KONGTRAGOOL, Bancha; WONGWISES, Somchai. A review of solar-powered Stirling engines and low temperature differential Stirling engines. *Renewable and Sustainable Energy Reviews*, v. 7, n. 2, p. 131-154, 2003. DOI: https://doi.org/10.1016/S1364-0321(02)00053-9.],
  podesser: [PODESSER, Erich. Electricity production in rural villages with a biomass Stirling engine. *Renewable Energy*, v. 16, n. 1, p. 1049-1052, 1999. DOI: https://doi.org/10.1016/S0960-1481(98)00369-3.],
  saab: [SAAB. The secret to the world's most silent submarine. *Saab*, [_S. l._], 24 mar. 2015. Disponível em: https://saab.com/newsroom/stories/2015/march/the-secret-to-the-worlds-most-silent-submarine. Acesso em: 26 nov. 2026.],
  thombare: [THOMBARE, D. G.; VERMA, S. K. Technological development in the Stirling cycle engines. *Renewable and Sustainable Energy Reviews*, v. 12, n. 1, p. 1-38, 2008. DOI: https://doi.org/10.1016/j.rser.2006.07.001.],
)

#heading(numbering: none)[Referências]

// Referências conforme a NBR 6023: alinhadas à esquerda, em espaçamento
// simples, sem recuo e separadas por uma linha em branco de espaçamento simples.
#[
  #set text(..edges(1))
  #set par(justify: false, first-line-indent: 0pt, spacing: 1.1499 * 12pt)

  ANDERSON, Lorin W.; KRATHWOHL, David R. (ed.). *A taxonomy for learning, teaching, and assessing*: a revision of Bloom's taxonomy of educational objectives. New York: Longman, 2001.

  #referencias-do-texto.ashworth

  BRASIL. Ministério da Educação. *Base Nacional Comum Curricular*. Brasília: MEC, 2018. Disponível em: https://www.gov.br/mec/pt-br/cne/arquivos/bncc_ensino_medio.pdf. Acesso em: 25 nov. 2026.

  #referencias-do-texto.bromberg

  // Vídeo sem autoria individual: entra pelo título, como no exemplo da NBR
  // 6023 para vídeos do YouTube.
  CONSTRUA um motor movido a vela (motor Stirling). [_S. l._: _s. n._], 2016. 1 vídeo (15 min). Publicado pelo canal Manual do Mundo. Disponível em: https://www.youtube.com/watch?v=egNrHP6pMUo. Acesso em: 25 nov. 2026.

  DE JONG, Onno. Los experimentos que plantean problemas en las aulas de química: dilemas y soluciones. *Enseñanza de las Ciencias*, Barcelona, v. 16, n. 2, p. 305-314, 1998. Disponível em: https://ensciencias.uab.cat/article/view/v16-n2-jong/2040. Acesso em: 25 nov. 2026.

  #referencias-do-texto.dreier

  #referencias-do-texto.kongtragool

  OLIVEIRA, Jane Raquel Silva de. Contribuições e abordagens das atividades experimentais no ensino de ciências: reunindo elementos para a prática docente. *Acta Scientiae*, Canoas, v. 12, n. 1, p. 139-153, jan./jun. 2010. Disponível em: http://www.periodicos.ulbra.br/index.php/acta/article/download/31/28. Acesso em: 25 nov. 2026.

  // A página não traz data; 2010 é o ano de criação registrado no PDF.
  #referencias-do-texto.podesser

  #referencias-do-texto.saab

  SCHULZ, Daniel. *Roteiro experimental*: projeto motor Stirling. Canoas: Colégio Espírito Santo, [2010]. Disponível em: https://www.if.ufrgs.br/~dschulz/motor. Acesso em: 25 nov. 2026.

  #referencias-do-texto.thombare

]

// Texto teórico do grupo para os estudantes, do Google Docs ("O Motor
// Stirling: Transformando Calor em Movimento"). De propósito, foge das regras
// da ABNT para ficar mais convidativo: fonte Inter, cores, ilustrações e um
// gráfico. Só o título do apêndice segue o padrão do documento. A redação é a
// do grupo; as duas últimas seções, que eram listas, foram reescritas em prosa.
// O texto fica numa função para servir também à versão avulsa, entregue aos
// estudantes (texto-teorico.typ). Com `referencias`, uma lista de referências completas, o quadro "Para saber
// mais" as traz no fim, em vez de remeter às Referências do roteiro.
#let texto-teorico(referencias: none) = [
// Paleta do apêndice: o quente e o frio do motor, mais o verde do campo.
#let quente = rgb("#d1495b")
#let morno = rgb("#e07a1f")
#let amarelo = rgb("#ffd166")
#let frio = rgb("#2b7bb9")
#let campo = rgb("#2f8f5b")
#let tinta = rgb("#1f2a37")
#let apoio = rgb("#5b6472")

#set text(font: "Inter", size: 10.5pt, fill: tinta, top-edge: "cap-height", bottom-edge: "baseline")
#set par(justify: true, leading: 0.85em, spacing: 1.25em, first-line-indent: 0pt)
#set block(spacing: 1.25em)
// Termos-chave em negrito, com marca-texto.
#show strong: it => highlight(fill: amarelo.lighten(35%), extent: 1.5pt, it)

// Gota de fogo, de largura `t` e altura 1,4 t.
#let gota(t, cor) = curve(
  fill: cor,
  curve.move((0.5 * t, 0pt)),
  curve.cubic((0.58 * t, 0.38 * t), (t, 0.58 * t), (t, 0.98 * t)),
  curve.cubic((t, 1.24 * t), (0.78 * t, 1.4 * t), (0.5 * t, 1.4 * t)),
  curve.cubic((0.22 * t, 1.4 * t), (0pt, 1.24 * t), (0pt, 0.98 * t)),
  curve.cubic((0pt, 0.58 * t), (0.42 * t, 0.38 * t), (0.5 * t, 0pt)),
  curve.close(),
)
#let chama(t) = box(width: t, height: 1.4 * t, {
  place(gota(t, morno))
  place(dx: 0.22 * t, dy: 0.56 * t, gota(0.56 * t, amarelo))
})

// Floco de neve de seis pontas, num quadrado de lado `t`.
#let floco(t, cor) = box(width: t, height: t, {
  let c = t / 2
  let traco = (paint: cor, thickness: t / 13, cap: "round")
  let ponto(r, a) = (c + r * calc.cos(a), c + r * calc.sin(a))
  for k in range(6) {
    let a = k * 60deg
    place(line(start: (c, c), end: ponto(c * 0.95, a), stroke: traco))
    let base = ponto(c * 0.55, a)
    for s in (1, -1) {
      let b = a + s * 45deg
      place(line(start: base, end: (base.at(0) + c * 0.3 * calc.cos(b), base.at(1) + c * 0.3 * calc.sin(b)), stroke: traco))
    }
  }
})

// Ponta de seta em `p`, apontando para o ângulo `dir`.
#let seta(p, dir, cor) = {
  let (x, y) = p
  let gira((u, v)) = (
    x + (u * calc.cos(dir) - v * calc.sin(dir)) * 1pt,
    y + (u * calc.sin(dir) + v * calc.cos(dir)) * 1pt,
  )
  place(polygon(fill: cor, ..((6, 0), (-4, 4.5), (-4, -4.5)).map(gira)))
}

// Título de seção: etiqueta colorida, levemente torta.
#let secao(cor, titulo) = block(above: 22pt, below: 12pt, sticky: true, rotate(-1.2deg, reflow: true, box(
  fill: cor,
  radius: 6pt,
  inset: (x: 11pt, y: 8pt),
  text(fill: white, weight: "bold", size: 13pt, titulo),
)))

// Legenda das ilustrações: curta, em itálico.
#let legenda(corpo) = block(above: 6pt, below: 14pt, align(center, text(size: 8.5pt, style: "italic", fill: apoio, corpo)))

// Abertura.
#block(width: 100%, radius: 12pt, inset: (x: 18pt, y: 14pt), breakable: false, fill: gradient.linear(quente, morno, frio), grid(
  columns: (auto, 1fr, auto),
  align: horizon,
  column-gutter: 14pt,
  chama(30pt),
  align(center, {
    set text(fill: white)
    set par(leading: 0.6em)
    text(size: 8pt, weight: "bold", tracking: 1.5pt)[TEXTO DE APOIO]
    v(9pt)
    text(size: 24pt, weight: "bold")[O Motor Stirling]
    v(7pt)
    text(size: 13pt)[Transformando calor em movimento]
  }),
  floco(36pt, white),
))

#let carimbo = rotate(10deg, reflow: true, circle(radius: 44pt, stroke: 2pt + quente, inset: 2pt, align(center + horizon, {
  set text(fill: quente, weight: "bold", size: 9pt, tracking: 0.6pt)
  set par(leading: 0.45em, justify: false)
  [COMBUSTÃO \ EXTERNA \ #text(size: 12pt)[+] \ CICLO \ FECHADO]
})))

#grid(
  columns: (1fr, 100pt),
  column-gutter: 14pt,
  align: horizon,
  [Vocês já pararam para pensar como uma simples chama ou o calor de uma xícara de café pode fazer uma roda girar sem parar? O que vocês estão vendo funcionar aqui hoje é uma reprodução do *motor Stirling*, inventado em 1816 pelo pastor escocês Robert Stirling. Diferente do motor de um carro ou de um trator, onde o combustível explode lá dentro, o motor Stirling é uma máquina de *combustão externa* e *ciclo fechado*. Isso significa que o calor vem de fora e o gás que está lá dentro — geralmente apenas ar comum — nunca sai do motor; ele apenas se movimenta de um lado para o outro.],
  carimbo,
)

#secao(quente)[Como ele funciona na prática?]

Para entender o movimento deste motor, observe que ele precisa de duas coisas essenciais: uma *fonte quente* (onde aplicamos o calor) e uma *fonte fria* (o lado que fica em contato com o ar do ambiente ou, no nosso protótipo, com a água gelada da lata de atum). O funcionamento acontece em uma dança contínua de quatro passos:

// Roda do ciclo: as quatro etapas em sentido horário, as duas quentes no
// alto e à direita, as duas frias embaixo e à esquerda.
#let roda(tam) = box(width: tam, height: tam, {
  let c = tam / 2
  let r = tam * 0.34
  let ponto(a, raio: r) = (c + raio * calc.cos(a), c + raio * calc.sin(a))
  let etapas = (
    (-90deg, quente, [1 Aquecimento]),
    (0deg, quente, [2 Expansão]),
    (90deg, frio, [3 Resfriamento]),
    (180deg, frio, [4 Compressão]),
  )
  for (a, _, _) in etapas {
    let (a0, a1) = (a + 24deg, a + 66deg)
    let pts = range(21).map(i => ponto(a0 + (a1 - a0) * i / 20))
    place(curve(stroke: (paint: apoio.lighten(30%), thickness: 2.5pt, cap: "round"), curve.move(pts.first()), ..pts.slice(1).map(p => curve.line(p))))
    seta(pts.last(), a1 + 90deg, apoio.lighten(30%))
  }
  for (a, cor, nome) in etapas {
    let (x, y) = ponto(a)
    let rotulo = box(fill: cor, radius: 8pt, inset: (x: 7pt, y: 6pt), text(fill: white, weight: "bold", size: 8.5pt, nome))
    context {
      let m = measure(rotulo)
      place(dx: x - m.width / 2, dy: y - m.height / 2, rotulo)
    }
  }
  let (hx, hy) = ponto(-45deg, raio: r * 0.62)
  place(dx: hx - 9pt, dy: hy - 12.6pt, chama(18pt))
  let (fx, fy) = ponto(135deg, raio: r * 0.62)
  place(dx: fx - 10pt, dy: fy - 10pt, floco(20pt, frio))
  place(dx: c - 30pt, dy: c - 14pt, box(width: 60pt, align(center, text(size: 8pt, fill: apoio)[o ar preso \ na câmara])))
})

#let passo(n, cor, nome, corpo) = grid(
  columns: (auto, 1fr),
  column-gutter: 8pt,
  selo(n, cor, raio: 8pt),
  par(justify: false, text(size: 10pt)[#text(weight: "bold", fill: cor, nome) #corpo]),
)

#block(breakable: false, grid(
  columns: (172pt, 1fr),
  column-gutter: 14pt,
  align: horizon,
  roda(172pt),
  stack(
    spacing: 7pt,
    passo(1, quente, [Aquecimento:], [O ar preso na câmara recebe calor da fonte quente.]),
    passo(2, quente, [Expansão:], [Ao esquentar, as moléculas do gás ganham energia, agitam-se mais rápido e ocupam mais espaço. Esse aumento de pressão empurra o pistão, gerando movimento (trabalho mecânico) e fazendo o volante girar.]),
    passo(3, frio, [Resfriamento:], [O movimento do próprio motor empurra esse ar quente para o lado frio. Lá, ele perde calor para o ambiente.]),
    passo(4, frio, [Compressão:], [Quando esfria, o gás se contrai (diminui de volume e pressão). Isso, junto com o embalo do volante, traz o pistão de volta para a posição inicial, recomeçando todo o ciclo.]),
  ),
) + legenda[Quente, frio, quente, frio… e a roda (do volante) vai girando.])

// Bilhete "Você sabia?", com um pedaço de fita adesiva no alto. A largura é
// fixa: em porcentagem, dentro do `rotate`, o fundo ficava mais baixo que o
// texto, e a última linha vazava.
#align(center, rotate(-1.5deg, reflow: true, block(width: 380pt, fill: rgb("#fff1a8"), inset: (x: 16pt, top: 16pt, bottom: 14pt), radius: 2pt, breakable: false, {
  place(top + center, dy: -24pt, rotate(4deg, rect(width: 64pt, height: 15pt, fill: rgb("#d9d2bf").transparentize(25%))))
  set align(left)
  block(below: 8pt, text(weight: "bold", size: 12pt, fill: morno.darken(25%))[Você sabia?])
  [Muitos motores Stirling também possuem uma peça interna chamada *regenerador*, que funciona como uma "esponja térmica": ela guarda parte do calor quando o ar vai para o lado frio e devolve esse calor quando o ar volta para o lado quente, evitando desperdício de energia.]
})))

#secao(frio)[A Física por trás do experimento]

Ao observar esse pequeno motor girando, estamos vendo na prática as principais leis da *Termodinâmica* e o *comportamento dos gases*:

#let cartao(cor, titulo, corpo) = block(
  width: 100%,
  fill: cor.lighten(90%),
  stroke: (left: 4pt + cor),
  radius: (right: 6pt),
  inset: (x: 12pt, y: 10pt),
  above: 9pt,
  below: 9pt,
  breakable: false,
  {
    block(below: 7pt, text(weight: "bold", fill: cor.darken(15%), titulo))
    corpo
  },
)

#cartao(morno)[Comportamento dos Gases (Lei de Charles e Gay-Lussac)][É o princípio básico que move o pistão. Quando aquecemos um gás preso, sua temperatura sobe e, consequentemente, sua pressão e seu volume tentam aumentar. Quando o resfriamos, ocorre o oposto. É essa variação cíclica de volume e pressão que cria a força mecânica.]
#cartao(campo)[Primeira Lei da Termodinâmica (Conservação de Energia)][A energia não é criada do nada, ela apenas se transforma. Aqui, a *energia térmica* (calor da chama) é convertida em *energia cinética* (o movimento de rotação da roda).]
#cartao(frio)[Segunda Lei da Termodinâmica][Esta lei diz que o calor flui naturalmente do corpo mais quente para o mais frio, e que nenhuma máquina térmica consegue transformar 100% do calor recebido em trabalho. Por isso, o motor Stirling só funciona se existir uma *diferença de temperatura* entre os dois lados. Se os dois lados ficarem com a mesma temperatura, o motor deixa de receber energia e para assim que o volante perde o embalo.]

// Rendimento máximo (de Carnot), 1 − Tf/Tq, com as temperaturas em kelvin,
// conforme a temperatura do lado quente, para cinco temperaturas do lado
// frio, do azul (mais frio) ao vermelho.
#let grafico(largura, altura) = {
  let (ml, mr, mt, mb) = (34pt, 112pt, 18pt, 24pt)
  let (xmax, ymax) = (300, 0.6)
  let x(t) = ml + t / xmax * (largura - ml - mr)
  let y(e) = mt + (1 - e / ymax) * (altura - mt - mb)
  let rendimento(tq, tf) = 1 - (tf + 273.15) / (tq + 273.15)
  block(width: largura, height: altura, breakable: false, {
    set text(size: 8pt, fill: apoio)
    set par(justify: false)
    for e in (0, 0.2, 0.4, 0.6) {
      place(line(start: (ml, y(e)), end: (largura - mr, y(e)), stroke: 0.5pt + luma(225)))
      place(dy: y(e) - 3pt, box(width: ml - 6pt, align(right)[#int(calc.round(e * 100)) %]))
    }
    for t in (0, 100, 200, 300) {
      place(dx: x(t) - 20pt, dy: altura - mb + 7pt, box(width: 40pt, align(center)[#t °C]))
    }
    place(line(start: (ml, y(0)), end: (largura - mr, y(0)), stroke: 0.8pt + apoio))
    place(dx: ml - 28pt, dy: 0pt, text(weight: "bold")[rendimento máximo])
    place(dx: largura - mr - 60pt, dy: altura - 7pt, box(width: 60pt + mr, align(right, text(weight: "bold")[lado quente →])))
    let frios = ((0, [0 °C (água com gelo)]), (25, [25 °C (água ambiente)]), (50, [50 °C]), (75, [75 °C]), (100, [100 °C]))
    let cores = (frio, rgb("#5ea3d6"), rgb("#e9a32a"), morno, quente)
    place(dx: x(300) + 8pt, dy: y(rendimento(300, 0)) - 16pt, text(weight: "bold")[lado frio a:])
    for (i, (tf, nome)) in frios.enumerate() {
      let cor = cores.at(i)
      let dy = -3pt
      let pts = range(tf, 301, step: 5).map(t => (x(t), y(rendimento(t, tf))))
      place(curve(stroke: (paint: cor, thickness: 2pt, cap: "round", join: "round"), curve.move(pts.first()), ..pts.slice(1).map(p => curve.line(p))))
      let (lx, ly) = pts.last()
      place(dx: lx - 4pt, dy: ly - 4pt, circle(radius: 4pt, fill: cor, stroke: 1.5pt + white))
      place(dx: lx + 8pt, dy: ly + dy, text(fill: tinta, nome))
    }
  })
}

#block(breakable: false)[
  #align(center, grafico(400pt, 165pt))
  #legenda[Rendimento máximo (de Carnot): cresce com a diferença de temperatura, mas 100%? Nunca.]
]

#secao(morno)[Do Passado ao Presente: Onde esse motor é usado?]

// Linha do tempo, com os rótulos alternando acima e abaixo da linha.
#let linha-do-tempo(largura) = {
  let alto = 50pt
  let meio = alto + 16pt
  let paradas = (
    (0.11, morno, [1816], [Robert Stirling inventa o motor para fugir das caldeiras que explodiam]),
    (0.37, quente, [Século XIX], [Uma bomba numa pedreira e uma fundição]),
    (0.63, apoio, [Século XX], [Gasolina e diesel tomam conta dos transportes]),
    (0.89, campo, [Hoje], [Usinas solares, submarinos, frio extremo e testes para o espaço]),
  )
  block(width: largura, height: 2 * meio, breakable: false, {
    place(line(start: (0pt, meio), end: (largura - 6pt, meio), stroke: 3pt + luma(205)))
    seta((largura - 6pt, meio), 0deg, luma(205))
    for (i, (f, cor, quando, oque)) in paradas.enumerate() {
      let x = f * largura
      place(dx: x - 8pt, dy: meio - 8pt, circle(radius: 8pt, fill: cor, stroke: 2.5pt + white))
      let acima = calc.even(i)
      let rotulo = box(width: 118pt, height: alto, align(center + if acima { bottom } else { top }, {
        set par(leading: 0.55em, justify: false)
        text(weight: "bold", size: 10pt, fill: cor)[#quando]
        linebreak()
        text(size: 8.5pt, oque)
      }))
      place(dx: x - 59pt, dy: if acima { 0pt } else { meio + 16pt }, rotulo)
    }
  })
}

#block(breakable: false)[
  #align(center, linha-do-tempo(440pt))
  #legenda[Dois séculos de motor Stirling, em quatro paradas.]
]

// Retrato de Robert Stirling (autor desconhecido, antes de 1878), em domínio
// público, do Wikimedia Commons (File:Robert_Stirling.jpg).
#let polaroide = rotate(4deg, reflow: true, block(fill: white, stroke: 0.5pt + luma(210), inset: (x: 6pt, top: 6pt, bottom: 8pt), {
  image("figuras/robert-stirling.jpg", width: 104pt)
  v(7pt)
  align(center, text(size: 8pt, weight: "bold")[Robert Stirling \ #text(weight: "regular")[(1790–1878)]])
}))

#grid(
  columns: (1fr, 124pt),
  column-gutter: 16pt,
  align: horizon,
  [Robert Stirling criou esse motor com um objetivo muito claro: evitar os acidentes fatais causados pelas caldeiras das máquinas a vapor da época, que explodiam com frequência por causa da alta pressão. Os primeiros motores dele chegaram a trabalhar de verdade: em 1818, um deles bombeava água numa pedreira, e outro moveu por quase três anos as máquinas de uma fundição na cidade escocesa de Dundee. Mas o motor nunca chegou a ser muito usado: as máquinas a vapor continuaram dominando, e motores Stirling foram fabricados só até a década de 1920.],
  {
    polaroide
    v(4pt)
    align(center, text(size: 6.5pt, fill: apoio)[Retrato: autor desconhecido. \ Domínio público, Wikimedia Commons.])
  },
)

Com o avanço dos motores a combustão interna, o Stirling perdeu espaço nos transportes, mas voltou com força total em áreas que exigem silêncio, durabilidade e fontes alternativas de energia. Nas *usinas solares*, espelhos parabólicos concentram a luz do sol diretamente na parte quente do motor, gerando eletricidade limpa sem precisar de painéis fotovoltaicos. Por ser extremamente silencioso e não precisar de explosões internas, ele também é usado em *submarinos* modernos, que assim não são detectados por sonares, e a NASA o desenvolve para *sondas espaciais*, em que o calor de materiais radioativos geraria energia por décadas sem manutenção. E, quando fazemos o processo inverso — giramos o motor usando eletricidade —, um lado fica extremamente gelado: é a *refrigeração extrema*, usada em laboratórios para liquefazer gases.

#secao(campo)[Por que isso importa para quem vive e trabalha no campo?]

// Do resíduo à água: a cadeia de energia na propriedade.
#let elo(cor, titulo, corpo) = block(width: 100%, height: 74pt, fill: cor.lighten(88%), stroke: 1.5pt + cor, radius: 8pt, inset: 7pt, align(center + horizon, {
  set par(leading: 0.5em, justify: false)
  text(weight: "bold", size: 9.5pt, fill: cor.darken(20%), titulo)
  if corpo != none {
    v(4pt)
    text(size: 7.5pt, fill: apoio, corpo)
  }
}))
#let flecha = align(center + horizon, text(size: 16pt, weight: "bold", fill: luma(170))[→])

#block(breakable: false, grid(
  columns: (1.25fr, 12pt, 1fr, 12pt, 1fr, 12pt, 1fr, 12pt, 1.1fr),
  elo(campo, [Resíduos], [casca de arroz, sabugo, serragem, lenha de poda, biogás]),
  flecha,
  elo(morno, [Calor], [da queima, fora do motor]),
  flecha,
  elo(quente, [Motor Stirling], [o ar de dentro transforma calor em movimento]),
  flecha,
  elo(apoio, [Bomba], [o giro do motor puxa a água do poço ou do açude]),
  flecha,
  elo(frio, [Água], [para a irrigação e os animais]),
) + legenda[Do sabugo de milho ao bebedouro, sem gastar uma gota de diesel.])

Para a realidade rural e agrícola, o motor Stirling traz reflexões muito práticas sobre *autonomia energética* e *sustentabilidade*. Como aceita qualquer fonte externa de calor, ele pode funcionar queimando resíduos da própria propriedade rural — como casca de arroz, sabugo de milho, serragem, lenha de poda ou biogás gerado por dejetos animais — sem depender de combustíveis fósseis caros.

Motores Stirling acoplados a concentradores solares ou a fornalhas de biomassa vêm sendo estudados para gerar eletricidade em vilarejos rurais e, como a bomba da pedreira de 1818, poderiam bombear água de poços e açudes para a irrigação ou para os animais em regiões isoladas, mesmo onde a rede elétrica não chega ou falha com frequência. E, por não ter velas de ignição, carburador, bicos injetores ou explosões internas que sujam o óleo, o desgaste mecânico é muito menor, o que facilita a vida longe dos grandes centros urbanos.

// Fontes do texto, em linguagem simples; as referências completas estão nas
// Referências do roteiro.
#block(above: 22pt, width: 100%, breakable: referencias != none, fill: campo.lighten(92%), stroke: (paint: campo, thickness: 1.2pt, dash: "dashed"), radius: 8pt, inset: (x: 14pt, y: 12pt), {
  set par(justify: false)
  block(below: 9pt, text(weight: "bold", size: 12pt, fill: campo.darken(10%))[Para saber mais])
  let fonte(assunto, quem) = block(below: 6pt)[#text(weight: "bold")[#assunto:] #quem]
  fonte[Quem foi Robert Stirling][Ashworth (2019), no site da Linda Hall Library.]
  fonte[Por que ele inventou o motor][Bromberg (2010), num livro sobre grandes inventores.]
  fonte[A história e os usos do motor][Thombare e Verma (2008), uma revisão sobre o motor Stirling.]
  fonte[Motores Stirling movidos a energia solar][Kongtragool e Wongwises (2003).]
  fonte[Motores Stirling a biomassa no campo][Podesser (1999).]
  fonte[Os submarinos suecos][Saab (2015), fabricante dos motores.]
  fonte[O gerador Stirling da NASA][Dreier (2013), na The Planetary Society.]
  if referencias == none {
    text(size: 8.5pt, fill: apoio)[As referências completas estão nas Referências do roteiro.]
  } else {
    line(length: 100%, stroke: 0.5pt + campo.lighten(40%))
    block(above: 9pt, below: 7pt, text(weight: "bold", size: 9pt, fill: campo.darken(10%))[Referências])
    set text(size: 7.5pt, fill: apoio)
    // Sem marca-texto: o negrito das referências é o destaque da NBR 6023.
    show strong: it => text(weight: "bold", it.body)
    for r in referencias { block(below: 5pt, r) }
  }
})
]

#heading(numbering: none)[Apêndice A – Texto teórico entregue aos estudantes]

#texto-teorico()

#heading(numbering: none)[Apêndice B – Roteiro de investigação entregue aos estudantes]

#[
#set par(first-line-indent: 0pt)
#set enum(numbering: "1.")

#align(center, strong[ROTEIRO DE INVESTIGAÇÃO: O MOTOR STIRLING E O GRADIENTE TÉRMICO])

#v(pitch)
*Grupo:* #campo(1fr) #h(1em) *Data:* #campo(2em)/#campo(2em)/2026

#topico[1 Desafio investigativo]

No campo, o funcionamento de bombas de irrigação, picadores de forragem e geradores depende frequentemente de motores a combustão interna (diesel ou gasolina), que exigem combustíveis caros e derivados de petróleo. O *motor Stirling* é uma máquina térmica de combustão externa capaz de converter calor de fontes variadas (biomassa, energia solar concentrada, calor residual de fogão a lenha) em movimento mecânico, operando a partir da diferença de temperatura entre duas regiões.

Com o protótipo de baixo custo que o grupo vai construir (seção 4), a missão é investigar:

#align(center, strong["O que faz o motor Stirling girar mais rápido ou parar?"])

#topico[2 Protocolo obrigatório de segurança (EM13CNT306)]

#set enum(numbering: "a)")
+ Mantenha materiais inflamáveis (álcool, papel, plásticos soltos) afastados da bancada de teste.
+ Utilize alicate ou pinça metálica para posicionar e retirar a vela acesa dentro da lata-suporte furada.
+ *Não toque diretamente com as mãos* na base metálica aquecida ou na lata de atum após acender a vela; aguarde o resfriamento antes de desmontar qualquer peça.

#topico[3 Materiais disponíveis no kit]

+ Peças para construir o motor: duas latinhas de alumínio, uma lata de atum, Bombril, um canudinho, linha de pesca nº 5 (0,37 mm), clipes grandes, uma garrafinha de água mineral, uma bexiga, elásticos, uma agulha fina, dois CDs ou DVDs, duas arruelas, um conector de chuveiro de 25 A e outro de 30 A, cola branca e cola quente; régua, caneta, lixa, alicate e chave Philips. Ficam com o professor: abridor de lata, estilete, furadeira e brocas.
+ Base: lata de metal, um pouco mais larga que a lata de atum, com furos para passagem de ar da vela (feitos pelo professor).
+ Vela, fósforos ou isqueiro e pinça metálica.
+ Água em temperatura ambiente, água gelada e cubos de gelo.
+ Fita adesiva colorida (para marcar um ponto de referência no CD) e cronômetro.
+ Materiais extras para investigação (palha de aço adicional ou esponja metálica, isolante térmico para envolver a parte superior ou trocar a água).

#topico[4 Construção do motor]

Vocês vão construir o motor em duas partes, seguindo o @quadro-montagem. Na Parte 1, fazem as peças que levam cola branca. A cola demora cerca de dois dias para secar, então guardem essas peças sem mexer nas junções até o encontro seguinte. Na Parte 2, montam as partes que se movem e colocam o motor para funcionar.

// O quadro ocupa mais de uma página; o cabeçalho se repete na seguinte.
#[
#show figure: set block(breakable: true)
#let grupo(corpo) = table.cell(colspan: 3, fill: luma(235), strong(corpo))
#quadro(
  [Construção do motor Stirling, passo a passo],
  [Elaboração própria, com base em Construa... (2016)],
  columns: (auto, 1.6fr, 1fr),
  table.header([Passo], [Como fazer], [Fiquem de olho]),
  grupo[Parte 1 (primeiro encontro): a câmara e o volante, que levam cola branca. Depois, a cola precisa de cerca de dois dias para secar.],
  [*1. Latinha da câmara*],
  [O professor tira a parte de cima de uma latinha de alumínio com o abridor de lata. Com o alicate, dobrem para dentro as rebarbas pontudas que sobram na borda.],
  [A borda cortada é afiada: segurem a latinha pelo fundo e só a passem de mão em mão depois de amassar as rebarbas.],
  [*2. Lata de atum*],
  [O professor risca uma cruz no meio do fundo da lata de atum com o estilete, passando duas vezes na mesma linha. Com o alicate, puxem as pontas da cruz até abrir um buraco do tamanho da latinha.],
  [A lata de atum vai virar o reservatório da água gelada, em volta do alto da câmara.],
  [*3. Câmara*],
  [Encaixem a latinha no buraco da lata de atum, bem justinha, com a borda de cima da lata de atum no começo da curva da latinha. Vedem toda a volta da junção com cola branca.],
  [A cola está seca quando fica transparente, depois de uns dois dias. Qualquer fresta deixa a água vazar.],
  [*4. Volante*],
  [Passem cola branca num CD (ou DVD) e colem outro por cima, com os furos do centro bem alinhados.],
  [Dois CDs pesam mais que um: o volante guarda energia de movimento e ajuda o motor a passar pela etapa em que o ar é comprimido.],
  grupo[Parte 2 (segundo encontro, ao menos dois dias depois): as peças com cola quente, a montagem e a partida.],
  [*5. Eixo do volante*],
  [Com cola quente, colem uma arruela de cada lado do CD, bem no centro. Tirem de dentro do conector de chuveiro de 30 A dois pedacinhos de metal iguais, tirem um parafuso de cada um e colem um pedacinho no centro de cada arruela, com o parafuso que sobrou um pouco para fora.],
  [Guardem o terceiro pedacinho do conector junto com o volante: ele vai na outra ponta do virabrequim.],
  [*6. Deslocador*],
  [Abram o Bombril até ficar bem ralo, cortem uma faixa de 5 cm e enrolem-na num canudinho. Façam uma argolinha na ponta de um clipe grande, marquem 5 cm a partir dela e entortem esse trecho em espiral. Troquem o canudinho por essa espiral e amarrem a linha de pesca na argolinha, deixando sobrar uns 20 cm.],
  [Coloquem o deslocador dentro da câmara com cuidado: ele deve correr livre, mas bem perto da parede da latinha.],
  [*7. Tampa do diafragma*],
  [Cortem o gargalo de uma garrafinha de água mineral e lixem a borda. Na tampa, marquem o centro (uma arruela ajuda) e dois pontinhos vizinhos, um de cada lado. Furem o do meio com uma agulha fina e passem a linha de pesca; os dois de fora, mais largos, são para o clipe.],
  [A linha deve passar justa pelo furo do meio, mas sem atrito: por uma folga ali, escapa o ar que faz o motor girar.],
  [*8. Hastes*],
  [Endireitem um clipe e dobrem-no em "U", de modo que as duas pernas entrem pelos dois furos de fora da tampa. Encaixem as pernas por dentro e vedem tudo com cola quente.],
  [Não tampem o furo do meio com a cola. Cola quente queima: usem-na com o professor por perto.],
  [*9. Diafragma*],
  [Cortem a bexiga um pouco depois do fim do pescoço e façam um corte pequeno, de uns 5 mm, no outro lado. Encaixem-na na rosca do gargalo, passando primeiro o corte maior e depois o menor, prendam com um elástico e fechem a tampa. Passem a linha de pesca de dentro para fora da tampa e encaixem a bexiga em cima da latinha, presa com outro elástico em volta.],
  [A tampa deve ficar bem no centro, e a bexiga, um pouco esticada. O elástico não pode deixar passar ar entre a borracha e o plástico.],
  [*10. Virabrequim*],
  [O professor fura três pedacinhos de metal do conector de 25 A com a broca de 2 mm, a 90° do parafuso. Endireitem um clipe e marquem com a régua 3; 3,5; 4,5; 5; 6,5 e 8 cm, pintando de preto entre 6,5 e 8, e depois 9,5; 10; 11 e 11,5 cm (ou coloquem o clipe sobre o gabarito da @fig-gabarito). Ponham um pedacinho sobre a faixa preta e dobrem o clipe nas marcas, sempre a 90°, colocando os outros dois pedacinhos nas manivelas dos lados.],
  [Os parafusos ficam todos virados para o mesmo lado. No fim, girem a peça: a manivela do meio e as dos lados devem formar um ângulo reto.],
  [*11. Suporte*],
  [O professor tira o topo e o fundo de outra latinha e faz dois furos, um em frente ao outro, a 2 cm do topo, com a broca de 2 mm. Entre os furos, recortem uma janela redonda de 6 cm.],
  [A janela serve para alcançar o virabrequim por dentro na hora da montagem.],
  [*12. Montagem*],
  [Passem as pontas do virabrequim pelos furos do suporte, com os parafusos virados para a janela. Numa ponta, prendam o volante; na outra, o pedacinho que sobrou. Cortem uns 0,5 cm de cada haste do diafragma, encaixem o suporte sobre a lata de atum e prendam as hastes nos pedacinhos das manivelas dos lados, apertando com a chave Philips. Girem o CD até a manivela do meio ficar embaixo, passem a linha de pesca pelo pedacinho dela e apertem.],
  [É a parte mais chata do projeto: tenham paciência. No fim, girem o CD com a mão: ele deve rodar livre, sem travar.],
  [*13. Partida*],
  [Coloquem água gelada na lata de atum, em volta da câmara. Acendam a vela dentro da lata de metal furada (a base), apoiem o motor por cima e esperem a vela esquentar o fundo. Depois, deem um impulso no CD.],
  [Quanto mais gelada a água, melhor. Se o motor girar muito devagar, uma vela mais forte ajuda. Usem a pinça para posicionar a vela acesa.],
) <quadro-montagem>
]

// Gabarito do virabrequim em tamanho real (1 unidade = 1 cm), com as marcas
// do vídeo. Pela sequência de dobras, a manivela do meio (linha do
// deslocador) tem 1,5 cm de altura, entre as marcas 5 e 9,5; as dos lados
// (hastes do diafragma) desviam 0,5 cm do eixo, a 90° da do meio. Em cima, o
// clipe esticado; embaixo, o clipe dobrado, em perspectiva.
#let gabarito = {
  let u = 1cm
  let fio = (paint: black, thickness: 1.2pt, cap: "round", join: "round")
  let conector(x, y, w) = place(dx: x, dy: y - 3pt, rect(width: w, height: 6pt, fill: luma(200), stroke: 0.5pt + luma(90), radius: 1pt))
  // Clipe esticado.
  let marcas = (3, 3.5, 4.5, 5, 6.5, 8, 9.5, 10, 11, 11.5)
  let esticado = box(width: 14.5 * u + 10pt, height: 62pt, {
    let y = 22pt
    place(dx: 0pt, dy: 0pt, text(size: 8pt)[eixo])
    place(dx: 3 * u, dy: 0pt, box(width: 2 * u, align(center, text(size: 8pt)[lado])))
    place(dx: 5 * u, dy: 0pt, box(width: 4.5 * u, align(center, text(size: 8pt)[meio])))
    place(dx: 9.5 * u, dy: 0pt, box(width: 2 * u, align(center, text(size: 8pt)[lado])))
    place(dx: 11.5 * u, dy: 0pt, box(width: 3 * u, align(right, text(size: 8pt)[eixo])))
    place(line(start: (0pt, y), end: (14.5 * u, y), stroke: fio))
    place(dx: 6.5 * u, dy: y - 2.5pt, rect(width: 1.5 * u, height: 5pt, fill: black))
    for (i, m) in marcas.enumerate() {
      let x = m * u
      place(line(start: (x, y - 6pt), end: (x, y + 6pt), stroke: 0.6pt))
      let rotulo = str(m).replace(".", ",")
      place(dx: x - 10pt, dy: y + (if calc.even(i) { 9pt } else { 20pt }), box(width: 20pt, align(center, text(size: 7.5pt, rotulo))))
    }
    place(dx: 14.5 * u + 2pt, dy: y + 9pt, text(size: 7.5pt)[cm])
  })
  // Clipe dobrado: x ao longo do eixo, y para baixo (manivela do meio), z
  // para a frente (manivelas dos lados), desenhado em perspectiva cavaleira.
  let p((x, y, z)) = (x * u + z * u * 0.6, 26pt + y * u - z * u * 0.6)
  let caminho = ((0, 0, 0), (3, 0, 0), (3, 0, 0.5), (4, 0, 0.5), (4, 0, 0), (4, 1.5, 0), (5.5, 1.5, 0), (5.5, 0, 0), (5.5, 0, 0.5), (6.5, 0, 0.5), (6.5, 0, 0), (9.5, 0, 0))
  let dobrado = box(width: 9.5 * u + 150pt, height: 26pt + 1.5 * u + 14pt, {
    // Linha do eixo de rotação, tracejada.
    place(line(start: p((0, 0, 0)), end: p((9.5, 0, 0)), stroke: (paint: luma(150), thickness: 0.5pt, dash: "dashed")))
    place(curve(stroke: fio, curve.move(p(caminho.first())), ..caminho.slice(1).map(q => curve.line(p(q)))))
    for (a, b) in (((3, 0, 0.5), (4, 0, 0.5)), ((5.5, 0, 0.5), (6.5, 0, 0.5)), ((4, 1.5, 0), (5.5, 1.5, 0))) {
      let (x1, y1) = p(a)
      let (x2, _) = p(b)
      conector(x1 + 3pt, y1, x2 - x1 - 6pt)
    }
    set text(size: 7.5pt)
    let (mx, my) = p((5.5, 1.5, 0))
    place(dx: mx + 6pt, dy: my - 4pt, [manivela do meio: linha do deslocador (1,5 cm)])
    let (lx, ly) = p((6.5, 0, 0.5))
    place(dx: lx + 6pt, dy: ly - 9pt, [manivelas dos lados: hastes do diafragma (0,5 cm)])
    let (ex, ey) = p((9.5, 0, 0))
    place(dx: ex + 4pt, dy: ey - 3pt, [eixo])
  })
  set par(justify: false)
  block(below: 4pt, text(size: 9pt, weight: "bold")[Clipe esticado, com as marcas (a faixa preta é a manivela do meio)])
  esticado
  v(10pt)
  block(below: 4pt, text(size: 9pt, weight: "bold")[Clipe dobrado: as manivelas dos lados ficam a 90° da do meio])
  dobrado
  v(6pt)
  text(size: 8.5pt)[Confiram a escala com uma régua antes de dobrar: a impressão pode encolher ou esticar o desenho. Os retângulos cinza são os pedacinhos do conector.]
}

#figura(
  [Gabarito do virabrequim, em tamanho real],
  [Elaboração própria, com base em Construa... (2016)],
  gabarito,
) <fig-gabarito>

#topico[5 Etapas da investigação]

*Etapa A: levantamento de hipóteses.* Discutam em grupo e escrevam o que vocês preveem que acontecerá com a velocidade do motor nas situações abaixo, justificando o porquê:

#set enum(numbering: "1.")
+ _Operar o motor sem água na parte superior (reservatório da lata de atum) versus com água gelada ou gelo:_ #linhas(3)
+ _Manter o motor funcionando por vários minutos seguidos sem trocar a água superior:_ #linhas(3)
// A nota do item 3 não cabe no pé da página em que ele cairia, e o Typst a
// mandaria sozinha para a página seguinte; o item começa nela, com a nota.
#pagebreak(weak: true)
3. _Alterar as características dos materiais (por exemplo, compactação da palha de aço no pistão deslocador ou tensão da bexiga):_#footnote[Para mexer na palha de aço, é preciso abrir a câmara: tirem o elástico e a bexiga, ajustem o deslocador e montem tudo de novo, refazendo os passos 9 e 12 do @quadro-montagem. Peçam ajuda ao professor e só façam isso com o motor frio.] #linhas(3)

#v(pitch)
*Etapa B: planejamento do controle de variáveis.* Para que a comparação seja cientificamente válida, vocês devem alterar *apenas uma variável por vez*. Definam:

#set enum(numbering: "a)")
+ _Quais variáveis o grupo manterá constantes em todos os testes?_ (Por exemplo: tamanho da chama da vela, distância até a base da lata, tempo de aquecimento inicial antes do impulso no CD.) #linhas(3)
+ _Como o grupo medirá a velocidade de rotação?_ (Sugestão: contar quantas voltas a marca de fita no CD completa em 30 segundos, multiplicando por 2 para obter as rotações por minuto, RPM.) #linhas(3)

#v(pitch)
*Etapa C: execução e registro de dados.* Registrem os ensaios no @quadro-registro. As três primeiras condições são sugestões: o grupo pode trocá-las por outras, desde que altere uma variável por vez.

#quadro(
  [Registro dos ensaios],
  [Elaboração própria],
  // As colunas de dados têm a largura do cabeçalho, quebrado em duas linhas;
  // o resto fica com as observações.
  columns: (auto, 100pt, 74pt, 50pt, 68pt, 1fr),
  // Cabeçalho todo centralizado, na horizontal e na vertical; no corpo, os
  // números ao centro e os textos à esquerda, a partir do alto da célula.
  align: (x, y) => if y == 0 { center + horizon } else { (center, left, center, center, center, left).at(x) + top },
  [Ensaio], [Condição testada \ (variável alterada)], [Aquecimento \ prévio (s)], [Voltas \ em 30 s], [RPM \ (voltas × 2)], [Observações sobre \ o funcionamento],
  [1], [Controle (por exemplo, água em temperatura ambiente)], vazio, [], [], [],
  [2], [Resfriamento intenso (água gelada + gelo)], vazio, [], [], [],
  [3], [Sem água no reservatório superior], vazio, [], [], [],
  [4], [Teste de material ou condição escolhida pelo grupo: #linhas(1)], vazio, [], [], [],
) <quadro-registro>

*Etapa D: análise e conclusões do grupo.*

#set enum(numbering: "1.")
+ O que acontece com o ar dentro da lata quando a vela aquece a base e quando o pistão de palha de aço sobe até a região da água gelada? #linhas(3)
+ Por que o alumínio é usado no corpo da câmara e qual é a função física da palha de aço dentro dela? #linhas(3)
+ Com base nos dados da tabela, o que confirma ou refuta as hipóteses iniciais do grupo sobre o motivo de o motor acelerar ou parar? #linhas(3)
]
