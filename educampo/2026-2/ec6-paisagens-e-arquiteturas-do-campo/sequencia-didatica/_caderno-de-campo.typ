// Caderno de campo proposto, "Diário de expedição científica", transcrito
// do caderno de campo proposto pelo grupo ("Caderno de Campo.docx") sem
// alterar a redação. As linhas para
// preencher, as alternativas para marcar e os quadros de desenho do .docx
// são desenhados aqui, com o leiaute do caderno do professor.
// Módulo: só é importado por sequencia-didatica.typ, não tem PDF.

#import "_comum.typ": verde, apoio, papel

// Linha para escrever, do tamanho dado ou até o fim da linha.
#let linha(largura: 1fr) = box(width: largura, stroke: (bottom: 0.5pt + apoio))

// Alternativa para marcar com um X.
#let opcao(texto) = box[(#h(0.9em)) #texto]

// Alternativas na mesma linha, depois de um rótulo opcional.
#let opcoes(rotulo: none, ..itens) = block(above: 7pt, below: 0pt, {
  if rotulo != none [#rotulo #h(6pt)]
  itens.pos().map(opcao).join(h(12pt))
})

// Alternativa sozinha numa linha, com o texto que a acompanha.
#let opcao-longa(texto) = block(above: 7pt, below: 0pt, opcao(texto))

// Pergunta numerada de uma seção.
#let pergunta(corpo) = block(above: 12pt, below: 4pt, sticky: true, text(weight: "bold", corpo))

// Item com marcador, como no .docx.
#let item(corpo) = block(above: 7pt, below: 0pt)[• #corpo]

// Quadro em branco para desenhar.
#let quadro(altura, dica) = block(
  above: 6pt, below: 4pt, width: 100%, height: altura,
  radius: 3pt, stroke: 0.6pt + apoio, inset: 8pt,
  text(size: 9pt, fill: apoio, style: "italic", dica),
)

// Quadro de desenho com anotações ao lado.
#let quadro-com-notas(altura, pergunta-notas) = grid(
  columns: (1.3fr, 1fr), column-gutter: 10pt,
  quadro(altura, [Espaço para desenho:]),
  block(above: 6pt, {
    text(weight: "bold", pergunta-notas)
    for _ in range(3) { block(above: 16pt, below: 0pt, linha()) }
  }),
)

// Título de seção do diário.
#let secao(corpo) = block(above: 18pt, below: 8pt, sticky: true, width: 100%,
  stroke: (bottom: 1pt + verde), inset: (bottom: 4pt),
  text(size: 12pt, weight: "bold", fill: verde, corpo))

#let titulo = [Diário de Expedição Científica]

#let diario = {
  set par(justify: false)
  block(below: 2pt, text(size: 9pt, weight: "bold", fill: apoio, tracking: 0.06em)[CIÊNCIAS DA NATUREZA — 7º ANO DO ENSINO FUNDAMENTAL])
  block(below: 10pt, text(size: 11pt, style: "italic", fill: apoio)[Investigando os Biomas Mata Atlântica e Pampa])

  block(width: 100%, stroke: 0.6pt + apoio, radius: 3pt, inset: 10pt, {
    set block(spacing: 12pt)
    block[*Pesquisador(a):* #linha()]
    block[*Turma:* 7º Ano #linha(largura: 25mm) #h(16pt) *Data da Expedição:* #linha(largura: 10mm) / #linha(largura: 10mm) / #linha(largura: 18mm)]
    block[*Local Investigado:* #linha()]
  })

  block(above: 10pt, width: 100%, fill: papel, stroke: (left: 3pt + verde), inset: (x: 12pt, y: 9pt), {
    set block(spacing: 5pt)
    block(text(weight: "bold", fill: verde)[CÓDIGO DE ÉTICA DO NATURALISTA])
    block[Observar sem arrancar plantas, galhos ou flores vivas.]
    block[Coletar apenas materiais que já caíram no chão (folhas secas, sementes, penas).]
    block[Manter silêncio e caminhar com cuidado para não assustar os animais.]
    block[Não deixar nenhum tipo de lixo ou resíduo no ambiente.]
    block[Registrar tudo com atenção aos detalhes, datas e desenhos.]
  })

  secao[1. CONDIÇÕES DA EXPEDIÇÃO E MAPA DA ÁREA]

  pergunta[1. Como está o clima hoje? #text(weight: "regular", style: "italic")[(Marque com um X)]]
  opcoes(rotulo: [Tempo:], [Ensolarado], [Nublado], [Ventando], [Úmido/Chuvoso])
  opcoes(rotulo: [Sensação térmica:], [Quente], [Agradável], [Frio])

  pergunta[2. Como é o terreno deste local?]
  opcao-longa[Plano e aberto (lembra as coxilhas do Pampa)]
  opcao-longa[Inclinado, com morros ou muita sombra (lembra a Mata Atlântica)]
  opcao-longa[Área urbana modificada (praça, pátio cimentado com canteiros)]

  pergunta[3. Mapa Rápido da Área (Croqui):]
  [Desenhe abaixo um mapa simples mostrando onde estão as árvores maiores, os gramados, o sol/sombra e os pontos onde você encontrou vida.]
  quadro(95mm, [Desenhe o croqui da área observada aqui...])

  secao[2. FICHA DE INVESTIGAÇÃO — FLORA (PLANTAS)]
  [Escolha duas plantas diferentes do local (uma árvore/arbusto e uma planta rasteira/gramínea) e preencha os dados.]

  pergunta[Amostra 1: Vegetação de Porte Alto ou Médio (árvore, palmeira, arbusto)]
  item[Nome popular (se souber): #linha()]
  item[Origem: #h(4pt) #opcao[Nativa (ex: figueira, araucária, ipê, butiazeiro)] #h(8pt) #opcao[Exótica/Invasora (ex: pinus, eucalipto, cinamomo)] #h(8pt) #opcao[Não identificada]]
  item[Características: #h(4pt) #opcao[Tronco grosso] #h(8pt) #opcao[Folhas largas] #h(8pt) #opcao[Tem plantas crescendo sobre ela (epífitas como bromélias/líquens)]]
  pergunta[Desenho da folha, fruto ou semente encontrada no chão:]
  quadro-com-notas(60mm, [Anotações sobre cheiro/textura:])

  pergunta[Amostra 2: Vegetação Rasteira ou Campestre (gramas, capins, flores pequenas)]
  item[Nome popular (se souber): #linha()]
  item[Origem: #h(4pt) #opcao[Nativa (ex: capim-forquilha, carqueja, barba-de-bode)] #h(8pt) #opcao[Invasora (ex: capim-annoni)] #h(8pt) #opcao[Não identificada]]
  item[Luz no local: #h(4pt) #opcao[Sol direto] #h(8pt) #opcao[Sombra das árvores]]
  pergunta[Desenho da planta ou detalhe da flor/semente:]
  quadro-com-notas(60mm, [Como ela sobrevive ao vento/sol?])

  secao[3. FICHA DE INVESTIGAÇÃO — FAUNA E VESTÍGIOS]
  [Observe com atenção o céu, os galhos e o chão em busca de animais ou sinais de que eles passaram por aqui.]

  pergunta[1. O que você encontrou? #text(weight: "regular", style: "italic")[(Marque quantos precisar)]]
  opcao-longa[Ave (ex: quero-quero, joão-de-barro, sabiá, bem-te-vi, pica-pau)]
  opcao-longa[Inseto ou aracnídeo (ex: formiga, abelha, borboleta, aranha)]
  opcao-longa[Mamífero ou réptil (ex: lagarto, preá, bugio)]
  block(above: 7pt, below: 0pt)[#opcao[Vestígios:] #h(6pt) #([Pena], [Ninho], [Pegada], [Toca no chão], [Folha roída]).map(opcao).join(h(10pt))]

  pergunta[2. Registro do avistamento principal:]
  item[Animal ou vestígio observado: #linha()]
  item[O que ele estava fazendo? #h(4pt) #([Voando], [Procurando comida], [Cantando], [Parado/Escondido]).map(opcao).join(h(10pt))]
  item[Relação com o bioma: Ele estava usando alguma planta para abrigo ou alimento? Qual?]
  block(above: 16pt, below: 0pt, linha())

  pergunta[3. Desenho do animal ou do vestígio encontrado:]
  quadro(66mm, [Desenhe o animal ou vestígio (pena, pegada, toca, ninho) aqui...])

  secao[4. SÍNTESE E DIAGNÓSTICO AMBIENTAL]

  pergunta[1. Comparando o que vimos com os biomas estudados:]
  [Marque quais características predominam no espaço que você investigou hoje:]
  opcao-longa[*Características de Mata Atlântica:* Muita sombra, umidade, árvores altas próximas umas das outras, presença de epífitas e camada de folhas secas (serrapilheira) no solo.]
  opcao-longa[*Características de Pampa:* Área aberta, bastante sol direto no solo, predominância de gramíneas e plantas baixas resistentes ao vento.]

  pergunta[2. Quadro Comparativo dos Biomas (Complete os espaços):]
  table(
    columns: (auto, 1fr, 1fr), inset: 7pt, stroke: 0.5pt + apoio,
    fill: (_, y) => if y == 0 { papel },
    [*Característica*], [*Mata Atlântica*], [*Pampa*],
    [*Vegetação principal*], [Floresta densa, árvores altas], [Campos nativos e gramíneas],
    [*Luz que chega ao solo*], [], [],
    [*Exemplo observado hoje*], [], [],
  )

  pergunta[3. Olhar Crítico (Impactos Ambientais):]
  [Você observou algum problema ambiental neste local? (Ex: lixo, plantas invasoras sufocando as nativas, solo muito pisoteado/compactado, falta de árvores). O que poderia ser feito?]
  for _ in range(3) { block(above: 16pt, below: 0pt, linha()) }

  pergunta[4. Diário Sensorial (Para fechar a expedição):]
  item[Um som que chamou minha atenção: #linha()]
  item[Uma descoberta que eu não esperava: #linha()]
}
