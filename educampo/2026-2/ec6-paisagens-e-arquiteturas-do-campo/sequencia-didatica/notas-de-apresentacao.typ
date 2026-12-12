// Notas para quem apresenta: a parte, o tempo previsto e uma sugestão de
// fala para cada slide da apresentação (apresentacao.typ). Os títulos dos
// slides vêm de `slides` em _comum.typ; ao mudar os slides, conferir as notas.
//
// A apresentação é para o professor e os colegas da disciplina, em 20
// minutos, divididos entre os três autores. As falas vêm em três partes, sem
// nome de quem fala: o grupo decide quem fica com cada uma. Parte 1: proposta,
// território, BNCC e momentos; Parte 2: Encontros 1 a 3 e os textos; Parte 3:
// Encontro 4, avaliação e fechamento. Os tempos somam 18 min, com 2 min de
// folga para as trocas e as perguntas. As falas só usam o que está no caderno.

#import "_comum.typ": titulo, autores, slides

#set document(title: [Notas de apresentação: #titulo], author: autores)
#set page(paper: "a4", margin: (x: 22mm, y: 20mm), numbering: "1")
#set text(lang: "pt", region: "br", font: "Carlito", size: 11.5pt, hyphenate: false)
#set par(justify: true, leading: 0.6em, spacing: 0.85em)
#set list(spacing: 0.55em)

#let verde = rgb("#5f7f34")
#let apoio = rgb("#6d6557")
#let papel = rgb("#f6f0e2")

// Tempo em segundos, como "1:05".
#let minutos(s) = {
  let r = calc.rem(s, 60)
  [#calc.div-euclid(s, 60):#if r < 10 [0]#r]
}

#let p1 = "Parte 1"
#let p2 = "Parte 2"
#let p3 = "Parte 3"

// Cada nota: a parte, o tempo previsto em segundos e a fala sugerida, na
// ordem de `slides`.
#let notas = (
  // Capa
  (p1, 20, [
    Olá. Somos Alexandre, Juliane e Tasso, e vamos apresentar a nossa sequência didática sobre os dois biomas do Rio Grande do Sul, o Pampa e a Mata Atlântica. Vamos em três partes: a proposta, os três primeiros encontros e, por fim, o último encontro e a avaliação.
  ]),
  // O que trazemos
  (p1, 50, [
    A sequência tem quatro encontros de dois períodos de 50 minutos, para o 7º ano. Escolhemos entregá-la como um caderno do professor, porque o enunciado pede que o material seja divulgado para os professores da região. O caderno se dirige aos professores de Ciências de Guaíba, Eldorado do Sul, Mariana Pimentel e Barra do Ribeiro, o território do nosso Inventário da Realidade. Ele traz o passo a passo de cada encontro, as fichas do aluno prontas para fotocopiar e, à parte, um banco de imagens.
  ]),
  // O território: um ecótono
  (p1, 80, [
    Por que o Pampa e a Mata Atlântica? Porque é o que os estudantes têm em volta. Pela lista oficial do IBGE, os quatro municípios estão no Pampa, e no mapa dos biomas o território deles cai por inteiro no Pampa. Mas quem anda pela região vê matas nas encostas dos morros e ao longo dos arroios, que são florestas de influência atlântica. Os campos, os banhados e essas matas convivem: é um ecótono, uma zona de transição entre dois biomas. O mapa foi feito por nós com os dados do IBGE, e uma versão simplificada dele está nos textos dos alunos.
  ]),
  // De onde partimos
  (p1, 60, [
    O ponto de partida está nesta frase do primeiro texto: a nossa ideia de natureza preservada costuma ser a de um lugar cheio de árvores. Quem cresce no Pampa convive com o campo nativo todos os dias, mas raramente o vê como natureza a conhecer e a proteger. A sequência quer mexer com essa ideia, e faz isso a partir do lugar onde os estudantes vivem e dos saberes do meio rural, que é o que liga a proposta à Educação do Campo.
  ]),
  // Alinhamento com a BNCC
  (p1, 45, [
    Na BNCC, a sequência atende duas habilidades de Ciências do 7º ano. A EF07CI07, de caracterizar os ecossistemas brasileiros pela paisagem, pela água, pelo solo e pelo clima, relacionando-os à fauna e à flora. E a EF07CI08, de avaliar como as mudanças num ecossistema afetam as suas populações, que trabalhamos no último encontro, com as espécies invasoras e as monoculturas.
  ]),
  // Os três momentos pedagógicos
  (p1, 75, [
    A organização segue os três momentos pedagógicos de Delizoicov, Angotti e Pernambuco. Na problematização inicial, os estudantes expõem o que pensam sobre situações que conhecem. Na organização do conhecimento, estudam os conceitos científicos que ajudam a entender essas situações. Na aplicação, usam o que aprenderam para voltar às situações iniciais e a outras. Pusemos um momento em cada encontro: o primeiro é a problematização, o segundo e o terceiro organizam o conhecimento, com a leitura e a saída de campo, e o quarto é a aplicação. No caderno, cada momento tem a sua cor, a mesma destes slides.
  ]),
  // Encontro 1
  (p2, 120, [
    O primeiro encontro abre com uma pergunta simples: o que tem mais aqui perto, campo aberto ou mato fechado? Os alunos podem olhar pela janela ou lembrar do caminho de casa até a escola. Depois vem a leitura do Texto 1, em blocos, parando a cada parágrafo para traduzir os termos e ligá-los às palavras que eles usam em casa: cursos d'água viram sangas e arroios, gramíneas viram o pasto nativo do potreiro. Em seguida, uma chuva de ideias: que palavra resume o Pampa, ou a nossa região? O encontro fecha com a Ficha de Atividades 1, com perguntas sobre o texto e sobre a paisagem que eles conhecem. Para o professor, o caderno indica dois vídeos como complemento.
  ]),
  // Os textos de leitura
  (p2, 90, [
    Os textos de leitura são três. O primeiro, sobre o Pampa, é uma adaptação do capítulo "O que é o Pampa?", do livro _Nosso Pampa desconhecido_. O segundo é sobre a Mata Atlântica, e o terceiro, sobre as ameaças aos biomas: espécies exóticas, invasoras e monoculturas. Os textos falam dos nossos municípios. Cada animal e cada planta citados aparecem em foto, com o nome e o lugar onde a foto foi feita, porque muitas espécies do Pampa foram fotografadas no Uruguai ou na Argentina. E cada ficha traz as suas referências, porque circula sozinha, fotocopiada.
  ]),
  // Encontro 2
  (p2, 105, [
    O segundo encontro começa retomando o anterior e segue com a leitura do Texto 2, sobre a Mata Atlântica, também em blocos. Em grupos, os alunos montam um mapa conceitual ou um painel do que acontece no bioma em cada estação: no outono e no inverno, por exemplo, parte das árvores perde as folhas. Depois há um círculo de diálogo sobre os serviços da natureza, como a regulação do clima e o abastecimento de água, e sobre por que um bioma tão rico se tornou um dos mais devastados. No fim, os alunos levam para casa a preparação para a saída de campo: que árvores, animais e pastagens conhecem, e como descrevem a paisagem onde moram.
  ]),
  // Encontro 3
  (p2, 105, [
    O terceiro encontro é a saída de campo, a atividade investigativa central da sequência. A turma caminha pelo entorno da escola, por uma mata ciliar e por uma área de campo nativo, procurando o que caracteriza cada bioma. Cada aluno leva o caderno de campo, o Diário de Expedição Científica, onde registra o que observa. Eles investigam o solo e o sub-bosque, debaixo das árvores, e tentam identificar as espécies citadas nos textos. Há cuidados para o professor: não experimentar frutos desconhecidos, não retirar partes das plantas, fotografar e coletar só folhas caídas. Como cada escola tem o seu entorno, o roteiro pode ser trocado por lugares equivalentes.
  ]),
  // Encontro 4
  (p3, 120, [
    O quarto encontro é a aplicação do conhecimento. Ele abre com uma pergunta que provoca: toda árvore que vemos na rua ou na mata faz bem para a natureza? Depois vêm os relatos da saída de campo e a leitura do Texto 3, sobre as ameaças: o javali, a lebre-europeia, o pínus, a uva-do-japão, a acácia-negra, o eucalipto, a soja e o capim-annoni. Com isso, a turma monta no caderno um quadro com três colunas: nativas, exóticas e exóticas invasoras. Por fim, o professor mostra uma floresta nativa ao lado de um plantio de pínus, e a turma vê o que falta no plantio, o chamado deserto verde: sem sub-bosque e sem plantas nativas, também faltam alimento e abrigo para os animais.
  ]),
  // Avaliação
  (p3, 80, [
    A avaliação acompanha todo o percurso. Avaliamos a participação, os cadernos de campo, a Ficha de Atividades 1 e a tarefa de casa de preparação para a saída. Os critérios estão em três blocos: a participação e o envolvimento nas aulas; o registro e a compreensão dos conceitos, como a diferença entre nativas, exóticas e invasoras; e a atividade prática de campo, com a observação, o registro e o trabalho em grupo.
  ]),
  // Um material para o professor da região
  (p3, 70, [
    Pensamos o caderno para que um professor da região possa usá-lo direto em sala. Cada encontro tem o passo a passo com os tempos e quadros "Para o professor" com dicas e cuidados. Há uma seção de fundamentação que explica os conceitos que os textos usam sem definir: bioma, ecossistema, ecótono, endemismo e serviços ambientais. E o banco de imagens reúne mapas, paisagens, animais e plantas, todos com créditos e licenças livres, para projetar ou imprimir.
  ]),
  // Para conversar
  (p3, 60, [
    Para terminar, deixamos duas perguntas para a turma. Como a saída de campo pode se adaptar a uma escola que não tem mata nem campo nativo por perto? E que saberes das famílias do campo podem entrar nas conversas sobre o Pampa? Obrigado.
  ]),
  // Referências
  (p3, 0, [
    Slide de apoio, sem fala: fica na tela durante as perguntas.
  ]),
)

#assert(notas.len() == slides.len(), message: "uma nota por slide")

#align(center, {
  text(size: 16pt, weight: "bold")[Notas de apresentação]
  linebreak()
  text(size: 12pt, fill: apoio, titulo)
  linebreak()
  text(size: 10pt, fill: apoio, autores.join[ · ])
})

#v(8pt)

// Resumo: os slides e o tempo de cada um, e o total.
#{
  let total = notas.map(n => n.at(1)).sum()
  block(width: 100%, fill: papel, inset: 10pt, radius: 2pt, {
    set text(size: 10.5pt)
    grid(
      columns: (1fr,) * 4, column-gutter: 8pt,
      ..(p1, p2, p3).map(p => {
        let ns = notas.enumerate().filter(((i, n)) => n.at(0) == p)
        let t = ns.map(((i, n)) => n.at(1)).sum()
        [*#p* \ slides #(ns.first().at(0) + 1) a #(ns.last().at(0) + 1) · #minutos(t)]
      }),
      [*Total* \ #minutos(total) de 20:00],
    )
  })
}

#let acumulado = 0
#let anterior = none
#for (i, (quem, tempo, fala)) in notas.enumerate() {
  acumulado += tempo
  let n = i + 1
  if quem != anterior {
    block(above: 18pt, below: 4pt, sticky: true, text(size: 13pt, weight: "bold", fill: verde, quem))
    anterior = quem
  }
  block(above: 12pt, below: 6pt, sticky: true, grid(
    columns: (1fr, auto),
    text(weight: "bold")[#if n < 10 [0]#n · #slides.at(i)],
    text(size: 9.5pt, fill: apoio)[#minutos(tempo) · total #minutos(acumulado)],
  ))
  fala
}
