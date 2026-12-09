# Seminário: Os Campos do Sul, capítulos 13, 16 e 17

Seminário de cerca de 20 minutos para Educação em Ciências da Natureza 6 –
Paisagens e arquiteturas do campo, apresentado por Tasso Evangelista Pinto e
Indiara Ribeiro da Silva. Sintetiza, um de cada vez e na ordem do livro, três
capítulos da Parte 2 de *Os Campos do Sul* (Pillar; Lange, 2015):

- 13 – Espécies exóticas invasoras (Guido; Guadagnin), p. 133–140;
- 16 – Cidadania e uso sustentável dos Campos (Vélez-Martin et al.), p. 155–166;
- 17 – Políticas públicas para os Campos (Vélez-Martin et al.), p. 167–174.

## Arquivos

- `apresentacao.typ`: os 23 slides.
- `notas-de-apresentacao.typ`: fala sugerida e tempo de cada slide (total de
  19:15), com blocos "Se perguntarem".
- `_comum.typ`: título, apresentadores, paleta, capítulos e referências, usados
  pelos dois.
- `figuras/`: fotos extraídas do PDF do livro.
- `Os Campos do Sul.pdf`: o livro, fonte de tudo.

## Decisões

- **Visual.** Segue o do livro: títulos em maiúsculas numa sem serifa
  humanista, páginas brancas, fotos sangradas, legenda com uma câmera antes do
  nome do fotógrafo, abertura de capítulo com um círculo colorido e capa com
  foto em cima e faixa de quadrados coloridos no pé. O livro usa Corbel e Meta
  Serif, que são proprietárias; aqui entram Carlito (da mesma família de fontes
  do ClearType que a Corbel) e Caladea, já em `fonts/`.
- **Cores.** O livro dá a cada capítulo uma cor viva (magenta, azul, ciano).
  Aqui, a pedido, a paleta é terrosa: terracota para o cap. 13, verde-campo para
  o 16, azul-céu para o 17 e amarelo-palha nos destaques.
- **Fotos.** Todas são do livro, sem alteração além do recorte, com o nome do
  fotógrafo como no livro. As aberturas em página dupla (Campos de Cima da
  Serra, Final de lida, barba-de-bode) foram reunidas numa só imagem. O livro tem
  licença CC BY-NC-ND 4.0. As fotos do livro têm baixa resolução (cerca de 1100
  pixels as de página inteira e 390 as pequenas); as pequenas aparecem na
  proporção original, para não ficarem borradas.
- **Páginas dos capítulos.** As das referências vão do início de cada capítulo,
  segundo o sumário, até a página anterior ao seguinte, incluindo as fotos de
  abertura.
- **Citações.** Os capítulos 16 e 17 têm o mesmo primeiro autor e o mesmo ano;
  com "et al.", as citações se confundiriam, por isso levam 2015a e 2015b.
- **Divisão das falas.** As notas sugerem uma, que mantém cada capítulo com uma
  só pessoa (slides 01–08 e 21–23; slides 09–20), mas a decisão é da dupla.

## Pontos em aberto

- **Origem do cervo chital.** O cap. 13 (p. 137) diz que o *Axis axis* é
  "originário do Leste da Eurásia". As fontes de referência sobre a espécie
  (Mammal Diversity Database, IUCN) situam a área nativa no subcontinente
  indiano (Índia, Nepal, Butão, Bangladesh, Sri Lanka). O slide 07 não traz a
  origem do chital; a nota do slide explica a divergência.
- **REVIS Campos de Palmas.** A legenda da p. 170 o situa no RS; o texto do
  cap. 17 (p. 169), no PR. Fica em Palmas e General Carneiro, PR (decreto de 3
  de abril de 2006); o slide 16 usa PR.
- **Nome do alecrim-do-campo.** A página de créditos do livro (p. 4) escreve
  *Vernonanthura nudilflora*; a capa da apresentação usa a grafia do nome
  científico, *Vernonanthura nudiflora*.
- **Dados de 2015.** Os capítulos descrevem leis, decretos, projetos e números
  de 2015 (por exemplo, o Decreto nº 51.882/2014 do ICP e os projetos da Rede
  Campos Sulinos). Não se conferiu se continuam em vigor ou atualizados; as
  notas dizem isso no slide 18.
- **Nome da disciplina.** Tomado de `educampo/inventario-da-realidade/README.md`
  ("Educação em Ciências da Natureza 6 - Paisagens e arquiteturas do campo");
  não foi conferido no sistema da UFRGS.
- **O PDF do livro** (10 MB) está na pasta, mas não foi versionado; decidir se
  entra no repositório ou num `.gitignore`.
