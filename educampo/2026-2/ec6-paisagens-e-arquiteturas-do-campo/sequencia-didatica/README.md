# Sequência didática para o Ensino de Ciências no Campo

Trabalho de Educação em Ciências da Natureza 6 – Paisagens e arquiteturas do
campo, de Alexandre da Cruz, Juliane Nunes Hallal Cabral e Tasso Evangelista
Pinto: uma sequência didática sobre os biomas do Rio Grande do Sul (Pampa e
Mata Atlântica) para o 7º ano do Ensino Fundamental, a partir da proposta da
Juliane (Google Docs "Sequência didática Biomas do RS").

## Arquivos

- `sequencia-didatica.typ`: a sequência didática, como caderno do professor:
  capa, apresentação e modo de usar, visão geral, fundamentação, uma ficha por
  encontro, avaliação, fichas do aluno para fotocopiar e referências.
- `apresentacao.typ`: os slides da apresentação para a turma.
- `notas-de-apresentacao.typ`: fala sugerida e tempo de cada slide.
- `_comum.typ`: título, autores, encontros, habilidades da BNCC, títulos dos
  slides e referências, usados pelos três.
- `figuras/`: logotipos do curso e da UFRGS sem o fundo branco, para a capa
  de fundo creme. Não há versão oficial transparente no repositório: foram
  gerados a partir dos de ECN7 (`../../ecn7-energia-e-ambientes/figuras/`),
  convertendo o branco em transparência ("cor para alfa", como no GIMP).
  Servem para fundos claros: em fundo escuro o da Educampo fica translúcido.
- `figuras/candidatas/`: as imagens de `imagens-candidatas.md`, baixadas do
  Commons em 10 dez. 2026 com até 1920 px de largura, e `creditos.tsv` com o
  crédito de cada uma (73 MB).
- `figuras/fotos/`: as fotos dos Textos 1 e 2, recortadas e reduzidas a
  partir de `figuras/candidatas/` por `scripts/recortar-fotos.py`.
- `figuras/mapas/`: os mapas dos biomas (SVG), feitos por
  `scripts/gerar-mapas.py` com os dados do IBGE.
- `figuras/banco/`: as cópias reduzidas das imagens de
  `banco-de-imagens.pdf` e a lista `imagens.csv`, feitas por
  `scripts/montar-banco.py`. O pacote com os originais,
  `banco-de-imagens.zip`, fica fora do repositório e é refeito por
  `scripts/zipar-banco.py`.
- `scripts/`: os scripts em Python acima; cada um diz no início como usá-lo.
- `_imagens.typ`: nome, local, autor, ano, licença e página no Commons de
  cada foto de `figuras/fotos/`, para as legendas e os créditos.
- `referencias/`: o PDF de *Campos Sulinos*, cuja reprodução é permitida com
  a fonte citada.
- `imagens-candidatas.md`: imagens que podem ilustrar o caderno e a
  apresentação, com autor, licença e crédito para a legenda.
- `_caderno-de-campo.typ`: o "Diário de Expedição Científica", transcrito de
  "Caderno de Campo.docx" sem alterar a redação, com o leiaute de ficha
  (quadros para desenho, opções para marcar, linhas para escrever).

O que falta escrever aparece no PDF em destaque, marcado com `a-fazer`.

## Enunciado

Resumo do enunciado da disciplina; o original fica fora do repositório. A
sequência deve:

a) prever 4 encontros de dois períodos de 50 min com uma turma do Ensino
Fundamental;

b) ter relação com o contexto da Educação do Campo;

c) ter textos que expliquem conceitos científicos;

d) prever atividades investigativas para os estudantes;

e) organizar-se pelos três momentos pedagógicos;

f) prever atividades avaliativas, dizendo o que e como se avalia;

g) estar pronta para ser aplicada com turmas reais.

O modelo de sequência didática é do professor. A sequência é apresentada à
turma com textos e imagens (slides ou recurso parecido), entregue em PDF e
impressa, e divulgada para professores de Ciências da região, em especial de
escolas do campo.

## Decisões

- **Três momentos pedagógicos (requisito e).** São os de Delizoicov e Angotti:
  problematização inicial, organização do conhecimento e aplicação do
  conhecimento. O enunciado não os nomeia; a identificação foi confirmada pelo
  Tasso, que escolheu a obra citada: Delizoicov, Angotti e Pernambuco,
  *Ensino de ciências: fundamentos e métodos* (São Paulo: Cortez, 2002).
- **Um momento pedagógico por encontro** (10 dez. 2026), escolhido pelo
  Tasso:
  - Encontro 1, problematização inicial: abre com a pergunta sobre o que há
    mais perto, campo aberto ou mato fechado. A leitura do Texto 1 já é
    organização do conhecimento e serve de passagem para o Encontro 2.
  - Encontro 2, organização do conhecimento: a leitura do Texto 2, o painel
    das estações e o debate sobre os serviços da Mata Atlântica. A tarefa de
    casa "Preparação para a saída de campo" levanta o que os estudantes já
    conhecem da região, mas é feita depois do encontro e prepara o Encontro
    3.
  - Encontro 3, organização do conhecimento: a saída de campo produz os
    registros que o Encontro 4 sistematiza.
  - Encontro 4, aplicação do conhecimento: os relatos, o quadro comparativo e
    a comparação entre floresta nativa e plantio de pínus retomam as
    perguntas iniciais.
- **Formato: caderno do professor.** A sequência vai para os professores de
  Ciências da Natureza das redes públicas e privadas de ensino do território
  do Inventário da Realidade (Guaíba, Eldorado do Sul, Mariana Pimentel e
  Barra do Ribeiro), e por isso é um caderno A4 para
  impressão colorida, e não um trabalho acadêmico no leiaute de
  [../../../ABNT.md](../../../ABNT.md); as citações e as referências seguem a
  ABNT. Cada momento pedagógico tem uma cor (terracota, verde-campo,
  azul-céu), a mesma nos slides. O modelo do professor pode mudar isso.
- **Ordem dos encontros: Pampa, Mata Atlântica, saída de campo, relatos e
  ameaças.** A proposta lista a Mata Atlântica como Aula 1 e o Pampa como Aula
  2, mas os textos vêm na ordem inversa. O caderno segue os textos: a conversa
  inicial sobre bioma, Pampa e Mata Atlântica está na aula do Pampa, e a
  tarefa de preparação para a saída de campo, no fim da aula da Mata
  Atlântica.
- **Textos das propostas no próprio caderno.** Foram transcritos das
  propostas sem alteração, primeiro em módulos à parte e, desde 10 dez. 2026,
  direto em `sequencia-didatica.typ`; as correções de revisão são feitas pelos
  autores ali, e o caderno deixa de ser idêntico às propostas.
- **Duas propostas, uma sequência.** A da Juliane (os biomas) é a espinha do
  caderno: os quatro encontros, os Textos 1 e 2, a saída de campo. A do
  Alexandre (árvores nativas, exóticas e invasoras) preenche o que faltava:
  - o seu texto completa o Texto 3, como a proposta da Juliane pedia
    ("acrescentar ao texto sobre ameaças: espécies exóticas, invasoras e as
    monoculturas");
  - no Encontro 3, a preparação para o campo, a investigação do solo e do
    sub-bosque, a identificação e os cuidados (quadro "Para o professor");
  - no Encontro 4, a problematização de abertura ("Toda árvore que vemos na
    rua ou na mata faz bem para a natureza?"), antes dos relatos, e, depois
    da leitura do Texto 3, o quadro comparativo e a comparação entre floresta
    nativa e plantio de pínus; as perguntas da volta do campo guiam os
    relatos;
  - os objetivos dos Encontros 3 e 4 e três dos quatro blocos de critérios
    de avaliação.
  Ficaram de fora a intervenção na escola (Aula 4 dele) e os critérios da
  produção final, à espera de decisão, e a conclusão da proposta.
- **Caderno de campo na saída de campo.** O "Diário de Expedição Científica"
  (`_caderno-de-campo.typ`) é a ficha da saída de campo, uma por estudante, no
  lugar da Ficha de Investigação do Alexandre (uma por árvore), que saiu do
  caderno. Vem entre as fichas do aluno, sem os campos de nome e turma do
  cabeçalho, porque tem os seus. Na preparação para o campo (Encontro 3),
  ficam os dois primeiros itens do Alexandre; o terceiro ("Entrega da Ficha
  de Investigação") virou "Entrega do caderno de campo". O quadro do desenho
  do animal ficou um pouco mais baixo para o diário caber em três páginas.
- **Apresentação.** Em forma impessoal, numa página, com o "Como usar este
  caderno". A ligação com a Educação do Campo (requisito b) é partir da
  realidade do território, sem citar obra. As afirmações sobre a região
  resumem os Textos 1 e 2, sem dado novo; a RPPN Mariana Pimentel, o Cerro
  Negro e a Serrinha, que constavam da marca `a-fazer`, ficaram de fora por
  não terem fonte conferida. Como o caderno serve a escolas de quatro
  municípios, a Apresentação diz que cada escola pode trocar os lugares do
  roteiro da saída de campo por lugares equivalentes do seu entorno.
- **Fundamentação para o professor (requisito c).** A seção "Os biomas da
  nossa região" explica, em pouco mais de uma página e sem repetir os Textos
  1 e 2, os conceitos que eles usam sem definir: bioma, ecossistema,
  fisionomia, ecótono, endemismo e serviços ambientais. Fontes: Bencke,
  Chomenko e Sant'Anna (2016, p. 17, 19, 61, 62, 66, 67 e 72), Suertegaray e
  Silva e Tornquist e Bayer (capítulos de Pillar et al., 2009), o IBGE (lista
  de bioma predominante por município 2024, base de biomas 1:250 000 de
  2019, síntese dos biomas e Manual técnico da vegetação, 2012), o Decreto
  2.519/1998 (definição de ecossistema da Convenção sobre Diversidade
  Biológica) e a Lei 14.119/2021 (serviços ecossistêmicos e ambientais).
  As páginas citadas foram lidas em 10 dez. 2026. O texto aponta a diferença
  de uso entre "serviços ecossistêmicos" (Bencke; Lei 14.119) e "serviços
  ambientais" (Texto 1).
- **Mapas dos biomas** (10 dez. 2026, pedido do Tasso): a seção "Os biomas
  da nossa região" tem dois mapas desenhados pelos autores, o dos biomas do
  Brasil e o do RS com os quatro municípios em destaque, feitos com a base
  vetorial de biomas do IBGE (2019) e as malhas da API do IBGE
  (`scripts/gerar-mapas.py`, que gera os SVG). Crédito na legenda:
  "Elaborado pelos autores com dados de IBGE". Versões simplificadas, com
  rótulos maiores, entram nas fichas do aluno: o RS com a "nossa região" ao
  lado do parágrafo do ecótono no Texto 1, e o Brasil só com a Mata Atlântica
  e o Pampa em cor ao lado do segundo parágrafo do Texto 2. Nas fichas, a
  legenda diz só "Mapa elaborado pelos autores com dados do IBGE", sem
  citação, para não alongar as referências. Para o Texto 2 continuar em duas
  páginas, a faixa de abertura baixou de 34 para 24 mm, a foto das epífitas
  ficou menor e a galeria de animais passou para depois do parágrafo das
  estações.
- **Referências nas fichas do aluno.** Como a ficha é fotocopiada e circula
  sozinha, cada uma termina com a referência completa das obras que usa. As
  entradas têm um nome em `_comum.typ` e servem tanto às fichas quanto às
  referências do fim do caderno e dos slides. O Texto 2 ainda fica sem
  referência, porque seus números não têm fonte.
- **Habilidades da BNCC.** EF07CI07 e EF07CI08, com o texto conferido no PDF
  oficial da BNCC (p. 347) em 9 dez. 2026.
- **Fotos nos Textos 1 e 2.** Cada texto abre com uma faixa de paisagem (campo
  nativo no Texto 1; a entrada do Guaíba, vista de Itapuã, no Texto 2). Os
  animais e as plantas citados aparecem em quadros de "guia de campo", com
  fotos redondas, o nome e o local da foto, logo depois do parágrafo que os
  cita; as paisagens ficam perto do parágrafo que fala delas, e o Texto 1
  fecha com Itapuã, ao lado da nossa região, junto ao parágrafo do ecótono.
  As fotos entram entre os parágrafos sem mexer na redação. O local
  vai na legenda porque muitas fotos são do Uruguai ou de outros estados. Os
  créditos (autor, ano, licença) ficam no fim de cada ficha, com as
  referências. Os tamanhos foram ajustados para o Texto 1 caber em três
  páginas e o Texto 2 em duas.
- **Passos dos encontros** (revistos pelos autores em 10 dez. 2026): todos
  os passos têm tempo, e os encontros somam 100 min cada. O Encontro 1 tem a
  pergunta de abertura (10 min), a leitura do Texto 1 (30 min), a chuva de
  ideias (25 min) e a Ficha de Atividades 1 (35 min), que entrou entre as
  fichas do aluno. A ficha "Questionários" saiu do caderno.
- **Materiais complementares** (10 dez. 2026, decisão do Tasso): os
  episódios de Paulo Jubilut sobre o Pampa (Ep.3 e 4, 14 min 28 s e
  18 min 48 s) e sobre a Mata Atlântica (Ep.7 e 8, 22 min 15 s e 11 min) são
  indicados como complemento dos Encontros 1 e 2, numa seção própria, fora
  do passo a passo; o projetor saiu dos materiais.
- **Questionários e relatório** (10 dez. 2026, decisão do Tasso): a Ficha de
  Atividades 1 é o único questionário, e não há relatório final; a
  Avaliação diz "participação, cadernos de campo e a Ficha de Atividades 1",
  e as duas estratégias do questionário por tema e do relatório saíram.
  A poluição química, prevista na proposta da Juliane, fica de fora pela
  complexidade.
- **Os quatro municípios** (10 dez. 2026, decisão do Tasso): onde o caderno
  cita Guaíba, Mariana Pimentel e Barra do Ribeiro, cita também Eldorado do
  Sul (Textos 1 e 2, objetivos do Encontro 1, Ficha de Atividades 1). A
  divergência do Inventário vai ser corrigida nele e não é mencionada no
  caderno. Pelo IBGE, os quatro estão por inteiro no Pampa.
- **Avaliação só na seção geral** (10 dez. 2026, decisão do Tasso): as fichas
  dos encontros não têm mais a subseção "Avaliação neste encontro"; o
  requisito f fica com a seção "Avaliação", depois dos encontros.
- **Apresentação para a turma** (10 dez. 2026, pedido do Tasso): o público é o
  professor e os colegas de ECN6, numa licenciatura, e o tempo é de 20 minutos
  divididos entre os três. São 15 slides: a proposta e o território (ecótono,
  mapa), o ponto de partida, a BNCC, os três momentos, um slide por encontro
  (mais um para os textos de leitura), a avaliação, o caderno como material
  para o professor da região, duas perguntas para a turma e as referências
  citadas nos slides. Os slides do território e dos encontros trazem fotos e
  mapas, como pede o enunciado. As
  notas dividem as falas em três partes, sem nome de quem fala (pedido do
  Tasso): Parte 1 nos slides 1 a 6 (5:30), Parte 2 nos 7 a 10 (7:00) e Parte 3
  nos 11 a 15 (5:30), 18 minutos com 2 de folga. As perguntas de "Para
  conversar" são sugestão, a confirmar pelo grupo.

## Em aberto

- O modelo de sequência didática do professor ainda não chegou; a estrutura de
  `sequencia-didatica.typ` segue os requisitos do enunciado até lá.
- O enunciado fala em dupla, e o grupo tem três integrantes.
- Referências. Conferidas (10 dez. 2026) e já no caderno:
  - o texto do Pampa adapta o capítulo "O que é o Pampa?", de Bencke,
    Chomenko e Sant'Anna, p. 16-27 do livro organizado por Chomenko e Bencke
    (conferido no PDF do livro). A nota da proposta diz "(Chomenko &
    Benke, 2016)": o sobrenome é Bencke, e os autores do capítulo são os três;
  - Bourscheit, no O Eco: a data é 1 mar. 2024, não 02/03/2024;
  - Pillar et al. (ed.), *Campos Sulinos* (Brasília: MMA, 2009, 403 p.),
    conferido na ficha catalográfica do PDF em `referencias/`.

  Por conferir: Mendina Filho, *O javali no Pampa* (2015), não encontrado em
  catálogo. Não é citado nos textos, por isso ainda não entra nas
  referências do caderno. Pillar et al. também não é citado, mas entra
  nelas, a pedido do Tasso. A SOS Mata Atlântica, antes por conferir, entrou
  com as referências da proposta do Alexandre (abaixo).
- Números do texto do Pampa: 178 mil km², 63% do RS e 2,1% do Brasil estão
  no capítulo de Bencke, Chomenko e Sant'Anna (2016, p. 17), de onde o texto
  foi adaptado. *Campos Sulinos* (2009), com base no IBGE 2004, confirma os
  63%, mas dá 176.496 km² e 2,07% (p. 44 e 206). Nenhum dos dois foi
  conferido no IBGE, que revisou os limites dos biomas depois de 2004 (o
  Inventário usa o mapa de 2025): os números atuais podem ser outros.
- Números do texto da Mata Atlântica sem fonte conferida: 1,3 milhão de km²,
  15% do Brasil, 37% do RS, 24% de cobertura restante no Brasil e 7,5% no RS.
 
- Lebre-europeia, no texto das ameaças: a proposta dizia "Introduzida na
  América do Sul via Uruguai, na década de 1980", o que contradiz a fonte.
  Segundo Bourscheit (O Eco, 2024), a espécie "chegou à América do Sul em
  1884", criada por colonos numa fazenda no departamento de Flores, no
  Uruguai, e no Sul do Brasil "o lebrão se dispersou há décadas", sem data
  nem rota de entrada. Corrigido com a confirmação do Tasso, com a citação.
- Território:
  - Os Textos 1 e 2 dizem que os municípios estão "na borda leste da Serra
    do Sudeste" e "próximos à Bacia do Lago Guaíba"; não se conferiu se a
    descrição vale para Eldorado do Sul, incluído depois.
  - A saída de campo da proposta passa pela mata ciliar do Arroio do Petim,
    que fica em Guaíba (não conferido). A Apresentação não diz o município.
- Três momentos pedagógicos: a obra de Delizoicov, Angotti e Pernambuco não
  foi lida. Autores, título, editora e ano foram conferidos na lista de
  referências de Muenchen e Delizoicov (*Ciência & Educação*, v. 20, n. 3,
  2014, DOI 10.1590/1516-73132014000300007), e a descrição dos momentos no
  "Como usar" segue esse artigo, que cita para ela obras de Delizoicov e
  Angotti de 1982, 1983 e 1990, não a de 2002. O ISBN 978-85-249-0858-3
  aparece num registro da 2. ed. (2007); o da 1. ed. não foi conferido.
- Fundamentação para o professor (10 dez. 2026):
  - Bioma dos municípios: na lista do IBGE de bioma predominante por
    município (2024), Guaíba, Eldorado do Sul, Mariana Pimentel e Barra do
    Ribeiro são Pampa. Sobreposta à malha municipal do IBGE (API de malhas),
    a base de biomas 1:250 000 de 2019 e a de 2025 (versão 11 set. 2025) dão
    100% de Pampa nos quatro municípios. A sobreposição é conta nossa
    (Python, pyshp e shapely), não publicação do IBGE.
  - Mata Atlântica no RS: sobre a mesma base do IBGE, o cálculo dá cerca de
    87,6 mil km² de Mata Atlântica e 180,8 mil km² de Pampa dentro do RS
    (2019 e 2025 iguais), ou seja, perto de um terço e de dois terços do
    estado; o Texto 2 diz 37% e o capítulo de Bencke, 63% para o Pampa. A
    síntese do IBGE dá 13% do Brasil para a Mata Atlântica e 27% de cobertura
    restante (versão antiga, sem data), contra 15% e 24% do Texto 2. Cálculo
    aproximado (projeção Albers, malha estadual simplificada); convém conferir
    com a publicação do IBGE antes de trocar os números do texto.
  - Licença dos dados dos mapas: não se achou termo de uso dos dados de
    biomas. A pasta do geoftp diz só "Todos os arquivos aqui disponíveis são
    públicos"; a página do produto e o portal do IBGE não abriram (403). O
    termo de uso de outro produto do IBGE, a BC250 (2019), concede o uso dos
    dados "no apoio a projetos de trabalho", veda a comercialização e pede
    que os trabalhos feitos a partir deles deem os créditos ao IBGE; os
    mapas seguem isso (uso não comercial, crédito na legenda), mas o termo
    não é o dos biomas. O mapa pronto do IBGE (e o da p. 18 do livro de
    Bencke et al.) não foi reproduzido.
  - Páginas do Manual técnico da vegetação (IBGE, 2012): o PDF não tem
    numeração impressa; o texto cita as páginas do arquivo (93 e 141). A
    edição (2.ª) não foi conferida na folha de rosto. A síntese dos biomas do
    IBGE não tem título nem data; o título na referência é nosso.
  - Os textos de leitura dizem que as espécies endêmicas do Pampa "não
    existem em outros lugares do planeta"; o campo do Pampa continua no
    Uruguai e na Argentina (Bencke et al., p. 17), e o capítulo também fala
    em espécies endêmicas do Rio Grande do Sul (p. 72). A fundamentação diz
    que o endemismo depende da área de referência; falta conferir se as
    espécies citadas no Texto 1 são endêmicas do bioma, do estado ou da
    região platina.
  - Lei da Mata Atlântica (Lei 11.428/2006, art. 2.º, lida no Planalto): a
    floresta estacional semidecidual integra o bioma "com as respectivas
    delimitações estabelecidas em mapa do IBGE". Não se conferiu se as
    matas dos quatro municípios entram nessa delimitação (mapa de aplicação
    da lei, no geoftp do IBGE); por isso o texto não trata do assunto. Seria
    uma nota útil para o professor.
  - O texto diz que "as matas de galeria avançam sobre os campos" e que a
    floresta estacional semidecidual cobria a vertente oriental da Serra do
    Sudeste com base em Bencke et al. (p. 67); a afirmação dos Textos 1 e 2
    de que as matas dos municípios da região são dessa formação (e de que
    Guaíba está na "borda leste da Serra do Sudeste") continua sem fonte
    própria.
  - Definição de ecossistema: o decreto 2.519/1998 foi lido no site do
    Senado (a busca e a página do Planalto não trazem o anexo); a frase foi
    parafraseada, não citada.
- Fotos dos Textos 1 e 2:
  - Nas fichas fotocopiadas em preto e branco as fotos perdem muito; vale
    pedir cópias coloridas, ou ao menos mostrar as fotos coloridas na aula.
  - Muitas fotos não são da região: ema, quero-quero e carcará são do
    Pantanal, a seriema é da Paraíba, a onça-parda do Chile, a jaguatirica de
    Minas Gerais, e várias plantas e árvores do Uruguai e da Argentina. O
    local vai na legenda; fotos próprias da saída de campo podem substituí-las.
  - O bugio-ruivo é do "distrito de Passo do Verde" (descrição no Commons),
    sem município; a bromélia e a araponga não têm local.
  - A jaguatirica é de armadilha fotográfica, pouco nítida.
  - Ficaram de fora dos textos: o gato-do-mato-grande (a foto é de uma placa
    de estrada com o desenho do animal), o açoita-cavalo (a foto é de uma
    exsicata, não da flor) e o bugio-preto (o animal da foto não parece um
    bugio; não conferido). Não há foto de cocão, camboim, ipezinho,
    pinheirinho-bravo, cedro, palmito-juçara, gato-palheiro nem gato-mourisco.
  - Os créditos das fotos dizem "recortadas", como pedem as licenças CC BY e
    CC BY-SA quando há alteração. Falta decidir se o caderno ganha uma lista
    de créditos com o endereço de cada foto (`pagina` em `_imagens.typ`).
- Proposta do Alexandre no caderno:
  - Intervenção na escola (cartazes, exposição): falta decidir se entra, como
    5º encontro ou no lugar do relatório final. O enunciado pede 4 encontros.
    Se entrar, voltam os critérios da produção final.
  - Equipes: a proposta do Alexandre divide a turma em equipes de 3 a 4
    alunos; a da Juliane fala em trabalhar "com 2 a 4 grupos". Falta
    conciliar.
  - O critério de avaliação "Preenchimento da ficha de investigação" fala de
    uma ficha que saiu do caderno; falta dizer se vale para o caderno de campo.
  - A quinta pergunta da volta do campo (eucalipto e capim-annoni) pressupõe
    a leitura do Texto 3, que vem depois dos relatos.
  - Eucalipto: o quadro comparativo o põe entre as exóticas, e a
    investigação do solo fala em "invasoras como pínus ou eucalipto".
  - "Salgueiro", entre as nativas do Pampa: há o salgueiro-crioulo, nativo,
    e o chorão, exótico.
  - Números do texto sem fonte: "cerca de 7,5% das florestas nativas da Mata
    Atlântica" no RS (o mesmo número do Texto 2) e "menos da metade da
    cobertura natural do Pampa".
  - Redação, para os autores decidirem: "Breve resumo conceitos estudados"
    (falta "dos"), "Contraste estrutural" sem ponto final, "Biodoversidade"
    no título da sequência (não usado no caderno) e a conclusão no passado
    ("o processo formativo promoveu"), como se já aplicada.
  - Fotos de floresta nativa e de plantio de pínus para o Encontro 4: as da
    proposta vêm da internet sem licença (uma com marca d'água).
- Referências da proposta do Alexandre, conferidas em 10 dez. 2026 e
  corrigidas pelas obras no Texto 3 (dados conferidos em `_comum.typ`). O
  que a proposta trazia de diferente:
  - SOS Mata Atlântica: só o domínio; a página é
    https://www.sosma.org.br/causas/mata-atlantica, sem data além do
    "2026 ©" do rodapé. Ela dá os 24% do Texto 2, sem ano nem método.
  - SEMA 2017: a obra é de 2016, do Instituto Hórus, com o título
    "Estratégias e políticas públicas para o controle das espécies exóticas
    invasoras" (Caderno de resultados, 2), editada pela SEMA com a FEPAM.
  - SEMA 2024, guia do Rio Taquari: o título não tem "Guia de", e a obra é
    da Editora Univates (Lajeado, 2024), organizada por Elisete Maria de
    Freitas, Diego Brandão de Brito, Carla Roberta Orlandi e Augusto Pretto
    Chemin; a SEMA só a hospeda.
  - Perez et al. 2021: são só dois autores (Perez e Lamego), a edição é da
    Embrapa Pecuária Sul com a Alianza del Pastizal Brasil, e o ano é [2020]
    no registro da Embrapa (a obra não traz data).
  - O texto do Alexandre não cita as obras no corpo: não se conferiu quais
    afirmações vêm de qual.
  - Os 7,5% de Mata Atlântica no RS (Texto 2 e texto do Alexandre) não estão
    no Atlas atual da SOS Mata Atlântica. Aparecem para a edição 2008-2010,
    numa tabela da Mongabay vista só em resultado de busca. O Atlas
    2020-2021 dá 1.083.234 ha de floresta no RS em 2019 (fragmentos acima de
    3 ha), sobre 13.845.176 ha da área da Lei da Mata Atlântica, o que daria
    cerca de 7,8% (conta nossa, não publicada).
  - "Menos da metade da cobertura natural do Pampa": o MapBiomas (Coleção
    10, ficha do Pampa) dá 44,5% de vegetação nativa em 2024
    (https://brasil.mapbiomas.org/wp-content/uploads/sites/4/2025/10/Factsheet-Pampa_C10_10.10.pdf).
    Isso confirma a frase, mas não é uma das referências da proposta.
- Caderno de campo ("Diário de Expedição Científica"), para os autores
  decidirem:
  - "Exótica/Invasora" é uma opção só, na amostra de árvore; o Texto 3 e a
    proposta do Alexandre distinguem as duas.
  - "Plano e aberto (lembra as coxilhas do Pampa)": coxilhas são elevações
    onduladas, não terreno plano.
  - O Código de ética permite coletar penas; não se conferiu se a coleta de
    penas de aves silvestres tem restrição legal.
  - O diário não tem critério de avaliação próprio.
  - A tarefa de casa da Juliane pede "anotações no caderno de campo
    distribuído pelos professores", mas o diário não tem espaço para elas: é
    só da saída de campo.
  - Não se sabe quem fez o diário; o arquivo não diz.
