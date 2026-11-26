// Notas para quem apresenta: uma sugestão de leitura de cada slide da
// apresentação (apresentacao.typ), com o tempo previsto e o acumulado até os
// 20 minutos. Quem apresenta não terá o roteiro em mãos: as falas trazem o
// conteúdo, e os blocos "Se perguntarem" resumem o que o roteiro diz. O conteúdo vem do roteiro (roteiro.typ), a fonte da
// apresentação; ao mudar os slides, conferir as notas correspondentes.

#import "roteiro.typ": autores, titulo

#set document(title: [Notas da apresentação: #titulo], author: autores)
#set page(paper: "a4", margin: (x: 22mm, y: 20mm), numbering: "1")
#set text(lang: "pt", region: "br", font: "Liberation Sans", size: 11pt, hyphenate: false)
#set par(justify: true, leading: 0.65em, spacing: 0.9em)
#set list(spacing: 0.6em)

#let azul = rgb("#1266a0")
#let apoio = rgb("#59636e")

// Cada nota: número e título do slide, tempo previsto (em segundos) e o que
// dizer. O tempo acumulado é calculado a partir dos anteriores.
// Bloco de apoio: o que o roteiro diz sobre o assunto do slide, para
// responder a perguntas sem ter o roteiro em mãos.
#let apoio-box(corpo) = block(
  above: 8pt,
  width: 100%,
  fill: rgb("#f1f4f7"),
  radius: 3pt,
  inset: (x: 10pt, y: 8pt),
  {
    set text(size: 9.5pt)
    block(below: 5pt, text(weight: "bold", fill: azul)[Se perguntarem])
    corpo
  },
)

// Cada nota: número e título do slide, tempo previsto (em segundos), a fala
// sugerida e, quando houver, o bloco de apoio. O tempo acumulado é calculado
// a partir dos anteriores.
#let notas = (
  ("01", [Capa], 30, [
    "Somos Alexandre, Juliane e Tasso. Vamos apresentar uma atividade prática investigativa para o 2º ano do Ensino Médio, pensada para professores de escolas do campo, em torno de um motor Stirling feito com latas, palha de aço, bexiga e CDs. A foto é do protótipo que nós montamos."

    Se o motor estiver na sala, acendam a vela e deixem-no girando durante a apresentação.
  ]),
  ("02", [A pergunta], 45, [
    Leiam a pergunta em voz alta e façam uma pausa: "O que faz o motor Stirling girar mais rápido ou parar?"

    "Essa é a pergunta que os alunos vão investigar com o motor que eles mesmos constroem. Vamos voltar a ela no fim."
  ]),
  ("03", [Tema e recorte investigativo], 60, [
    "A atividade é para o 2º ano, no estudo de termodinâmica e máquinas térmicas. Ela trabalha conceitos de energia: como a energia química da vela vira calor e o calor vira movimento, as trocas de calor entre uma fonte quente e uma fria e a eficiência dessa conversão."

    "O recorte é o papel da diferença de temperatura e dos materiais no rendimento do motor. E ele conversa com o campo: o motor Stirling transforma em movimento o calor de qualquer fonte, como biomassa, sol ou o calor que sobra de um fogão a lenha."
  ]),
  ("04", [Alinhamento com a BNCC], 75, [
    "A atividade se apoia em duas competências da área de Ciências da Natureza: a 1, que trata de analisar fenômenos e processos tecnológicos a partir das relações entre matéria e energia, e a 3, que trata de investigar situações-problema e propor soluções que considerem as demandas locais."

    "Dentro delas, quatro habilidades:"
    - "a EM13CNT102, sobre construir e testar protótipos de sistemas térmicos: os alunos preveem e testam como a diferença de temperatura muda o trabalho do motor;"
    - "a EM13CNT307, sobre as propriedades dos materiais: por que alumínio, palha de aço e bexiga;"
    - "a EM13CNT301, sobre hipóteses, medições e conclusões: eles controlam variáveis e medem a rotação;"
    - "e a EM13CNT306, sobre avaliar riscos: os cuidados com a chama e as peças quentes."
  ]),
  ("05", [Objetivos de aprendizagem], 75, [
    "Os objetivos seguem a Taxonomia de Bloom revisada, que vai de lembrar a criar. Cada objetivo tem uma condição, um verbo, o objeto da ação e um critério."

    Leiam os seis verbos, apontando os cartões, com uma frase curta para cada: "identificar as partes do motor; explicar por que o ar se expande e se contrai; experimentar mudanças na diferença de temperatura; investigar o papel dos materiais; justificar por que nenhuma máquina aproveita todo o calor; e propor melhorias no protótipo."

    #apoio-box[
      Os objetivos completos, com condição e critério:
      - *Lembrar:* a partir do vídeo e das peças do kit, identificar as partes do motor (fonte quente, fonte fria, câmara, deslocador, diafragma e volante) e quais ficam em contato com a vela e com a água gelada.
      - *Compreender:* observando o protótipo, explicar a expansão e a contração do ar na câmara, relacionando-as às trocas de calor com a vela e com a água gelada.
      - *Aplicar:* com o protótipo, experimentar a diferença de temperatura (sem água, com água ambiente e com gelo), registrando a rotação do volante.
      - *Analisar:* com os dados dos testes, investigar como a condutividade do alumínio, a área da palha de aço e a elasticidade do látex interferem no ciclo.
      - *Avaliar:* diante das perdas (atrito, calor perdido para o ambiente, aquecimento da água), justificar pela Segunda Lei por que nenhuma máquina converte todo o calor em trabalho.
      - *Criar:* em grupo, propor melhorias ou trocas de materiais para aumentar a diferença de temperatura e a rotação.
    ]
  ]),
  ("06", [Seção: a atividade prática], 15, [
    "Agora, a atividade em si: ensino por investigação, junto com a aprendizagem baseada em problemas, usando um protótipo de baixo custo."
  ]),
  ("07", [O motor Stirling e suas configurações], 60, [
    "O motor Stirling é uma máquina térmica de combustão externa e de ciclo fechado: o calor vem de fora, de uma chama ou do sol, e passa pela parede do motor até o ar que fica preso lá dentro, sempre o mesmo ar. Como não há explosões nem válvulas, é silencioso e aceita qualquer fonte de calor, desde que haja um lado quente e um lado frio."

    "As peças são sempre as mesmas: o deslocador, que só empurra o ar de um lado para o outro; o pistão de potência ou o diafragma, que recebe a pressão e faz o trabalho; e o volante, que mantém o giro. Muitos têm também um regenerador, que guarda calor."

    Apontem a figura: "Na configuração alfa, são dois pistões em cilindros separados; na beta, deslocador e pistão ficam no mesmo cilindro; na gama, em cilindros separados, ligados por um canal. O nosso é beta: o deslocador e o diafragma estão alinhados na mesma latinha."

    #apoio-box[
      O motor foi inventado pelo escocês Robert Stirling (1790–1878), que pediu a patente em 1816. Nos protótipos escolares o gás é o próprio ar; motores de alto desempenho usam hélio ou hidrogênio. O deslocador e o pistão giram defasados em cerca de um quarto de volta (90°). No nosso motor, a palha de aço faz o papel do deslocador e funciona também como um regenerador rudimentar.
    ]
  ]),
  ("08", [Como funciona o motor Stirling], 90, [
    Apontem a foto, de baixo para cima: "Esta é a câmara, a latinha azul, encaixada na lata de atum, onde vai a água gelada. Em cima, a outra latinha é o suporte: pela janela, vocês veem a tampinha azul do diafragma, preso à bexiga, as duas hastes que sobem até o virabrequim, feito de clipe, e, no meio, a linha de pesca que segura o deslocador de palha de aço lá dentro. Ao lado, o volante de CD."

    Depois, leiam os três passos: "A vela aquece e expande o ar, que empurra a bexiga para cima e gira o virabrequim. A palha de aço sobe e desce, levando o ar para a parte de cima, resfriada pela água gelada. O ar esfria e se contrai, e o embalo do volante traz a bexiga de volta. E o ciclo recomeça."

    #apoio-box[
      As peças do protótipo: a câmara é uma latinha de alumínio, com o fundo sobre a vela; o alto dela fica dentro de uma lata de atum com água gelada; a bexiga, esticada sobre a boca da latinha, é o diafragma; o volante são dois CDs colados; a base é uma lata de metal furada, com a vela dentro, e os furos deixam entrar o ar de que a chama precisa.
    ]
  ]),
  ("09", [O ciclo Stirling ideal (quatro passos)], 105, [
    "Este é o modelo ideal do que acontece com o ar dentro do motor, entre a água com gelo, a 0 °C, e o fundo da lata." Avancem um passo de cada vez:
    + "Aquecimento: com o volume parado, o ar esquenta e a pressão sobe."
    + "Expansão: o ar continua recebendo calor, se expande e empurra o pistão. É a única etapa em que o motor realiza trabalho."
    + "Resfriamento: o deslocador leva o ar para o lado frio, e ele esfria com o volume parado."
    + "Compressão: o ar, já frio, é comprimido e cede calor para a água."

    "As temperaturas são ilustrativas. A chama da vela passa de 1000 °C, mas o fundo da lata fica bem mais frio: 200 °C é uma estimativa." No último passo, leiam o destaque: "a expansão quente rende mais trabalho do que a compressão fria consome; quanto maior a diferença de temperatura, maior o trabalho."
  ]),
  ("10", [O ciclo no diagrama p–V], 75, [
    "As mesmas quatro etapas, agora no gráfico de pressão por volume. Duas curvas são isotérmicas, ou seja, de temperatura constante: a de cima, quente, e a de baixo, fria. As duas retas verticais são o aquecimento e o resfriamento. A área amarela é o trabalho de cada volta, e ela cresce quando a diferença de temperatura aumenta."

    "Existe um limite: nenhuma máquina térmica supera o rendimento de Carnot, 1 menos a temperatura fria sobre a quente, em kelvin. Com o lado quente a cerca de 200 °C, esse limite fica perto de 42% com água gelada e de 37% com água ambiente. É essa diferença que os alunos vão medir nos ensaios. O protótipo fica bem abaixo desse limite, por causa do atrito e dos vazamentos."
  ]),
  ("11", [Fundamentação didático-metodológica], 75, [
    "A metodologia é o ensino por investigação com aprendizagem baseada em problemas: primeiro vem uma situação-problema desafiadora, e só depois a teoria. A estratégia é a experimentação em pequenos grupos, que no fim compartilham os resultados."

    "Os recursos são o vídeo do Manual do Mundo, que ensina a montar o motor, os materiais de baixo custo e três materiais que nós preparamos: um texto teórico para os alunos, o roteiro de investigação e uma ficha para registrar os dados."

    Leiam o destaque: "Como a cola branca leva uns dois dias para secar, a construção se divide em dois encontros."

    #apoio-box[
      O texto teórico é um texto ilustrado para os alunos, sobre o motor: como funciona, a física por trás dele (comportamento dos gases e as duas leis da termodinâmica), a história e os usos atuais, e por que ele interessa ao campo. O roteiro dos estudantes traz o desafio, as regras de segurança, os materiais, o passo a passo da construção e as etapas da investigação, com o quadro de registro.
    ]
  ]),
  ("12", [Papéis na abordagem de investigação], 75, [
    "O professor propõe o problema, cuida da segurança e circula entre os grupos fazendo perguntas, sem dar as respostas. No fim, conduz a sistematização, com o texto teórico, que só é entregue depois dos ensaios, para não antecipar o que os alunos devem descobrir."

    "Os estudantes constroem o motor, levantam hipóteses, planejam os testes mudando uma coisa de cada vez, registram os dados e defendem suas conclusões."

    "O roteiro é semiestruturado: deixa livres as hipóteses, o desenho dos testes e a análise. Ele sugere condições de teste, mas cada grupo pode trocá-las. O passo a passo da construção vem à parte, porque construir é preparar o instrumento, não investigar." Terminem com a pergunta do destaque: "Por que o motor perde velocidade se a água de cima esquentar?"
  ]),
  ("13", [Categoria V: quem realiza cada etapa], 60, [
    "Pella, citado por De Jong, classifica as atividades experimentais em seis categorias, conforme quem faz cada uma destas seis etapas: o professor ou o aluno. Na categoria I, o aluno só tira as conclusões; na VI, ele faz tudo, até formular o problema."

    "A nossa é a categoria V: o professor propõe o problema, e todas as outras etapas ficam com os alunos."
  ]),
  ("14", [A construção, em fotos], 45, [
    "Antes de levar a atividade para a escola, nós montamos o motor seguindo o nosso próprio passo a passo. Aqui estão três momentos: os materiais e as ferramentas, quase tudo reaproveitado; a câmara já encaixada na lata de atum, com o diafragma e as duas hastes; e o motor pronto, sobre a base, com a vela acesa."

    "Isso mostra que o roteiro funciona com materiais que se acham em casa ou na escola."
  ]),
  ("15", [Roteiro de investigação dos estudantes], 75, [
    "Antes de investigar, os grupos constroem o motor em dois encontros, seguindo um passo a passo de 13 passos e um gabarito do virabrequim em tamanho real. No primeiro, fazem as peças coladas; no segundo, montam o resto e dão a partida."

    "Depois vem a investigação, em quatro etapas: A, as hipóteses sobre o que acontece com o motor sem água, com gelo ou com a água esquentando; B, o que manter constante e como medir a rotação; C, os ensaios e o registro; D, as conclusões, e só então o texto teórico." Leiam o destaque sobre a rotação.

    #apoio-box[
      *Construção, primeiro encontro:* a latinha de alumínio é encaixada no fundo aberto da lata de atum e vedada com cola branca, e os dois CDs do volante são colados. *Segundo encontro:* o eixo do volante, o deslocador de palha de aço, o diafragma com a bexiga, o virabrequim dobrado pelo gabarito, o suporte (uma segunda latinha com janela), a montagem e a partida. Cortes com estilete e furos com furadeira ficam com o professor.

      *Ensaios sugeridos:* água em temperatura ambiente (controle), água com gelo, sem água e uma condição escolhida pelo grupo. O quadro de registro tem colunas para o tempo de aquecimento, as voltas em 30 s, o RPM e as observações.

      *Perguntas da etapa D:* o que acontece com o ar quando a vela aquece e quando a palha sobe até a água gelada; por que a câmara é de alumínio e para que serve a palha de aço; e o que os dados confirmam ou refutam das hipóteses.
    ]
  ]),
  ("16", [Protocolo de segurança], 45, [
    Leiam os três cuidados e acrescentem: "Os cortes com estilete e abridor de lata e os furos com furadeira ficam com o professor."
  ]),
  ("17", [Seção: instrumento de avaliação], 15, [
    "Para avaliar, preparamos cinco questões fechadas, contextualizadas na realidade do campo, cada uma com gabarito comentado."
  ]),
  ("18", [Cinco questões contextualizadas], 60, [
    Uma frase por questão, com a resposta:
    - "Na 1, um motor aquecido por um fogão a lenha para depois de 15 minutos sem trocar a água: a água esquentou, e a diferença de temperatura diminuiu."
    - "Na 2, os alunos de uma Escola Família Agrícola descrevem o ciclo: o ar aquecido se expande e empurra a bexiga; a palha leva o ar ao lado frio, ele se contrai e a bexiga volta."
    - "Na 3, cada material com sua propriedade: a palha de aço é porosa e tem grande área de contato, e por isso deixa o ar passar e ajuda nas trocas de calor."
    - "Na 4, por que só parte do calor vira movimento: toda máquina térmica precisa ceder parte do calor ao lado frio, além das perdas por atrito. É a Segunda Lei."
    - "A 5 vamos ver no próximo slide."

    #apoio-box[
      *Distratores mais comuns:* na 1, que a palha de aço derreteu (impossível: o alumínio da lata funde a cerca de 660 °C, muito antes do aço); na 2, que o ar aquecido se contrai (é o contrário); na 3, que o alumínio é mau condutor (é ótimo condutor, e por isso leva o calor da vela ao ar); na 4, que a energia é destruída (ela vai para a água fria e para o ambiente).
    ]
  ]),
  ("19", [Exemplo: questão 5], 75, [
    "Os alunos fizeram três ensaios com o mesmo protótipo, a mesma vela, o mesmo tempo de aquecimento e o mesmo impulso inicial, mudando só a água de cima." Leiam a tabela e perguntem à turma qual alternativa ela marcaria antes de mostrar a resposta.

    "A resposta é a B: com gelo, a água retira mais calor, a diferença de temperatura aumenta, e o motor gira mais rápido e por mais tempo. Uma alternativa errada dizia que manter a vela igual era uma falha; é o contrário, é justamente o controle de variáveis."

    #apoio-box[
      As outras alternativas erradas: a C dizia que o peso da água atrapalhou o deslocador, mas a água fica fora da câmara, na lata de atum, e os dados mostram o ensaio com água melhor que o sem água; a D dizia que a rotação não depende da água, mas os números (42, 78 e 126 RPM) mostram o contrário.
    ]
  ]),
  ("20", [Obrigado!], 30, [
    Voltem à pergunta do início, que está no slide, e respondam: "O que faz o motor Stirling girar mais rápido ou parar? A diferença de temperatura entre o lado quente e o frio, e o papel de cada material nessa troca de calor."

    Se quiserem, mostrem o volante na foto: é o CD do nosso motor, com o logotipo do curso. Agradeçam e abram para perguntas.
  ]),
  ("21", [Referências], 15, [
    Não é preciso ler as referências. Deixem o slide na tela durante as perguntas.
  ]),
)

#let minutos(s) = {
  let m = calc.floor(s / 60)
  let r = calc.rem(s, 60)
  [#m:#if r < 10 [0]#r]
}

#align(center, {
  text(size: 18pt, weight: "bold")[Notas da apresentação]
  v(2pt)
  text(size: 13pt, titulo)
  v(2pt)
  text(size: 10pt, fill: apoio)[#autores.join(", ") · 20 minutos]
})

#v(6pt)
#text(size: 10pt, fill: apoio)[Uma sugestão de leitura de cada slide, com o tempo previsto e o acumulado. As falas são pontos de partida, não um texto para decorar. Os quadros "Se perguntarem" resumem o que o roteiro diz, para responder a perguntas. Os slides de seção e de transição passam rápido, e sobra mais tempo para o ciclo e para a questão 5.]

#let acumulado = 0
#for (numero, nome, segundos, corpo) in notas {
  acumulado += segundos
  block(above: 16pt, below: 6pt, sticky: true, grid(
    columns: (auto, 1fr, auto),
    column-gutter: 8pt,
    align: horizon,
    box(fill: azul, radius: 3pt, inset: (x: 5pt, y: 3pt), text(fill: white, weight: "bold", size: 10pt, numero)),
    text(weight: "bold", size: 12pt, nome),
    text(size: 9pt, fill: apoio)[#minutos(segundos) · até #minutos(acumulado)],
  ))
  corpo
}
