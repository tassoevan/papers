// Apresentação da atividade prática investigativa sobre o motor Stirling.
// O conteúdo vem do roteiro (roteiro.typ), que é a fonte: os autores, o título
// e o diagrama do ciclo são importados dele, e o texto dos slides resume o
// dele. Ao mudar o roteiro, conferir os slides correspondentes.
//
// O visual segue o dos slides da disciplina Educação em
// Ciências da Natureza 7 – Energia e Ambientes: formato 16:9 do Google Slides
// (10 × 5,625 polegadas), capa em Inter, como a da professora, e demais slides
// em Arial, aqui por meio da Liberation Sans, que tem as mesmas métricas.
// Posições, tamanhos e cores foram medidos nos PDFs dos slides das aulas.
//
// Cada slide é uma página criada por uma das funções abaixo: `capa`, `slide`
// (título e conteúdo), `secao` (fundo azul-marinho, para atividades e trocas
// de assunto) e `pergunta` (texto grande, sozinho no slide). No conteúdo,
// `cartoes` e `cartao` montam os quadros com faixa colorida no alto, e
// `destaque` fecha o slide com uma frase em negrito.

// `selo` é a marca numerada das etapas do ciclo, usada também no diagrama.
#import "roteiro.typ": autores, titulo, selo, diagrama-pv, configuracoes

#set document(title: titulo, author: autores)

// Cores dos slides.
#let cor-titulo = rgb("#111827")
#let cor-texto = rgb("#223039")
#let cor-apoio = rgb("#59636e") // subtítulos e texto dos cartões
#let cor-apoio-capa = rgb("#4b5563") // subtítulo da capa
#let cor-rotulo = rgb("#667085") // rótulo em maiúsculas acima do título
#let cor-nota = rgb("#91989f") // número do slide e fonte
#let cor-fio = rgb("#b8bcc4") // fio abaixo do título
#let cor-borda = rgb("#e5e8eb") // contorno dos cartões
#let fundo-capa = rgb("#f9fafc")
#let esmeralda = rgb("#059669") // curso e autoria, na capa
#let marinho = rgb("#17324d") // fundo dos slides de seção
#let amarelo = rgb("#f2b705") // rótulo dos slides de seção
#let gelo = rgb("#e8eef2") // texto dos slides de seção
// Cores de destaque dos cartões.
#let azul = rgb("#1266a0")
#let laranja = rgb("#d18b22")
#let verde = rgb("#2f7d50")
#let vermelho = rgb("#a33b3b")

// Margem lateral, a mesma na capa e nos demais slides.
#let margem = 37.5pt

#set page(width: 10in, height: 5.625in, margin: 0pt)
#set text(lang: "pt", region: "br", font: "Liberation Sans", size: 14pt, fill: cor-texto, hyphenate: false)
// Linhas a 1,2 vez o tamanho da fonte, como nos slides.
#set par(leading: 0.5em, spacing: 0.9em)
#set list(marker: text(fill: cor-apoio)[•], body-indent: 8pt, spacing: 0.6em)
// Com `lang: "pt"`, o Typst repetiria o hífen no início da linha seguinte.
#show link: set text(lang: "en")

// Número do slide, com dois dígitos, no canto inferior direito. Os passos de
// um mesmo slide (`passo: true`, marcados com <passo>) repetem o número dele:
// cada passo anterior a esta página desconta uma.
#let numero(cor) = context {
  let p = here().page()
  let n = p - query(<passo>).filter(m => m.location().page() <= p).len()
  place(bottom + right, dx: -margem, dy: -22.5pt, text(size: 6pt, fill: cor, if n < 10 [0#n] else [#n]))
}

// Espaço reservado para uma imagem, enquanto ela não é escolhida.
#let espaco-imagem(..args) = block(
  fill: rgb("#e5e7eb"),
  ..args,
  align(center + horizon, text(size: 10pt, fill: cor-nota)[Imagem]),
)

// Capa: logotipos do curso e da UFRGS no alto e, abaixo, o texto à esquerda e
// uma imagem quadrada de cantos arredondados à direita, com os centros na
// mesma altura. `imagem` recebe, por exemplo, `image("figuras/capa.jpg")`, que
// é recortada para preencher o quadrado; `credito`, em letra pequena, vai logo
// abaixo dela.
#let capa(curso: none, titulo: none, subtitulo: none, detalhe: none, autoria: none, imagem: none, credito: none) = page(
  fill: fundo-capa,
  {
    set text(font: "Inter")
    set par(leading: 0.473em)
    place(top + left, dx: margem, dy: 30pt, image("figuras/logo-educampo.png", height: 75pt))
    place(top + right, dx: -35.3pt, dy: 28.8pt, image("figuras/logo-ufrgs.png", height: 70pt))
    place(top + left, dx: 472pt, dy: 124.75pt, box(width: 215pt, height: 215pt, radius: 15pt, clip: true, {
      if imagem == none {
        espaco-imagem(width: 100%, height: 100%)
      } else {
        set image(width: 100%, height: 100%, fit: "cover")
        imagem
      }
    }))
    if credito != none {
      place(top + left, dx: 472pt, dy: 124.75pt + 215pt + 6pt, box(width: 215pt, align(right, text(size: 6pt, fill: cor-nota, credito))))
    }
    // O bloco de texto se centra na altura do centro da imagem (232,25pt). As
    // distâncias entre as linhas vão da linha de base de uma ao alto das
    // maiúsculas da seguinte. Com 380pt de largura, o título cabe
    // em duas linhas e não sobe até os logotipos.
    place(top + left, dx: margem, dy: 232.25pt - 150pt, block(width: 380pt, height: 300pt, align(horizon, {
      set block(spacing: 0pt)
      if curso != none {
        block(below: 18pt, text(size: 11pt, weight: "bold", fill: esmeralda, curso))
      }
      block(below: 18pt, text(size: 28pt, weight: "bold", fill: cor-titulo, titulo))
      set text(size: 22pt, fill: cor-apoio-capa)
      if subtitulo != none { block(below: 34pt, subtitulo) }
      if detalhe != none { block(below: 32pt, detalhe) }
      if autoria != none { block(text(size: 14pt, weight: "bold", fill: esmeralda, autoria)) }
    })))
  },
)

// Slide de conteúdo: rótulo opcional em maiúsculas, título, subtítulo opcional
// e um fio cinza que o separa do conteúdo. `fonte` vai no rodapé, à esquerda,
// em letra pequena. Com `passo: true`, o slide continua o anterior, como um
// passo de animação, e repete o número dele.
#let slide(titulo: none, rotulo: none, subtitulo: none, fonte: none, fio: true, passo: false, conteudo) = page(
  fill: white,
  margin: (x: margem, top: 21pt, bottom: 45pt),
  foreground: {
    numero(cor-nota)
    if fonte != none {
      place(bottom + left, dx: margem, dy: -32.5pt, text(size: 6pt, fill: cor-nota, fonte))
    }
  },
  {
    if passo [#metadata(none) <passo>]
    // Cabeçalho. As distâncias vão da linha de base de uma linha ao alto das
    // maiúsculas da seguinte; sem rótulo, o título começa a 31pt da borda.
    {
      set block(spacing: 0pt)
      if rotulo != none {
        block(text(size: 7pt, weight: "bold", fill: cor-rotulo, upper(rotulo)))
        v(17pt)
      } else {
        v(10pt)
      }
      if titulo != none {
        block(text(size: 23pt, weight: "bold", fill: cor-titulo, titulo))
      }
      if subtitulo != none {
        v(15pt)
        block(text(size: 11pt, fill: cor-apoio, subtitulo))
      }
      if fio {
        v(7pt)
        block(line(length: 100%, stroke: 1.25pt + cor-fio))
      }
    }
    // Espaço fraco, para não se somar ao espaço antes do primeiro parágrafo.
    v(if fio { 27pt } else { 24pt }, weak: true)
    conteudo
  },
)

// Slide de seção, em azul-marinho: rótulo amarelo (como "Atividade"), título
// em branco e uma descrição opcional, que começa na mesma altura enquanto o
// título couber em duas linhas.
#let secao(rotulo: none, descricao: none, titulo) = page(
  fill: marinho,
  margin: (x: margem, top: 66.25pt, bottom: 45pt),
  foreground: numero(rgb("#5a6971")),
  {
    set block(spacing: 0pt)
    let cabecalho = {
      if rotulo != none {
        block(text(size: 14pt, weight: "bold", fill: amarelo, upper(rotulo)))
        v(35pt)
      }
      block(text(size: 32pt, weight: "bold", fill: white, titulo))
    }
    cabecalho
    if descricao != none {
      context {
        let altura = measure(cabecalho, width: page.width - 2 * margem).height
        v(calc.max(218.5pt - 66.25pt - altura, 36pt))
      }
      block(width: 75%, text(size: 16pt, fill: gelo, descricao))
    }
  },
)

// Slide com uma pergunta ou frase em letra grande, centrada na altura.
#let pergunta(conteudo) = page(
  fill: white,
  margin: (x: margem, y: 45pt),
  foreground: numero(cor-nota),
  align(horizon, text(size: 24pt, fill: cor-titulo, par(justify: true, conteudo))),
)

// Cartão com faixa colorida no alto, título na mesma cor e texto em cinza;
// o negrito sai em preto.
#let cartao(cor: azul, titulo, conteudo) = block(
  width: 100%,
  fill: white,
  stroke: (top: 4pt + cor, rest: 0.75pt + cor-borda),
  radius: 4pt,
  inset: (x: 12pt, top: 14pt, bottom: 14pt),
  {
    // `cartoes` iguala as alturas com `set block(height: …)`, que não deve
    // valer para o que está dentro do cartão.
    set block(height: auto)
    block(below: 10pt, text(size: 14pt, weight: "bold", fill: cor, titulo))
    set text(size: 11pt, fill: cor-apoio)
    show strong: set text(fill: cor-titulo)
    conteudo
  },
)

// Cartões lado a lado, em `colunas` colunas (todos numa linha, por padrão),
// com a mesma altura em cada linha.
#let cartoes(colunas: auto, espaco: 14pt, ..itens) = layout(regiao => {
  let itens = itens.pos()
  let n = if colunas == auto { itens.len() } else { colunas }
  let largura = (regiao.width - (n - 1) * espaco) / n
  let celulas = ()
  for fileira in itens.chunks(n) {
    let altura = calc.max(..fileira.map(c => measure(c, width: largura).height))
    celulas += fileira.map(c => {
      set block(height: altura)
      c
    })
  }
  grid(columns: (1fr,) * n, gutter: espaco, ..celulas)
})

// Frase de fechamento, centrada e em negrito.
#let destaque(cor: marinho, conteudo) = block(
  width: 100%,
  above: 24pt,
  align(center, text(size: 16pt, weight: "bold", fill: cor, conteudo)),
)

// Um estado do ciclo ideal, redesenhado da animação de Gonfer (2010) com
// temperaturas próximas às do protótipo, em vez das da animação (300 K e
// 2000 K): 0 °C na água com gelo e cerca de 200 °C, uma estimativa para o
// fundo da latinha, bem abaixo da chama da vela. Fonte fria
// à esquerda, quente à direita e o cilindro entre elas. A parede fina é a que
// está em contato com uma das fontes; a cor do gás acompanha a temperatura.
// `volume` vai de 0 (mínimo) a 1 (máximo). As medidas, em unidades da
// animação (360 × 256), são escalonadas para a largura disponível.
#let estado(temperatura, volume, contato) = layout(espaco => {
  let s = espaco.width / 360
  let ret(x, y, w, h, cor) = place(top + left, dx: x * s, dy: y * s, rect(width: w * s, height: h * s, fill: cor, stroke: none))
  let fria = rgb("#8080ff")
  let quente = rgb("#ff8080")
  let f = calc.clamp(temperatura / 200, 0, 1)
  let gas = color.mix((fria, (1 - f) * 100% + 0.1%), (quente, f * 100% + 0.1%))
  let rotulo(x, y, largura, corpo) = place(top + left, dx: x * s, dy: y * s, box(
    width: largura * s,
    align(center, text(size: 17 * s, fill: black, corpo)),
  ))
  let altura-gas = 50 + volume * 125
  block(width: espaco.width, height: 256 * s, {
    ret(0, 60, 105, 190, fria)
    ret(255, 60, 105, 190, quente)
    rotulo(0, 118, 105, [0 °C])
    rotulo(255, 118, 105, [≈ 200 °C])
    // Paredes: a fina encosta na fonte com que o gás troca calor.
    let (esquerda, direita) = if contato == "quente" { (10, 2) } else { (2, 10) }
    ret(115 - esquerda, 0, esquerda, 250, black)
    ret(245, 0, direita, 250, black)
    ret(105, 240, 150, 10, black)
    ret(105, 0, 150, 8, black)
    // Gás, pistão e haste.
    ret(115, 240 - altura-gas, 130, altura-gas, gas)
    ret(115, 230 - altura-gas, 130, 10, black)
    ret(172, 8, 16, 222 - altura-gas, rgb("#b4b4b4"))
    rotulo(115, 216, 130, [#if temperatura == 200 [≈ ]#temperatura °C])
  })
})

// Slides.

#capa(
  curso: [Licenciatura em Educação do Campo],
  titulo: titulo,
  subtitulo: [Atividade prática investigativa],
  // Um nome por linha.
  autoria: autores.join(linebreak()),
  // Foto do protótipo do grupo, sobre a base, de Alexandre da Cruz.
  imagem: image("figuras/capa-motor-na-base.jpg"),
  credito: [Foto do protótipo do grupo: Alexandre da Cruz.],
)

#pergunta["O que faz o motor Stirling girar mais rápido ou parar?"]

#slide(
  rotulo: [Tema e alinhamento pedagógico],
  titulo: [Tema e recorte investigativo],
  subtitulo: [Ensino Médio, 2º ano: termodinâmica e máquinas térmicas.],
)[
  #cartoes(
    cartao(cor: azul)[Conceitos de energia][Transformações de energia química e térmica em energia mecânica, trocas de calor entre fontes térmicas, papel do gradiente de temperatura e eficiência energética.],
    cartao(cor: laranja)[Recorte investigativo][O papel do gradiente térmico e das propriedades dos materiais no rendimento de máquinas térmicas.],
    cartao(cor: verde)[Realidade do campo][Protótipos de baixo custo: o motor Stirling converte em movimento o calor de fontes variadas, como biomassa, sol e fogão a lenha.],
  )
]

#slide(
  rotulo: [Tema e alinhamento pedagógico],
  titulo: [Alinhamento com a BNCC],
  subtitulo: [Competências específicas 1 e 3 de Ciências da Natureza e suas Tecnologias.],
  fonte: [Fonte: Brasil (2018).],
)[
  #cartoes(
    colunas: 2,
    cartao(cor: azul)[EM13CNT102][Prever e testar, no protótipo, como a diferença de temperatura entre as fontes quente e fria governa o trabalho mecânico.],
    cartao(cor: laranja)[EM13CNT307][Analisar a função de cada material: a condutividade do alumínio, a estrutura porosa da palha de aço e a elasticidade da bexiga.],
    cartao(cor: verde)[EM13CNT301][Formular hipóteses, controlar variáveis nos ensaios e medir a rotação e o tempo de operação do volante.],
    cartao(cor: vermelho)[EM13CNT306][Cuidados com chama aberta, superfícies metálicas aquecidas e ferramentas de corte e perfuração.],
  )
]

#slide(
  rotulo: [Tema e alinhamento pedagógico],
  titulo: [Objetivos de aprendizagem],
  subtitulo: [Progressão da Taxonomia de Bloom revisada: condição + verbo + objeto da ação + critério.],
  fonte: [Fonte: Anderson e Krathwohl (2001).],
)[
  #cartoes(
    colunas: 3,
    espaco: 10pt,
    cartao(cor: verde)[Lembrar][_Identificar_ as partes do motor e quais ficam em contato com a vela e com a água gelada.],
    cartao(cor: azul)[Compreender][_Explicar_ a expansão e a contração do ar confinado, relacionando-as às trocas de calor entre a vela e a água gelada.],
    cartao(cor: laranja)[Aplicar][_Experimentar_ alterações controladas na diferença de temperatura, registrando os efeitos sobre a rotação.],
    cartao(cor: vermelho)[Analisar][_Investigar_ como as propriedades dos materiais interferem no ciclo termodinâmico do motor.],
    cartao(cor: marinho)[Avaliar][_Justificar_ por que nenhuma máquina térmica converte integralmente o calor em trabalho.],
    cartao(cor: verde)[Criar][_Propor_ melhorias ou substituições de materiais para ampliar a diferença térmica.],
  )
]

#secao(
  rotulo: [Estruturação],
  descricao: [Ensino por investigação articulado à aprendizagem baseada em problemas, com um protótipo de baixo custo.],
)[A atividade prática]

// As três configurações do motor, com o esquema do roteiro (seção 2.2).
#slide(
  rotulo: [Modelo físico],
  titulo: [O motor Stirling e suas configurações],
  subtitulo: [Combustão externa e ciclo fechado: deslocador, pistão de potência (ou diafragma), volante e regenerador.],
  fonte: [Fonte: Kongtragool e Wongwises (2003); Thombare e Verma (2008). Esquemas fora de escala.],
)[
  #align(center, scale(78%, reflow: true, configuracoes))
  #destaque[O protótipo é do tipo beta: deslocador e diafragma alinhados na mesma latinha.]
]

#slide(
  rotulo: [Modelo físico],
  titulo: [Como funciona o motor Stirling],
  subtitulo: [Máquina térmica de combustão externa, tipo beta, feita com latas, palha de aço, bexiga e CDs.],
  fonte: [Foto do protótipo do grupo: Alexandre da Cruz.],
)[
  #grid(
    columns: (180pt, 1fr),
    column-gutter: 28pt,
    align: horizon,
    // Foto do motor fora da base: a câmara azul dentro da lata de atum, a
    // janela do suporte com o virabrequim, as hastes e o diafragma, e o volante.
    block(width: 100%, height: 230pt, radius: 4pt, clip: true, image("figuras/motor-montado.jpg", width: 100%, height: 100%, fit: "cover")),
    {
      set enum(numbering: n => text(fill: azul, weight: "bold")[#n], spacing: 1.2em)
      [
        + O calor da vela expande o ar confinado, que empurra a bexiga para cima e aciona o virabrequim.
        + O pistão de palha de aço desloca o ar para a região superior, resfriada pela água gelada.
        + O ar esfria e se contrai; com o embalo do volante, a bexiga volta para baixo, reiniciando o ciclo.
      ]
    },
  )
]

// O ciclo ideal, em quatro passos de animação: cada um acrescenta uma etapa,
// com um estado redesenhado da animação Ideal-stirling-cycle.gif (Gonfer,
// 2010, CC BY-SA 2.5), já que o PDF não reproduz GIFs; o rodapé leva à
// animação completa. Cada fase traz a temperatura do gás (°C), o volume
// (0 a 1) e a fonte com que ele troca calor.
#let fases = (
  (vermelho, [Aquecimento], [A volume constante, o gás é aquecido de 0 °C a cerca de 200 °C.], (100, 0, "quente")),
  (vermelho, [Expansão], [A cerca de 200 °C, o gás recebe calor, se expande e empurra o pistão: realiza trabalho.], (200, 0.5, "quente")),
  (azul, [Resfriamento], [A volume constante, o gás é resfriado de cerca de 200 °C a 0 °C.], (100, 1, "fria")),
  (azul, [Compressão], [A 0 °C, o pistão comprime o gás, que cede calor à fonte fria.], (0, 0.5, "fria")),
)
#for k in range(1, fases.len() + 1) {
  slide(
    rotulo: [Modelo físico],
    titulo: [O ciclo Stirling ideal],
    subtitulo: [Entre a água com gelo (0 °C) e o fundo da lata (cerca de 200 °C), o gás percorre quatro etapas.],
    fonte: [Fonte: elaboração própria, adaptada da animação #link("https://commons.wikimedia.org/wiki/File:Ideal-stirling-cycle.gif")[Ideal-stirling-cycle.gif], de Gonfer (2010), licença #link("https://creativecommons.org/licenses/by-sa/2.5/deed.pt-br")[CC BY-SA 2.5]. Os 200 °C são uma estimativa: a chama da vela passa de 1000 °C, mas o fundo da lata fica bem mais frio.],
    passo: k > 1,
  )[
    #grid(
      columns: (1fr,) * fases.len(),
      column-gutter: 12pt,
      ..fases.enumerate().map(((i, (cor, nome, texto, (temperatura, volume, contato)))) => if i < k {
        estado(temperatura, volume, contato)
        block(above: 8pt, below: 6pt, text(size: 12pt, weight: "bold")[#selo(i + 1, cor, raio: 6pt) #nome])
        text(size: 11pt, fill: cor-apoio, texto)
      }),
    )
    #if k == fases.len() {
      destaque[A expansão quente rende mais trabalho do que a compressão fria consome: quanto maior a diferença de temperatura, maior o trabalho por ciclo.]
    }
  ]
}

#slide(
  rotulo: [Modelo físico],
  titulo: [O ciclo Stirling no diagrama p–V],
  subtitulo: [Duas isotérmicas, a cerca de 200 °C e a 0 °C, ligadas por duas transformações a volume constante.],
  fonte: [Fonte: elaboração própria. Diagrama fora de escala; 200 °C é uma estimativa para o fundo da lata.],
)[
  #grid(
    columns: (300pt, 1fr),
    column-gutter: 20pt,
    diagrama-pv(300pt, 228pt, quente: [≈ 200 °C], fria: [0 °C], tamanho: 10pt),
    {
      set text(size: 11.5pt)
      let etapa(n, cor, nome, texto) = grid(
        columns: (auto, 1fr),
        column-gutter: 8pt,
        selo(n, cor),
        [*#nome.* #text(fill: cor-apoio, texto)],
      )
      stack(
        spacing: 11pt,
        etapa(1, vermelho, [Aquecimento], [A volume constante, o gás recebe calor; temperatura e pressão sobem.]),
        etapa(2, vermelho, [Expansão], [A cerca de 200 °C, o gás recebe calor e se expande, empurrando o pistão: realiza trabalho.]),
        etapa(3, azul, [Resfriamento], [A volume constante, o gás cede calor; temperatura e pressão caem.]),
        etapa(4, azul, [Compressão], [A 0 °C, o pistão comprime o gás, que cede calor à fonte fria.]),
        block(above: 4pt, text(fill: cor-titulo, weight: "bold")[A área amarela (_W_) é o trabalho líquido de cada volta: cresce com a diferença de temperatura.]),
        text(size: 10.5pt, fill: cor-apoio)[Limite: rendimento de Carnot, _η_ = 1 − _T_#sub[f]/_T_#sub[q] (em kelvin).],
      )
    },
  )
]

#slide(
  rotulo: [Estruturação],
  titulo: [Fundamentação didático-metodológica],
  fonte: [Vídeo: Construa... (2016). Proposta semelhante: Schulz ([2010]).],
)[
  #cartoes(
    cartao(cor: azul)[Metodologia][Ensino por investigação e aprendizagem baseada em problemas (ABP): a situação-problema antecede a formalização conceitual.],
    cartao(cor: verde)[Estratégias][Experimentação investigativa e modelo físico, em pequenos grupos, com socialização coletiva dos resultados.],
    cartao(cor: laranja)[Recursos e materiais][Vídeo tutorial do Manual do Mundo e insumos de baixo custo; texto teórico, roteiro investigativo e ficha de registro, elaborados pelos docentes.],
  )

  #destaque[A cola branca leva cerca de dois dias para secar: os grupos colam as peças num primeiro encontro e, no segundo, fazem a montagem final, as hipóteses e os ensaios.]
]

#slide(
  rotulo: [Estruturação],
  titulo: [Papéis na abordagem de investigação],
  fonte: [Fonte: Oliveira (2010).],
)[
  #cartoes(
    cartao(cor: azul)[Professor][Apresenta o problema disparador, garante a segurança, circula entre os grupos com questões mediadoras, sem antecipar respostas, e conduz a sistematização final, com o texto teórico, entregue depois dos ensaios.],
    cartao(cor: verde)[Estudantes][Constroem o protótipo, levantam hipóteses, planejam ensaios controlando uma variável por vez, realizam os testes, registram dados e defendem suas conclusões.],
    cartao(cor: laranja)[Roteiro][Semiestruturado: aberto quanto às hipóteses, ao desenho dos testes e à análise; traz as normas de segurança, a tabela de dados, condições de teste sugeridas e, à parte, o passo a passo da construção.],
  )

  #destaque(cor: azul)["Por que o motor perde velocidade se a água superior esquentar?"]
]

#slide(
  rotulo: [Estruturação],
  titulo: [Categoria V: quem realiza cada etapa],
  subtitulo: [O professor (P) propõe o problema; as demais etapas ficam com os alunos (A).],
  fonte: [Fonte: Pella (1961 _apud_ De Jong, 1998).],
)[
  #let etapa(cor, quem, nome) = cartao(cor: cor, text(size: 24pt, quem), nome)
  #cartoes(
    espaco: 10pt,
    etapa(laranja, [P], [Levantar um problema]),
    etapa(azul, [A], [Formular hipóteses]),
    etapa(azul, [A], [Planejar um experimento]),
    etapa(azul, [A], [Realizar um experimento]),
    etapa(azul, [A], [Registrar dados/observações]),
    etapa(azul, [A], [Tirar conclusões]),
  )

  #destaque[Os alunos formulam, planejam, realizam, registram e concluem.]
]

// A construção do protótipo do grupo, em três fotos de Alexandre da Cruz.
#slide(
  rotulo: [Material didático],
  titulo: [A construção, em fotos],
  subtitulo: [O protótipo do grupo, montado com o passo a passo do roteiro.],
  fonte: [Fotos: Alexandre da Cruz.],
)[
  #let foto(arquivo, legenda) = {
    block(width: 100%, height: 200pt, radius: 4pt, clip: true, image(arquivo, width: 100%, height: 100%, fit: "cover"))
    block(above: 8pt, align(center, text(size: 11pt, fill: cor-apoio, legenda)))
  }
  #grid(
    columns: (1fr,) * 3,
    column-gutter: 14pt,
    foto("figuras/construcao-materiais.jpg")[Materiais e ferramentas],
    foto("figuras/construcao-camara.jpg")[Câmara, diafragma e hastes],
    foto("figuras/construcao-motor-pronto.jpg")[O motor pronto, com a vela acesa],
  )
]

#slide(
  rotulo: [Material didático],
  titulo: [Roteiro de investigação dos estudantes],
  subtitulo: [Desafio: descobrir o que faz o motor girar mais rápido ou parar.],
)[
  #cartao(cor: marinho)[Antes da investigação: a construção][Os grupos montam o motor em dois encontros, com um passo a passo e um gabarito do virabrequim: no primeiro, as peças coladas; no segundo, dois dias depois, a montagem final e a partida.]
  #v(10pt)
  #cartoes(
    espaco: 10pt,
    cartao(cor: azul)[A. Hipóteses][Prever o efeito da água gelada, do aquecimento da água superior e de mudanças nos materiais.],
    cartao(cor: verde)[B. Variáveis][Alterar apenas uma variável por vez e definir como medir a rotação.],
    cartao(cor: laranja)[C. Registro][Ensaios de controle, com água gelada e gelo, sem água e com uma condição escolhida pelo grupo.],
    cartao(cor: vermelho)[D. Conclusões][Explicar o ciclo e o papel dos materiais, confirmando ou refutando as hipóteses; depois, ler o texto teórico.],
  )

  #destaque[Rotação: voltas da marca de fita no CD em 30 s, multiplicadas por 2 (RPM).]
]

#slide(
  rotulo: [Material didático],
  titulo: [Protocolo de segurança],
  subtitulo: [Cuidados com chama aberta e superfícies aquecidas (EM13CNT306).],
)[
  - Materiais inflamáveis (álcool, papel, plásticos soltos) afastados da bancada de teste.
  - Alicate ou pinça metálica para posicionar e retirar a vela acesa.
  - Não tocar na base metálica aquecida nem na lata de atum; aguardar o resfriamento antes de desmontar qualquer peça.
]

#secao(
  rotulo: [Avaliação],
  descricao: [Cinco questões fechadas, contextualizadas na realidade do campo, com gabarito comentado.],
)[Instrumento de avaliação]

#slide(
  rotulo: [Avaliação],
  titulo: [Cinco questões contextualizadas],
  subtitulo: [Cada uma traz a justificativa da alternativa correta e a análise dos distratores.],
)[
  #cartoes(
    espaco: 10pt,
    cartao(cor: azul)[Questão 1][Fogão a lenha: por que o motor para quando a água fria esquenta?],
    cartao(cor: verde)[Questão 2][Oficina em uma Escola Família Agrícola: o ciclo do ar e das peças móveis.],
    cartao(cor: laranja)[Questão 3][Alumínio, palha de aço e látex: propriedade e função de cada material.],
    cartao(cor: vermelho)[Questão 4][Biomassa e diesel: por que só parte do calor vira movimento.],
    cartao(cor: marinho)[Questão 5][Três ensaios: controle de variáveis e leitura de dados.],
  )
]

#slide(
  rotulo: [Avaliação],
  titulo: [Exemplo: questão 5],
  subtitulo: [Mesmo protótipo, mesma vela, 45 s de pré-aquecimento e mesmo impulso inicial.],
)[
  #{
    set text(size: 12pt)
    show table.cell.where(y: 0): strong
    table(
      columns: (auto, 1fr, auto, auto, auto),
      align: (center, left, center, center, center),
      stroke: (_, y) => (top: if y <= 1 { 0.75pt + cor-fio }, bottom: 0.75pt + cor-fio),
      inset: (x: 8pt, y: 7pt),
      [Ensaio], [Zona fria], [Água], [Rotação], [Operação],
      [I], [Sem água (apenas ar ambiente)], [—], [42 RPM], [3,5 min],
      [II], [Água de poço em temperatura ambiente], [24 °C], [78 RPM], [9,0 min],
      [III], [Água resfriada com cubos de gelo], [3 °C], [126 RPM], [16,5 min],
    )
  }

  #destaque[Alternativa B: com gelo, a zona fria retira mais calor, o Δ#emph[T] aumenta e o motor gira mais rápido e por mais tempo.]
]

// Encerramento: a resposta à pergunta do início, com o volante do protótipo,
// que leva o logotipo do curso.
#slide(titulo: [Obrigado!], fio: false, fonte: [Foto: Alexandre da Cruz.])[
  #grid(
    columns: (200pt, 1fr),
    column-gutter: 32pt,
    align: horizon,
    block(width: 200pt, height: 200pt, radius: 100pt, clip: true, image("figuras/volante-logotipo.jpg", width: 100%, height: 100%, fit: "cover")),
    {
      text(size: 14pt, fill: cor-apoio)["O que faz o motor Stirling girar mais rápido ou parar?"]
      v(12pt)
      text(size: 20pt, weight: "bold", fill: cor-titulo)[A diferença de temperatura entre o lado quente e o frio, e o papel de cada material nessa troca de calor.]
      v(18pt)
      text(size: 16pt, fill: azul, weight: "bold")[Perguntas?]
    },
  )
]

#slide(titulo: [Referências])[
  // Conforme a ABNT (NBR 6023), alinhadas à esquerda, em espaçamento simples
  // e separadas por uma linha em branco.
  #set text(size: 10pt)
  #set par(spacing: 1.7em)

  ANDERSON, Lorin W.; KRATHWOHL, David R. (ed.). *A taxonomy for learning, teaching, and assessing*: a revision of Bloom's taxonomy of educational objectives. New York: Longman, 2001.

  BRASIL. Ministério da Educação. *Base Nacional Comum Curricular*. Brasília: MEC, 2018.

  CONSTRUA um motor movido a vela (motor Stirling). [_S. l._: _s. n._], 2016. 1 vídeo (15 min). Publicado pelo canal Manual do Mundo.

  DE JONG, Onno. Los experimentos que plantean problemas en las aulas de química: dilemas y soluciones. *Enseñanza de las Ciencias*, Barcelona, v. 16, n. 2, p. 305-314, 1998.

  GONFER. *Model of an ideal Stirling cycle*. 2010. 1 animação (GIF). Wikimedia Commons. Licença CC BY-SA 2.5.

  KONGTRAGOOL, Bancha; WONGWISES, Somchai. A review of solar-powered Stirling engines and low temperature differential Stirling engines. *Renewable and Sustainable Energy Reviews*, v. 7, n. 2, p. 131-154, 2003.

  OLIVEIRA, Jane Raquel Silva de. Contribuições e abordagens das atividades experimentais no ensino de ciências: reunindo elementos para a prática docente. *Acta Scientiae*, Canoas, v. 12, n. 1, p. 139-153, jan./jun. 2010.

  SCHULZ, Daniel. *Roteiro experimental*: projeto motor Stirling. Canoas: Colégio Espírito Santo, [2010].

  THOMBARE, D. G.; VERMA, S. K. Technological development in the Stirling cycle engines. *Renewable and Sustainable Energy Reviews*, v. 12, n. 1, p. 1-38, 2008.
]
