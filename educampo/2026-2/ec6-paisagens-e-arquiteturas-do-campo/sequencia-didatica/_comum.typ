// Dados comuns à sequência didática (sequencia-didatica.typ), à apresentação
// (apresentacao.typ) e às notas (notas-de-apresentacao.typ): título, autores,
// disciplina, os quatro encontros, as habilidades da BNCC e as referências.
// Módulo: só é importado, não tem PDF.
//
// A sequência é entregue como caderno do professor, para os professores de
// Ciências da Natureza das redes públicas e privadas do território do
// Inventário da Realidade, em impressão colorida.
//
// O conteúdo vem da proposta da Juliane (Google Docs "Sequência didática
// Biomas do RS") e da do Alexandre, cujos textos estão em
// sequencia-didatica.typ. O modelo de sequência didática prometido pelo
// professor ainda não chegou; quando chegar, a estrutura pode mudar.

#let titulo = "Os biomas do Rio Grande do Sul: Pampa e Mata Atlântica"
// O enunciado fala em dupla; o grupo tem três integrantes.
#let autores = ("Alexandre da Cruz", "Juliane Nunes Hallal Cabral", "Tasso Evangelista Pinto")
#let curso = [Licenciatura em Educação do Campo – Ciências da Natureza]
#let disciplina = [Educação em Ciências da Natureza 6 – Paisagens e arquiteturas do campo]
#let docente = [Carlos Ventura Fonseca]
#let etapa = [Ensino Fundamental, 7º ano]
// A quem o caderno se destina (procedimentos complementares do enunciado).
// O território é o da seção sobre educação do Inventário da Realidade.
#let publico = [professores de Ciências da Natureza das redes públicas e privadas de ensino de Guaíba, Eldorado do Sul, Mariana Pimentel e Barra do Ribeiro]

// Paleta em tons terrosos, a mesma do seminário de Os Campos do Sul. Cada
// momento pedagógico tem a sua cor: terracota para a problematização inicial,
// verde-campo para a organização do conhecimento e azul-céu para a aplicação.
#let verde = rgb("#5f7f34") // verde-campo
#let palha = rgb("#d2a63c") // amarelo-palha
#let ceu = rgb("#4a87b5") // azul-céu
#let terracota = rgb("#b0522b")
#let tinta = rgb("#2e2a24") // texto
#let apoio = rgb("#6d6557") // texto secundário, legendas
#let papel = rgb("#f6f0e2") // fundo dos quadros

// Marca de trecho por escrever: aparece em destaque no PDF, para que nada
// fique esquecido. Some do texto quando o trecho for escrito.
#let a-fazer(corpo) = box(
  fill: rgb("#fff3c4"),
  stroke: 0.5pt + rgb("#d2a63c"),
  inset: (x: 3pt, y: 2pt),
  outset: (y: 1pt),
  radius: 2pt,
  text(fill: rgb("#6d5410"))[A fazer: #corpo],
)

// Os quatro encontros de dois períodos de 50 min (requisito a do enunciado),
// na ordem dos textos da proposta da Juliane: Pampa e depois Mata Atlântica.
// A lista de aulas no início da proposta traz a ordem inversa; os textos
// foram seguidos porque a conversa inicial está na aula do Pampa e a
// preparação para a saída de campo, no fim da aula da Mata Atlântica. O
// momento pedagógico de cada um (Delizoicov; Angotti) foi escolhido pelo
// Tasso em 10 dez. 2026 (README.md, Decisões).
#let encontros = (
  (tema: [Bioma Pampa], momento: 0),
  (tema: [Bioma Mata Atlântica], momento: 1),
  (tema: [Saída de campo para reconhecimento de espécies vegetais, animais e fisionomia], momento: 1),
  (tema: [Relatos da saída de campo e ameaças aos biomas], momento: 2),
)

// Os três momentos pedagógicos (requisito e do enunciado), cada um com a sua
// cor. Em `encontros`, `momento` é o índice nesta lista.
#let momentos = (
  (nome: [Problematização inicial], cor: terracota),
  (nome: [Organização do conhecimento], cor: verde),
  (nome: [Aplicação do conhecimento], cor: ceu),
)

// Habilidades de Ciências do 7º ano, com o texto da BNCC (Brasil, 2018,
// p. 347), conferido no PDF oficial em 9 dez. 2026.
#let habilidades = (
  (
    codigo: "EF07CI07",
    texto: [Caracterizar os principais ecossistemas brasileiros quanto à paisagem, à quantidade de água, ao tipo de solo, à disponibilidade de luz solar, à temperatura etc., correlacionando essas características à flora e fauna específicas.],
  ),
  (
    codigo: "EF07CI08",
    texto: [Avaliar como os impactos provocados por catástrofes naturais ou mudanças nos componentes físicos, biológicos ou sociais de um ecossistema afetam suas populações, podendo ameaçar ou provocar a extinção de espécies, alteração de hábitos, migração etc.],
  ),
)

// Os slides da apresentação, na ordem, com os títulos usados também pelas
// notas. Ao acrescentar ou tirar um slide, mudar aqui e nos dois documentos.
// A apresentação é para a turma da disciplina, em 20 minutos, dividida entre
// os três autores (notas-de-apresentacao.typ).
#let slides = (
  [Capa],
  [O que trazemos],
  [O território: um ecótono],
  [De onde partimos],
  [Alinhamento com a BNCC],
  [Os três momentos pedagógicos],
  [Encontro 1: #encontros.at(0).tema],
  [Os textos de leitura],
  ..encontros.enumerate().slice(1).map(((i, e)) => [Encontro #(i + 1): #e.tema]),
  [Avaliação],
  [Um material para o professor da região],
  [Para conversar],
  [Referências],
)

// Referências (NBR 6023), em ordem alfabética, cada uma com um nome: o caderno
// e a apresentação listam todas, e cada ficha do aluno lista as que usa, pelo
// nome. Só entram as conferidas; as que faltam conferir ficam nos comentários.
// - BENCKE; CHOMENKO; SANT'ANNA: conferido no livro
//   (PDF): autores na abertura do
//   capítulo; p. 16-27 pelo sumário (a p. 16 é a abertura, e o texto vai da
//   p. 17 à 27, como no registro da Infoteca-e da Embrapa).
// - BOURSCHEIT: autor e data conferidos na página do O Eco (1 mar. 2024; a
//   proposta dá 02/03/2024). O acesso é o da proposta.
// - PILLAR et al., Campos Sulinos: conferido na ficha catalográfica do PDF
//   (referencias/CamposSulinos.pdf).
// - MENDINA FILHO, O javali no Pampa (2015): não encontrado em catálogo.
//   Não é citado no texto.
// - Referências da proposta do Alexandre, conferidas em 10 dez. 2026; os
//   dados da proposta diferiam da obra em três delas (README.md):
//   - FREITAS et al. (org.): folha de rosto e ficha catalográfica do PDF da
//     SEMA (https://www.sema.rs.gov.br/upload/arquivos/202411/25131726-e-book-especies-nativas-e-exoticas-431.pdf).
//   - FUNDAÇÃO SOS MATA ATLÂNTICA: página e rodapé do site ("2026 © SOS Mata
//     Atlântica", endereço em Itu/SP). A página dá os 24% do texto da Mata
//     Atlântica, sem ano nem método; os 7,5% não estão nela.
//   - INSTITUTO HÓRUS: folha de rosto e ficha catalográfica do PDF.
//   - PEREZ; LAMEGO: registro da Infoteca-e da Embrapa; a obra não traz data.
// - Referências da seção "Os biomas da nossa região" (10 dez. 2026):
//   - BRASIL, Decreto nº 2.519/1998: título conferido na página do Planalto;
//     a definição de ecossistema (Convenção sobre Diversidade Biológica, art.
//     2) foi lida no texto do Senado (a página do Planalto traz só o decreto,
//     sem o anexo). Data de publicação no DOU não conferida.
//   - BRASIL, Lei nº 14.119/2021: ementa e art. 2º, II e III, conferidos na
//     página do Planalto.
//   - IBGE, bioma predominante por município (2024): arquivo CSV baixado do
//     geoftp do IBGE; o LEIA_ME da mesma pasta explica que é o bioma de maior
//     área do município, referência para as estatísticas do IBGE.
//   - IBGE, Biomas e sistema costeiro-marinho (1:250 000, 2019): o título é o
//     do enunciado da tarefa e do nome do arquivo (Biomas_250mil.zip); a data
//     vem dos metadados do arquivo (criado em 1 out. 2019; o mapa em PDF é de
//     14 nov. 2019). As conclusões sobre os municípios saem de uma
//     sobreposição calculada pelos autores, não de uma publicação do IBGE.
//   - IBGE, Manual técnico da vegetação brasileira (2012): PDF da biblioteca
//     do IBGE; título e ISBN da folha de rosto. O PDF não traz numeração de
//     página: as páginas citadas (93 e 141) são as do arquivo. A edição não
//     foi conferida.
//   - IBGE, síntese dos biomas: PDF sem título e sem data na pasta de
//     documentos de biomas do geoftp (nome do arquivo
//     Sintese_Descricao_Biomas.pdf); o título entre colchetes é nosso. É de
//     versão antiga (traz 13% do território para a Mata Atlântica).
//   - IBGE, malhas geográficas (API, versão 3): usada nos mapas do caderno
//     (scripts/gerar-mapas.py). A página da documentação não abriu (proteção
//     contra robôs); o título entre colchetes é nosso, e a data não foi achada.
//     As letras a e b distinguem as duas obras do IBGE sem data.
//   - SUERTEGARAY; SILVA e TORNQUIST; BAYER: capítulos de Pillar et al.
//     (2009); autores e páginas iniciais conferidos no sumário e nas páginas
//     de abertura do PDF (referencias/CamposSulinos.pdf). A página final do
//     capítulo de Suertegaray e Silva (62) vem de o capítulo seguinte
//     começar na 63; a do de Tornquist e Bayer (127), de o seguinte começar
//     na 128.
// - CHOMENKO; BENCKE (org.), livro inteiro (Encontro 1): ficha catalográfica
//   do PDF, conferida em 10 dez.
//   2026: organizadores, fotógrafo, local, editora, ano, 208 p. e ISBN.
// - Vídeos de Paulo Jubilut (Encontros 1 e 2): título, canal, data de
//   publicação (26 e 27 jun. e 3 e 4 jul. 2019) e duração lidos dos metadados do YouTube com yt-dlp
//   em 10 dez. 2026. Formato do documento audiovisual on-line conforme o
//   exemplo da NBR 6023:2018 reproduzido no guia de exemplos da biblioteca da
//   FCLAr/Unesp; a norma em si não foi consultada.
// - DELIZOICOV; ANGOTTI; PERNAMBUCO: obra escolhida pelo Tasso, com os
//   dados que ele deu. Autores, título, editora e ano conferidos na lista de
//   referências de Muenchen e Delizoicov (Ciência & Educação, v. 20, n. 3,
//   2014, DOI 10.1590/1516-73132014000300007). O ISBN 978-85-249-0858-3
//   aparece num registro da 2. ed. (2007); não se conferiu o da 1. ed. A obra
//   não foi lida: a descrição dos momentos na Apresentação segue o artigo de
//   Muenchen e Delizoicov.
#let referencias = (
  bencke2016: [BENCKE, G. A.; CHOMENKO, L.; SANT'ANNA, D. M. O que é o Pampa? _In_: CHOMENKO, L.; BENCKE, G. A. (org.). *Nosso Pampa desconhecido*. Porto Alegre: Fundação Zoobotânica do Rio Grande do Sul, 2016. p. 16-27.],
  bourscheit2024: [BOURSCHEIT, A. Lebrão invade o Brasil no rastro do desmatamento. *O Eco*, [_S. l._], 1 mar. 2024. Disponível em: https://oeco.org.br/reportagens/lebrao-invade-o-brasil-no-rastro-do-desmatamento/. Acesso em: 8 dez. 2026.],
  brasil1998: [BRASIL. Decreto nº 2.519, de 16 de março de 1998. Promulga a Convenção sobre Diversidade Biológica, assinada no Rio de Janeiro, em 05 de junho de 1992. Disponível em: https://legis.senado.leg.br/norma/397116/publicacao/15651652. Acesso em: 10 dez. 2026.],
  brasil2021: [BRASIL. Lei nº 14.119, de 13 de janeiro de 2021. Institui a Política Nacional de Pagamento por Serviços Ambientais; e altera as Leis nºs 8.212, de 24 de julho de 1991, 8.629, de 25 de fevereiro de 1993, e 6.015, de 31 de dezembro de 1973, para adequá-las à nova política. Disponível em: https://www.planalto.gov.br/ccivil_03/_ato2019-2022/2021/lei/l14119.htm. Acesso em: 10 dez. 2026.],
  brasil2018: [BRASIL. Ministério da Educação. *Base Nacional Comum Curricular*. Brasília: MEC, 2018. Disponível em: https://cdn.mec.gov.br/basenacionalcomum.mec.gov.br/images/BNCC_EI_EF_110518_versaofinal_site.pdf. Acesso em: 9 dez. 2026.],
  chomenko2016: [CHOMENKO, L.; BENCKE, G. A. (org.). *Nosso Pampa desconhecido*. Fotografias de Adriano Becker. Porto Alegre: Fundação Zoobotânica do Rio Grande do Sul, 2016. 208 p. ISBN 978-85-60378-12-8.],
  delizoicov2002: [DELIZOICOV, D.; ANGOTTI, J. A.; PERNAMBUCO, M. M. *Ensino de ciências*: fundamentos e métodos. São Paulo: Cortez, 2002. ISBN 978-85-249-0858-3.],
  freitas2024: [FREITAS, E. M. de; BRITO, D. B. de; ORLANDI, C. R.; CHEMIN, A. P. (org.). *Espécies nativas e exóticas invasoras de florestas ribeirinhas do Rio Taquari e afluentes*. 1. ed. Lajeado: Editora Univates, 2024. E-book. ISBN 978-85-8167-324-0. Disponível em: https://www.univates.br/editora-univates/publicacao/431. Acesso em: 10 dez. 2026.],
  sosma2026: [FUNDAÇÃO SOS MATA ATLÂNTICA. *Mata Atlântica*. Itu: Fundação SOS Mata Atlântica, c2026. Disponível em: https://www.sosma.org.br/causas/mata-atlantica. Acesso em: 10 dez. 2026.],
  ibge2024: [INSTITUTO BRASILEIRO DE GEOGRAFIA E ESTATÍSTICA (IBGE). *Bioma predominante por município*: 2024. Rio de Janeiro: IBGE, 2024. Arquivo CSV. Disponível em: https://geoftp.ibge.gov.br/informacoes_ambientais/estudos_ambientais/biomas/documentos/Bioma_Predominante_por_Municipio_2024.csv. Acesso em: 10 dez. 2026.],
  ibge2019: [INSTITUTO BRASILEIRO DE GEOGRAFIA E ESTATÍSTICA (IBGE). *Biomas e sistema costeiro-marinho do Brasil*: compatível com a escala 1:250 000. Rio de Janeiro: IBGE, 2019. Base vetorial (Biomas_250mil.zip). Disponível em: https://geoftp.ibge.gov.br/informacoes_ambientais/estudos_ambientais/biomas/vetores/Biomas_250mil.zip. Acesso em: 10 dez. 2026.],
  ibge2012: [INSTITUTO BRASILEIRO DE GEOGRAFIA E ESTATÍSTICA (IBGE). *Manual técnico da vegetação brasileira*: sistema fitogeográfico; inventário das formações florestais e campestres; técnicas e manejo de coleções botânicas; procedimentos para mapeamentos. Rio de Janeiro: IBGE, 2012. (Manuais técnicos em geociências, n. 1). ISBN 978-85-240-4272-0. Disponível em: https://biblioteca.ibge.gov.br/visualizacao/livros/liv63011.pdf. Acesso em: 10 dez. 2026.],
  ibgemalhas: [INSTITUTO BRASILEIRO DE GEOGRAFIA E ESTATÍSTICA (IBGE). [_Malhas geográficas_: API, versão 3]. [S. l.]: IBGE, [s. d.]a. Disponível em: https://servicodados.ibge.gov.br/api/docs/malhas?versao=3. Acesso em: 10 dez. 2026.],
  ibgesd: [INSTITUTO BRASILEIRO DE GEOGRAFIA E ESTATÍSTICA (IBGE). [_Síntese da descrição dos biomas_]. [S. l.]: IBGE, [s. d.]b. Disponível em: https://geoftp.ibge.gov.br/informacoes_ambientais/estudos_ambientais/biomas/documentos/Sintese_Descricao_Biomas.pdf. Acesso em: 10 dez. 2026.],
  horus2016: [INSTITUTO HÓRUS. *Estratégias e políticas públicas para o controle das espécies exóticas invasoras*. Consultoria técnica de Sílvia Ziller. 1. ed. Porto Alegre: Secretaria do Ambiente e Desenvolvimento Sustentável: Fundação Estadual de Proteção Ambiental Henrique Luiz Roessler, 2016. 52 p. (Caderno de resultados, 2). Disponível em: https://www.sema.rs.gov.br/upload/arquivos/201706/28164322-exoticas-invasoras-versaodigital.pdf. Acesso em: 10 dez. 2026.],
  jubilut2019a: [PAMPA | Biomas do Brasil | Ep.3. [_S. l._: _s. n._], 2019. 1 vídeo (14 min 28 s). Publicado pelo canal Paulo Jubilut. Disponível em: https://www.youtube.com/watch?v=-Xf8BEQtk3Y. Acesso em: 10 dez. 2026.],
  jubilut2019b: [PAMPA | Biomas do Brasil | Ep.4. [_S. l._: _s. n._], 2019. 1 vídeo (18 min 48 s). Publicado pelo canal Paulo Jubilut. Disponível em: https://www.youtube.com/watch?v=lfHHx1H-rO8. Acesso em: 10 dez. 2026.],
  jubilut2019c: [MATA Atlântica | Biomas do Brasil | Ep.7. [_S. l._: _s. n._], 2019. 1 vídeo (22 min 15 s). Publicado pelo canal Paulo Jubilut. Disponível em: https://www.youtube.com/watch?v=bShwn-z0-wg. Acesso em: 10 dez. 2026.],
  jubilut2019d: [MATA Atlântica | Biomas do Brasil | Ep.8. [_S. l._: _s. n._], 2019. 1 vídeo (11 min). Publicado pelo canal Paulo Jubilut. Disponível em: https://www.youtube.com/watch?v=e8xD16e3rAk. Acesso em: 10 dez. 2026.],
  perez2020: [PEREZ, N. B.; LAMEGO, F. P. *Guia de prevenção e controle de capim-annoni no Pampa*. Bagé: Embrapa Pecuária Sul: Alianza del Pastizal Brasil, [2020]. 98 p. Disponível em: http://www.infoteca.cnptia.embrapa.br/infoteca/handle/doc/1129766. Acesso em: 10 dez. 2026.],
  pillar2009: [PILLAR, V. D. P.; MÜLLER, S. C.; CASTILHOS, Z. M. S.; JACQUES, A. V. A. (ed.). *Campos Sulinos*: conservação e uso sustentável da biodiversidade. Brasília: MMA, 2009. 403 p.],
  suertegaray2009: [SUERTEGARAY, D. M. A.; SILVA, L. A. P. da. Tchê Pampa: histórias da natureza gaúcha. _In_: PILLAR, V. D. P.; MÜLLER, S. C.; CASTILHOS, Z. M. S.; JACQUES, A. V. A. (ed.). *Campos Sulinos*: conservação e uso sustentável da biodiversidade. Brasília: MMA, 2009. p. 42-62.],
  tornquist2009: [TORNQUIST, C. G.; BAYER, C. Serviços ambientais: oportunidades para a conservação dos Campos Sulinos. _In_: PILLAR, V. D. P.; MÜLLER, S. C.; CASTILHOS, Z. M. S.; JACQUES, A. V. A. (ed.). *Campos Sulinos*: conservação e uso sustentável da biodiversidade. Brasília: MMA, 2009. p. 122-127.],
)
