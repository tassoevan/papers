// Notas para quem apresenta: uma sugestão de fala para cada slide da
// apresentação (apresentacao.typ), com o tempo previsto e o acumulado até
// cerca de 20 minutos. As falas resumem os capítulos 13, 16 e 17 de Os Campos
// do Sul; os blocos "Se perguntarem" trazem o que os capítulos dizem além dos
// slides, para responder sem o livro em mãos. Ao mudar os slides, conferir as
// notas correspondentes.

#import "_comum.typ": titulo, apresentadores, capitulos, terracota, verde, ceu, apoio, papel

#set document(title: [Notas de apresentação: #titulo], author: apresentadores)
#set page(paper: "a4", margin: (x: 22mm, y: 20mm), numbering: "1")
#set text(lang: "pt", region: "br", font: "Carlito", size: 11.5pt, hyphenate: false)
#set par(justify: true, leading: 0.6em, spacing: 0.85em)
#set list(spacing: 0.55em)

// Bloco de apoio: o que o capítulo diz sobre o assunto do slide, para
// responder a perguntas.
#let apoio-box(corpo) = block(
  above: 8pt,
  width: 100%,
  fill: papel,
  radius: 3pt,
  inset: (x: 10pt, y: 8pt),
  {
    set text(size: 10pt)
    block(below: 5pt, text(weight: "bold", fill: verde)[Se perguntarem])
    corpo
  },
)

// Cada nota: número e título do slide, cor do capítulo, tempo previsto (em
// segundos) e a fala sugerida, com o bloco de apoio quando houver. O tempo
// acumulado é calculado a partir dos anteriores.
#let notas = (
  ("01", [Capa], apoio, 20, [
    "Olá a todos. Somos Tasso Evangelista Pinto e Indiara Ribeiro da Silva, e vamos apresentar uma síntese de três capítulos do livro _Os Campos do Sul_: o 13, o 16 e o 17. A foto da capa é a mesma do livro: alecrim-do-campo florido em São Vicente do Sul."
  ]),
  ("02", [O livro e o recorte], apoio, 45, [
    "O livro foi publicado em 2015 pela Rede Campos Sulinos, com a UFRGS, e organizado por Valério Pillar e Omara Lange. São 17 capítulos em duas partes: a primeira mostra a importância dos campos, da história e da pecuária à biodiversidade; a segunda olha para o futuro deles."

    "Os nossos três capítulos estão na segunda parte, e formam uma sequência: o 13 trata de uma ameaça, as espécies exóticas invasoras; o 16, do que cada pessoa, do consumidor ao pecuarista, pode fazer; e o 17, do que cabe ao poder público. Vamos apresentá-los um de cada vez, nessa ordem."

    #apoio-box[
      Os outros capítulos da Parte 2 são: 12, conversão e fragmentação dos campos; 14, cuidar e fazer diferente (manejo pastoril); 15, recuperação dos campos. O livro é de acesso livre, com licença Creative Commons BY-NC-ND 4.0. As fotos dos slides são todas do livro, com o nome de cada fotógrafo.
    ]
  ]),
  ("03", [Capítulo 13: abertura], terracota, 15, [
    "O capítulo 13, de Anaclara Guido e Demetrio Guadagnin, trata das espécies exóticas invasoras, que os autores colocam entre as principais ameaças à biodiversidade no mundo. A foto é de uma delas: o tojo, um arbusto europeu de flores amarelas."
  ]),
  ("04", [Exótica não é o mesmo que invasora], terracota, 60, [
    "O capítulo começa separando dois conceitos. Exótica é a espécie encontrada fora da região onde ocorre naturalmente. Ela pode ter sido trazida de propósito, para comércio, lazer, ornamento ou como mascote, ou sem querer, junto com cargas, passageiros, produtos agrícolas ou animais."

    "Invasora é a exótica que, depois de introduzida, consegue se reproduzir e ocupar os ambientes naturais, e em geral prejudica as espécies nativas ou o funcionamento do ecossistema. Ou seja: toda invasora é exótica, mas nem toda exótica é invasora."

    "Algumas exóticas transformam a paisagem inteira. O exemplo do capítulo é o pínus: plantado em larga escala, transforma o campo em floresta, muda o solo, a água, a fauna e a flora, e continua espalhando sementes sobre os campos ao redor."
  ]),
  ("05", [Por que uma espécie invade?], terracota, 60, [
    "Os autores dizem que é muito difícil prever quais exóticas vão se tornar invasoras. O sucesso de uma invasão depende de vários fatores juntos:"
    - "o ajuste climático: o clima do lugar novo parecido com o de origem;"
    - "o escape dos inimigos: no lugar novo, faltam os inimigos naturais;"
    - "a pressão de propágulos: quantas vezes e quantos indivíduos foram soltos;"
    - "e o estado de conservação do ambiente, que eles chamam de associação com ambientes humanos."

    "O melhor indicador é a espécie já ter invadido outras regiões do planeta. Nos Campos Sulinos, a invasão é facilitada pelo sobrepastoreio, pelo abandono de áreas depois de uso intensivo e pela introdução repetida de invasoras conhecidas. E há um motivo cultural: como a biodiversidade nativa é pouco conhecida e valorizada, muita gente acha que só as exóticas dão recursos ou beleza."
  ]),
  ("06", [Plantas invasoras], terracota, 70, [
    "O capítulo apresenta quatro plantas invasoras:"
    - "O capim-annoni, africano, chegou por acidente nos anos 1950, misturado a sementes comerciais, e chegou a ser cultivado como forrageira. Hoje é considerado a invasora mais importante dos campos. O gado prefere as plantas nativas, mais nutritivas, e deixa o annoni crescer; quando come as inflorescências, a semente atravessa o intestino e germina no esterco."
    - "A grama-bermuda foi trazida pelos ingleses no começo do século XX para segurar a erosão nas ferrovias. Invade sobretudo áreas urbanas e muito perturbadas."
    - "O senécio, da África do Sul e de Madagascar, chegou por acidente nos anos 1950. É tóxico para o gado, pelos alcaloides das flores."
    - "E o tojo, europeu, foi trazido de propósito nos anos 1990, como ornamental e cerca viva. Invade sobretudo beiras de estradas."

    #apoio-box[
      Capim-annoni: gramínea perene, de verão, que forma touceiras densas e produz muitas sementes de vida longa; invade sobretudo áreas cultivadas, com excesso de pastejo ou solo compactado, e as sementes são levadas pelo trânsito de veículos e pelo gado. Grama-bermuda: espalha-se por estolões e rizomas; a inflorescência tem de 2 a 7 espigas, em geral arroxeadas. Senécio: subarbusto de até 60 cm, flor amarela parecida com a margarida. Tojo: arbusto de 1 a 3 m, com folhas reduzidas a espinhos.
    ]
  ]),
  ("07", [Animais invasores], terracota, 70, [
    "E quatro animais:"
    - "O javali, da Europa e da Ásia, foi solto em várias partes do mundo para alimentação e caça. Hoje está em todos os continentes menos a Antártida e é considerado uma das 100 invasoras mais problemáticas do planeta: provoca erosão, preda plantas e animais, ataca lavouras e criações e transmite doenças, inclusive para as pessoas."
    - "A lebre europeia foi introduzida na Argentina em 1897 e já chegou do Rio Grande do Sul a Minas Gerais. Está aqui há pelo menos 50 anos, e os autores acham que erradicá-la provavelmente não é factível; o caminho é um manejo contínuo, que mantenha a população baixa."
    - "O cervo chital chegou há pouco, vindo das populações do Uruguai e da Argentina e de solturas clandestinas. Danifica hortas e lavouras, atrasa o crescimento de árvores e a regeneração das florestas e compete com os cervos nativos."
    - "E a rã-touro, da América do Norte: 300 casais foram levados ao Rio de Janeiro nos anos 1930, para uma criação comercial. Come quase tudo, e os girinos competem com os das espécies nativas."

    #apoio-box[
      O capítulo diz que o chital é originário "do Leste da Eurásia". As fontes de referência sobre a espécie situam a área nativa dele no subcontinente indiano (Índia, Nepal, Butão, Bangladesh e Sri Lanka). Por isso o slide não traz a origem dele. O javali selvagem é o ancestral das raças de porco doméstico. A rã-touro adulta mede de 8 a 20 cm e se reproduz por longos períodos, com alta fecundidade.
    ]
  ]),
  ("08", [Consequências e o que fazer], terracota, 70, [
    "As invasoras ameaçam as nativas por competição, por predação ou porque mudam o ambiente: podem alterar a recarga dos aquíferos, a produção de biomassa, o risco de incêndio, o solo, a água, a erosão. Às vezes, no começo, a mudança parece boa, porque traz lucro ou embeleza o lugar, mas em pouco tempo pode virar um problema difícil de reverter."

    "Nos campos, um dos efeitos mais importantes vem das pastagens exóticas: elas reduzem a riqueza de espécies nativas e, com isso, as plantas palatáveis e nutritivas, e a produção vegetal e animal cai."

    "Como, depois de instalada, uma invasora é muito difícil de conter, a melhor estratégia é prevenir, detectar cedo e erradicar cedo. Isso passa por informar a população sobre o valor das nativas, regular as introduções intencionais, fiscalizar portos, aeroportos e fronteiras e manter os ambientes conservados ou bem manejados. O controle pode ser direto, sobre a população invasora, ou indireto, mudando o manejo para favorecer as nativas."
  ]),
  ("09", [Capítulo 16: abertura], verde, 15, [
    "O capítulo 16, de Eduardo Vélez-Martin e outros cinco autores, muda de escala: em vez da ameaça, a ação de cada pessoa. A frase de abertura resume a ideia: além das políticas públicas, as ações individuais podem fazer a maior diferença."
  ]),
  ("10", [Consumo saudável e consciente], verde, 60, [
    "A primeira ação é de quem só compra carne. A etiqueta informa de onde ela vem. Os autores lembram que a procedência não diz como a carne foi produzida, mas é um indício, enquanto não houver rastreabilidade do rebanho."

    "A carne do Norte e do Centro-Oeste costuma vir de áreas desmatadas da Amazônia ou do Cerrado, plantadas com gramíneas exóticas, com um custo ambiental muito alto. A dos campos nativos do Sul, ao contrário, não destrói a natureza e ainda ajuda a conservá-la."

    "E há um argumento de saúde: o gado que come muitas espécies nativas tem mais ômega 3 na gordura, e o leite de animais criados a pasto tem mais ácido linoleico conjugado, o CLA."

    #apoio-box[
      Segundo o capítulo, as gramíneas são ricas em ácido linolênico, um ômega 3, que passa para a gordura da carne; os ômega 3 protegem contra doenças cardíacas, câncer e diabetes tipo 2. O CLA do leite previne a obesidade e tem efeito anticancerígeno. O capítulo diz também que a diferença de preço entre as carnes de diferentes procedências "não é tão grande assim".
    ]
  ]),
  ("11", [Apostar na pecuária em campo nativo], verde, 45, [
    Leiam a frase do destaque. "Os campos só se conservam em larga escala se cada proprietário, pequeno, médio ou grande, decidir seguir com a pecuária. Quando muitos trocam a pecuária pela lavoura, a paisagem muda e a biodiversidade some."

    "Os autores defendem que a pecuária é a atividade mais vocacionada para a região e dá mais estabilidade diante de secas e da variação de preços. E lembram o capítulo 12: soja e milho não são mais rentáveis que a pecuária em campo nativo bem manejado. Os pecuaristas que pensam assim se encontram todo ano na Alianza del Pastizal, desde 2007, e no seminário O Pampa e o Gado, em Lavras do Sul, desde 2009."
  ]),
  ("12", [Manejo conservacionista], verde, 75, [
    "A segunda ação é de quem cria: manejar o campo de modo a conservá-lo. O capítulo destaca três ideias."
    - "Mosaico de alturas: ajustar a carga animal ao pasto disponível, diferir potreiros e fazer pastejo rotativo transformam um campo homogêneo num mosaico de manchas altas e baixas, e cada ave precisa de um tipo de vegetação."
    - "Diversidade de plantas: conhecer as espécies do campo e levar o gado a usar todas elas, inclusive as de que ele gosta menos. O gado criado em campo diverso aprende com a mãe a aproveitar essa variedade; o criado em pastagem plantada, não."
    - "Diferimento: tirar o gado em certos períodos para que as plantas floresçam e sementem, sobretudo as espécies hibernais, que crescem no inverno, justamente quando falta pasto."

    "Há outras ações: introduzir sementes nativas, coletadas no campo, e o próprio gado pode espalhá-las; manter touceiras, arbustos e gravatás, que são refúgio para a fauna; controlar o excesso de arbustos; e controlar cedo as exóticas invasoras, o que nos leva de volta ao capítulo 13."

    #apoio-box[
      Ações para o mosaico: aumentar o número de potreiros, usar cerca elétrica móvel, roçar manchas pequenas e alternadas, isolar áreas sensíveis (margens de sangas e açudes, barrancos, pedregais) e mudar de lugar aguadas, saleiros e sombras. Contra arbustos: roçada, confinar o gado com cerca elétrica onde há mais arbustos, ou pastejo de ovinos e caprinos. Contra invasoras: quarentena para animais vindos de áreas contaminadas, para que não espalhem sementes pelo esterco. O capítulo também cita atividades econômicas complementares: turismo rural e ecológico, observação de aves, apicultura, plantas medicinais e ornamentais, sementes nativas, cosméticos e fármacos.
    ]
  ]),
  ("13", [A polêmica do fogo], verde, 60, [
    "O capítulo dedica um quadro ao fogo, muito usado nos campos de altitude para queimar o pasto seco no fim do inverno e fazer rebrotar folhas verdes."

    "Contra a queimada: ela emite CO#sub[2], deteriora o solo, impede que as hibernais sementem, favorece plantas resistentes ao fogo e de pouco valor forrageiro e prejudica a reprodução das aves; nos Campos de Cima da Serra, as queimadas de agosto e setembro afetam aves campestres e de banhado. A favor: quando há muito pasto seco acumulado, ele abafa as plantas baixas e aumenta o risco de incêndios catastróficos; a queimada controlada remove essa biomassa, e muitas espécies rebrotam ou germinam."

    Leiam o destaque: "A queimada não é um problema, mas o contexto e a forma como é praticada." "Como rotina, é contraproducente: o pasto queimado poderia ter alimentado o gado, se a carga fosse ajustada. E a lei só permite a queimada com autorização do órgão ambiental."
  ]),
  ("14", [Experiências na pequena e na grande propriedade], verde, 75, [
    "O capítulo termina com duas experiências."

    "Irene e Decio Pereira Franco, o Decinho, criam ovelhas há quase 50 anos em 170 hectares nas Guaritas, em Caçapava do Sul. Participam do projeto Alto Camaquã, da Embrapa: passaram a ter sempre um potreiro vazio, deixando o campo descansar mais de 30 dias, e a verminose diminuiu. Deixaram de usar o fogo há uns 20 anos; nas palavras de Decinho, 'achavam que limpava, mas piorava'. E recebem turistas e estudantes nos cerros das Guaritas."

    "Fernando Adauto cria 1.300 bovinos, 50 equinos e 300 ovinos em Lavras do Sul, com cerca de 200 quilos por hectare por ano de ganho de peso vivo, e diz que mais da metade disso é lucro. O segredo é o diferimento que forma banco de sementes: há áreas com azevém que não são semeadas há mais de 30 anos." Leiam a frase dele no destaque.

    #apoio-box[
      Os irmãos defendem a ovelha na pequena propriedade: "Em um hectare onde pasta uma vaca, pastam cinco ovelhas", e o cordeiro vai para o corte com seis ou sete meses. Em 2013, Decinho vendeu o quilo de lã a R\$ 10,50, em média. O maior problema deles é o abigeato: tinham 300 ovelhas e hoje têm cerca de 200. Adauto mantém 18% da área (185 ha) como campo melhorado com azevém, tem mais de 90% de repetição de cria e diz que, em campo diferido, o gado passa cem dias sem chuva. A propriedade dele, a Fazenda São Crispim, recebe experimentos de pesquisa.
    ]
  ]),
  ("15", [Capítulo 17: abertura], ceu, 20, [
    "O último capítulo, de Eduardo Vélez-Martin, Luiza Chomenko, Marcelo Madeira e Valério Pillar, trata das políticas públicas. Ele parte da Constituição: o artigo 225 faz da defesa do meio ambiente um dever do poder público e da coletividade."
  ]),
  ("16", [Unidades de Conservação], ceu, 60, [
    "A forma mais tradicional de proteger a biodiversidade é criar Unidades de Conservação. Algumas passam para o domínio público, como os Parques, as Reservas Biológicas e as Estações Ecológicas; outras permitem manter a propriedade privada, com limites de uso, como os Refúgios de Vida Silvestre, os Monumentos Naturais, as APAs e as RPPNs."

    "O problema é que, no Sul, as unidades foram criadas sobretudo para proteger florestas e banhados, e os campos ficaram pouco representados. Há exceções, que estão na tabela; a maior, de longe, é a APA do Ibirapuitã, com 224 mil hectares de campos. Os autores concluem que novas unidades são imprescindíveis."

    #apoio-box[
      O livro, numa legenda da p. 170, situa o REVIS Campos de Palmas no RS; o próprio texto do capítulo, na p. 169, o situa no PR, que é o correto: ele fica em Palmas e General Carneiro, no Paraná, e foi criado por decreto de 3 de abril de 2006.
    ]
  ]),
  ("17", [Por que manter o gado nas UCs de campo?], ceu, 60, [
    "Este é talvez o argumento mais surpreendente do capítulo. Há mais de 12 mil anos, antes da chegada dos humanos, grandes herbívoros, como cavalos ancestrais, preguiças gigantes e gliptodontes, pastavam os campos e os mantinham diversos, impedindo que poucas gramíneas dominassem. Essa megafauna se extinguiu há cerca de 10 mil anos. Só com a colonização europeia, cavalos, vacas e ovelhas voltaram a pastar. E, segundo estudos de DNA citados pelos autores, o cavalo doméstico é da mesma espécie que se extinguiu aqui."

    "Por isso, quando se cria uma unidade pública e se tira o gado, o campo fica homogêneo, perde espécies de plantas, e aves como perdizes, o maçarico-do-campo e os caminheiros, que precisam de vegetação baixa, desaparecem. Os autores propõem manter o pastejo nos planos de manejo, com pequenas queimadas controladas, e indicam as categorias que permitem a pecuária: Refúgio de Vida Silvestre e APA."
  ]),
  ("18", [Incentivos ao uso sustentável], ceu, 70, [
    "A pecuária em campo nativo, praticada há cerca de quatro séculos, é um exemplo de uso sustentável que, para os autores, deveria ser estimulado: com assistência técnica, crédito, incentivos tributários, diferenciação da carne no varejo, novos mercados e pagamento por serviços ambientais. Sem essas políticas, os bons preços de grãos e celulose levam muitos produtores a trocar a pecuária por lavouras e plantações de árvores."

    "Algumas iniciativas já existem:"
    - "em 2006, a carne do Pampa Gaúcho da Campanha Meridional ganhou uma Indicação de Procedência, um selo de origem reconhecido pelo INPI;"
    - "o ICP, um índice que dá uma nota a cada propriedade conforme a contribuição dos campos dela para a conservação, criado pela Alianza del Pastizal e reconhecido no Rio Grande do Sul em 2014;"
    - "no mesmo ano, em Lavras do Sul, o primeiro remate só com animais de propriedades certificadas pelo ICP vendeu todos os animais, acima do preço dos remates comuns;"
    - "e programas como o RS Biodiversidade, com o lema 'conservar para produzir', e as Unidades Experimentais Participativas da Embrapa no Alto Camaquã."

    #apoio-box[
      A Indicação de Procedência foi obtida pela APROPAMPA, a Associação dos Produtores de Carne do Pampa Gaúcho da Campanha Meridional, com base na Lei de Propriedade Industrial (Lei nº 9.279/1996). Também em 2014, a cooperativa argentina COPRODEX fez o primeiro embarque para a Europa de carne com o selo da Alianza del Pastizal. A Alianza reúne organizações e pessoas da Argentina, Uruguai, Paraguai e Brasil. Os dados do capítulo são de 2015.
    ]
  ]),
  ("19", [Controle e monitoramento], ceu, 65, [
    "A legislação também protege os campos. A Lei nº 12.651, de 2012, protege toda a vegetação nativa, inclusive os campos, com dois mecanismos: as Áreas de Preservação Permanente, como margens de rios e sangas, nascentes, encostas muito íngremes e topos de morro; e a Reserva Legal, que nos Campos Sulinos é de 20% da propriedade e admite a pecuária sustentável. Tudo isso deve ser registrado no Cadastro Ambiental Rural, o CAR."

    "Além disso, o artigo 26 da lei exige autorização do órgão ambiental para converter campo nativo em lavoura, silvicultura ou pastagem plantada. E a Lei da Mata Atlântica é ainda mais rígida: os campos de altitude não podem ser suprimidos, salvo nos estágios iniciais de regeneração."

    "Os obstáculos são a falta de estrutura para fiscalizar, a prioridade dada às florestas e a dificuldade de treinar técnicos para reconhecer os campos. O caminho apontado é o CAR, com o monitoramento por satélite, como já se faz na Amazônia."

    #apoio-box[
      Na prática, segundo o capítulo, a maior parte dos campos usados para pecuária no bioma Mata Atlântica está justamente nesses estágios iniciais, descritos na Resolução CONAMA nº 423/2010, o que veda a conversão para lavoura e silvicultura na maior parte dos casos. Descumprir a autorização de supressão pode levar a sanções administrativas e criminais, inclusive multas.
    ]
  ]),
  ("20", [Pesquisa científica], ceu, 50, [
    "Por fim, conservar exige conhecimento. A Rede Campos Sulinos, que fez este livro, reúne pesquisadores de mais de vinte instituições dos três estados do Sul, com apoio do CNPq e da FAPERGS. Os principais projetos são o SISBIOTA, que levantou plantas e animais em 62 localidades; o PELD, de pesquisa de longa duração, que compara a exclusão do gado, o pastejo contínuo e o manejo conservativo; e o PPBio, com levantamentos padronizados em 13 localidades."

    Apontem a foto de cima: "Esta é uma das áreas do PELD, em Lavras do Sul: de um lado da cerca, o manejo contínuo convencional; do outro, o conservativo."
  ]),
  ("21", [Síntese], apoio, 50, [
    "Juntando os três capítulos: o 13 mostra uma ameaça que avança onde o campo é mal manejado, e contra a qual prevenir é o que funciona; o 16 mostra o que cada um pode fazer, do consumidor que escolhe a carne ao pecuarista que ajusta a carga e difere potreiros; e o 17 mostra o papel do Estado: unidades de conservação que mantenham o pastejo, incentivos a quem conserva, leis aplicadas e pesquisa."

    Leiam o destaque: "Nos três capítulos, o mesmo fio: nos campos, conservar e produzir caminham juntos, e o pastejo bem manejado faz parte da conservação."
  ]),
  ("22", [Para o debate], apoio, 30, [
    "Para abrir a conversa, deixamos três perguntas." Leiam as perguntas e passem a palavra à turma.
  ]),
  ("23", [Referências], apoio, 10, [
    "Estas são as referências: o livro e os três capítulos. Obrigado." Voltem ao slide 22 durante o debate.
  ]),
)

// Tempo em minutos e segundos.
#let mmss(s) = {
  let m = calc.quo(s, 60)
  let r = calc.rem(s, 60)
  [#m:#if r < 10 [0]#r]
}

#let total = notas.map(n => n.at(3)).sum()

#align(center, text(size: 15pt, weight: "bold")[Notas de apresentação])
#v(-4pt)
#align(center, text(size: 11pt, fill: apoio)[#titulo \ #apresentadores.join(" e ")])
#v(6pt)

Sugestão de fala para cada slide, com o tempo previsto e o acumulado; o total é de #mmss(total), o que deixa uma folga para os 20 minutos. O texto entre aspas é uma sugestão a dizer com as próprias palavras; o que não está entre aspas é indicação para quem apresenta. Os blocos "Se perguntarem" trazem o que os capítulos dizem além dos slides.

#let soma(ate) = notas.slice(0, ate).map(n => n.at(3)).sum()
Uma divisão possível das falas, que mantém cada capítulo com uma só pessoa: uma apresenta a abertura, o capítulo 13 e a síntese (slides 01 a 08 e 21 a 23, cerca de #mmss(soma(8) + notas.slice(20).map(n => n.at(3)).sum())); a outra, os capítulos 16 e 17 (slides 09 a 20, cerca de #mmss(soma(20) - soma(8))).

#v(4pt)
#{
  let acumulado = 0
  for (num, nome, cor, segundos, corpo) in notas {
    acumulado += segundos
    block(above: 14pt, below: 6pt, breakable: false, {
      grid(
        columns: (1fr, auto),
        text(size: 12pt, weight: "bold", fill: cor)[#num · #nome],
        text(size: 9.5pt, fill: apoio)[#mmss(segundos) · acumulado #mmss(acumulado)],
      )
      v(-4pt)
      line(length: 100%, stroke: 0.6pt + cor)
    })
    corpo
  }
}
