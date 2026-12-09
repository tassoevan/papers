// Dados comuns à apresentação (apresentacao.typ) e às notas
// (notas-de-apresentacao.typ): título, apresentadores, paleta, os três
// capítulos e as referências. Módulo: só é importado, não tem PDF.

#let titulo = "Os Campos do Sul: espécies invasoras, cidadania e políticas públicas"
#let apresentadores = ("Tasso Evangelista Pinto", "Indiara Ribeiro da Silva")
#let curso = [Licenciatura em Educação do Campo – Ciências da Natureza · UFRGS]
#let disciplina = [Educação em Ciências da Natureza 6 – Paisagens e arquiteturas do campo]

// Paleta em tons terrosos. O livro dá a cada capítulo uma cor viva (magenta,
// azul, ciano); aqui cada capítulo recebe um tom da paleta: terracota para a
// ameaça (cap. 13), verde-campo para a ação de cada um (cap. 16) e azul-céu
// para as políticas públicas (cap. 17). O amarelo-palha marca os destaques.
#let verde = rgb("#5f7f34") // verde-campo
#let palha = rgb("#d2a63c") // amarelo-palha
#let ceu = rgb("#4a87b5") // azul-céu
#let terracota = rgb("#b0522b")
#let tinta = rgb("#2e2a24") // texto
#let apoio = rgb("#6d6557") // texto secundário, legendas
#let cinza-titulo = rgb("#7d766b") // título da capa, como o cinza da capa do livro
#let papel = rgb("#f6f0e2") // fundo dos cartões
#let palha-clara = rgb("#efe2bf")

// Os capítulos, com as páginas do sumário do livro (do início do capítulo
// até a página anterior ao seguinte).
#let capitulos = (
  "13": (
    titulo: "Espécies exóticas invasoras",
    autores: "Anaclara Guido & Demetrio Luis Guadagnin",
    citacao: "Guido; Guadagnin, 2015",
    paginas: "133–140",
    cor: terracota,
  ),
  "16": (
    titulo: "Cidadania e uso sustentável dos Campos",
    autores: "Eduardo Vélez-Martin, Eliege Fante, Graziela Dotta, Thaiane Weinert da Silva, Carla Suertegaray Fontana & Valério De Patta Pillar",
    citacao: "Vélez-Martin et al., 2015a",
    paginas: "155–166",
    cor: verde,
  ),
  "17": (
    titulo: "Políticas públicas para os Campos",
    autores: "Eduardo Vélez-Martin, Luiza Chomenko, Marcelo Madeira & Valério De Patta Pillar",
    citacao: "Vélez-Martin et al., 2015b",
    paginas: "167–174",
    cor: ceu,
  ),
)

// Referências (NBR 6023), na ordem alfabética. Os capítulos 16 e 17 têm o
// mesmo primeiro autor e o mesmo ano, e a citação com "et al." os confundiria:
// por isso levam as letras 2015a e 2015b.
#let livro(ano) = [In: PILLAR, Valério De Patta; LANGE, Omara (ed.). *Os Campos do Sul*. Porto Alegre: Rede Campos Sulinos: UFRGS, #ano.]
#let referencias = (
  [GUIDO, Anaclara; GUADAGNIN, Demetrio Luis. Espécies exóticas invasoras. #livro("2015") p. 133-140.],
  [PILLAR, Valério De Patta; LANGE, Omara (ed.). *Os Campos do Sul*. Porto Alegre: Rede Campos Sulinos: UFRGS, 2015. 192 p. ISBN 978-85-66106-50-3.],
  [VÉLEZ-MARTIN, Eduardo; FANTE, Eliege; DOTTA, Graziela; SILVA, Thaiane Weinert da; FONTANA, Carla Suertegaray; PILLAR, Valério De Patta. Cidadania e uso sustentável dos Campos. #livro("2015a") p. 155-166.],
  [VÉLEZ-MARTIN, Eduardo; CHOMENKO, Luiza; MADEIRA, Marcelo; PILLAR, Valério De Patta. Políticas públicas para os Campos. #livro("2015b") p. 167-174.],
)
