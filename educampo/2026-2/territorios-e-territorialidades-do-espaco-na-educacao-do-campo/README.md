# Análise das oficinas "Territórios de Vida – cartografia afetiva"

Análise das oficinas de cartografia afetiva realizadas na EMEF São Paulo e na
EEIEF Arasaty (Guaíba/RS), para a disciplina Territórios e Territorialidades do
Espaço na Educação do Campo, de Alexandre da Cruz, Juliane Nunes Hallal Cabral e
Tasso Evangelista Pinto (2026).

O documento segue as convenções de [../../ABNT.md](../../ABNT.md). Este arquivo
registra as decisões próprias dele e o que ainda está em aberto.

## Arquivos

- `analise-oficina.typ`: código-fonte.
- `analise-oficina.pdf`: PDF gerado, versionado junto com o código.
- `figuras/`: logotipos do curso e da UFRGS, copiados de
  `../manejo-e-conservacao-de-recursos-naturais/figuras/`, porque o Typst não lê
  arquivos fora da pasta do documento, e as fotos das Figuras 1 e 2, com os
  rostos desfocados.
- `fotos/`: fotos originais das oficinas. Ficam fora do repositório (no
  `.gitignore`), porque mostram o rosto de crianças e adolescentes.

Para gerar o PDF, a partir da raiz do repositório:

```sh
mise run pdf educampo/2026-2/territorios-e-territorialidades-do-espaco-na-educacao-do-campo/analise-oficina.typ
```

## Decisões

- A formatação é a do relatório de Manejo e Conservação de Recursos Naturais
  (`../manejo-e-conservacao-de-recursos-naturais/relatorio.typ`), que reproduz o
  "Modelo relatório.docx": A4, margens de 1 polegada, Inter 11pt, espaçamento
  1,25 e logotipos no cabeçalho da primeira página.
- Os títulos não são justificados, ao contrário do relatório de Manejo, porque
  podem ocupar mais de uma linha.
- O título REFERÊNCIAS fica alinhado à esquerda e as referências são separadas
  por 6pt, como no relatório de Manejo, e não centralizado e separadas por uma
  linha em branco, como em [../../ABNT.md](../../ABNT.md).
- O texto foi convertido de um `analise-oficina.md`, que não foi versionado.

### Figuras

- Uma foto de cada escola: `20261029_145455.jpg` (EMEF São Paulo, 29 out. 2026,
  pelo nome do arquivo) e `Arasaty oficina2.jpeg` (EEIEF Arasaty), escolhidas
  por mostrarem o trabalho sobre os mapas com o menor número de rostos.
- Para cumprir o ECA (Lei 8.069/1990, arts. 17 e 18, sobre a preservação da
  imagem e da identidade), os rostos visíveis dos estudantes foram desfocados,
  numa elipse justa ao rosto; os que aparecem de costas, cobertos pelo cabelo
  ou de cabeça baixa ficaram como estão. O rosto de Juliane, colega do grupo
  (Figura 1, de camiseta da UFRGS), não foi desfocado. Os metadados (EXIF, que
  pode conter a localização) foram retirados. A fonte de cada figura diz que os
  rostos foram desfocados.
- As figuras são citadas no texto ("(Figura 1)", "(Figura 2)"), como pede a
  ABNT; essas duas referências foram acrescentadas ao texto dos autores.

### Citações no texto

- "(_O espaço do cidadão_, 2024)", que citava pelo título, passou a "(Santos,
  2024)", conforme a NBR 10520.
- Haesbaert, Cabnal e Albán Achinte ganharam o ano depois do nome. Cunha ganhou
  "(Cunha; Antonello, 2023)", já que o artigo tem dois autores e o texto cita só
  o primeiro.
- "Alban Achinte" passou a "Albán Achinte", como na referência.
- "Cidadania mutilada" passou a citar "As cidadanias mutiladas" (Santos, 1997),
  referência indicada pelos autores; a redução do cidadão a consumidor continua
  com (Santos, 2024).
- A localização das pessoas como "produto de uma combinação entre forças de
  mercado e decisões de governo" passou a citar (Santos, 2024), de *O espaço do
  cidadão*, que os autores indicaram na 1ª edição (Nobel, 1987). A frase repete
  a do livro, mas, por decisão dos autores, fica como citação indireta, sem aspas
  nem página. A frase não foi conferida no livro.
- "_Ñande Reko_" passou a citar (Noelli _et al._, 2019), artigo indicado pelos
  autores; com quatro ou mais autores, a NBR 10520 permite "et al.". O artigo
  grafa "ñande reko", em minúsculas; o texto mantém "Ñande Reko".
- "Território-rede" passou a citar (Haesbaert, 2004), livro indicado pelos
  autores.
- A origem da comunidade no acampamento do Petim foi dada pelo cacique da
  aldeia. Pela NBR 10520, fica "(informação verbal)" no texto, com os dados numa
  nota de rodapé. As notas seguem [../../ABNT.md](../../ABNT.md) (10pt, filete
  de 5 cm), com a mesma regra do roteiro de ECN7.
  O nome do cacique (Leandro da Silva Gomes) e a data da conversa (7 out. 2026)
  foram informados pelos autores.

### Referências

Conferidas em 29 nov. 2026. Alterações em relação ao original:

- Conforme a NBR 6023:2018, conferida numa cópia da norma (seção 8.4.4 e
  exemplos), "[_S. l._]" (itálico só dentro dos colchetes), "_In_:" e "_et al._"
  ficam em itálico. O relatório de Manejo usa as três formas sem itálico. Não
  foi conferido se a edição de 2025 da norma mudou isso.

- **Albán Achinte**: conferido na página do capítulo e na página do livro no
  site da TeseoPress. O título do capítulo usa mesmo "re-existencia" (uma
  resenha na revista ACME o cita como "resistencia", por engano). Os
  organizadores aparecem como "compiladores", daí "(comp.)" em vez de "(org.)".
  O negrito passou do título do capítulo para o título do livro, como pede a NBR
  6023. A editora passou a "Teseo" (Editorial Teseo), já que "TeseoPress" é o
  nome do site; o local, Buenos Aires, vem da linha "Cómo citar" do site, e não
  há páginas. O DOI, o endereço e a data de acesso foram retirados, por decisão
  dos autores (o DOI era o do livro, não o do capítulo).
- **Cabnal**: conferido no PDF do livreto *Feminismos diversos: el feminismo
  comunitario* (ACSUR-Las Segovias, 2010, licença CC BY-NC-SA 3.0), numa cópia
  hospedada em lazarzamora.cl. O título do capítulo segue o cabeçalho dele ("de
  la propuesta de pensamiento"); o sumário omite "la propuesta de". O capítulo
  vai da p. 10 à p. 25. Foram acrescentados o livro, a editora e as páginas. O
  local não está impresso na cópia lida, daí "[S. l.]"; a ACSUR tinha sede em
  Madri, que é o local dado em outras citações, mas isso não foi conferido no
  livro.
- **Cunha e Antonello**: conferidos na página do artigo na revista (OJS da UEL):
  autores, título, volume, número, identificador e48840, ano e DOI. O endereço
  do DOI ("Disponível em:") foi retirado, por decisão dos autores; assim, a
  entrada não precisa de data de acesso.
- **Haesbaert**: a entrada original misturava o título de 2021 com "Rio de
  Janeiro: Bertrand Brasil, 2004" (dados de outro livro do autor, aparentemente
  *O mito da desterritorialização*). Como o título, o texto e a menção "de 2021"
  apontam para *Território e descolonialidade*, a entrada foi refeita com os
  dados dele: subtítulo com "de(s)colonial" e "América Latina" entre aspas,
  Buenos Aires: CLACSO, 2021, conforme a resenha de Cláudio Zanotelli
  (*Geografares*, n. 32, 2021, DOI 10.47456/geo.v1i32.36036) e o registro do
  repositório da CLACSO. O PDF do livro no repositório da CLACSO recusou o
  acesso (HTTP 403), então a folha de rosto não foi lida.
- **Haesbaert, 2004**: acrescentada a pedido dos autores. Rio de Janeiro:
  Bertrand Brasil, 2004, conferido só em fontes secundárias (artigos e resenhas
  que citam o livro; uma resenha cita a 6ª edição, de 2011, com 396 p.). As
  resenhas e um resumo do próprio autor confirmam que o livro trata dos
  "territórios-rede"; o livro não foi lido.
- **Noelli et al., 2019**: acrescentada a pedido dos autores. Conferida no PDF
  do artigo, na revista: cinco autores (Francisco Silva Noelli, Giovana Cadorin
  Votre, Marcos César Pereira Santos, Diego Dias Pavei e Juliano Bitencourt
  Campos), título com "Guaraní" (como na folha de rosto; o cabeçalho das páginas
  traz "Guarani"), v. 11, n. 1, p. 13-45, julho de 2019. Sem DOI, como nas
  demais referências.
- **Santos, 1996**: São Paulo, Hucitec, 1996, conferido só em fontes
  secundárias (resenha em revista da UFF e artigos que citam o livro). Uma fonte
  cita 1997, provavelmente outra impressão. O subtítulo deixou de ficar em
  negrito, como pede a NBR 6023.
- **Santos, 1997**: acrescentada a pedido dos autores, que a deram como
  "1996/1997". O registro da Library of Congress (LCCN 97832212, via Open
  Library) dá São Paulo: IMESP, 1997, 168 p., com os textos do Simpósio "O
  Preconceito", realizado em 1996; daí 1997. O sumário de uma cópia digitalizada
  (site de Renato Dagnino, UFRGS, só o resultado de busca, pois o PDF recusou o
  acesso) põe o capítulo na p. 133 e Júlio Lerner como editor; a p. 143 final
  não foi conferida.
- **Santos, 2024**: conferido no catálogo da Edusp: "7ª edição, impressão de
  2024", 175 páginas, ISBN 978-85-314-0971-4. A 7ª edição é anterior (uma resenha
  a data de 2007); 2024 é o ano da impressão.

## Em aberto

### Citações no texto

- Milton Santos é citado sem ano em vários pontos (vazio do Estado e comércio
  como lugar de encontro, na linha 153; "sentido miltoniano" de lugar). Falta
  indicar de qual obra vem cada ideia.
- "_oguata_" e "_opy_" não têm fonte. Podem vir do trabalho de campo, mas
  convém dizer.

### Referências

- Sem o endereço, a referência de Albán Achinte não permite localizar o
  capítulo, que só existe em e-book e não tem páginas. Se o endereço voltar, a
  data de acesso também precisa voltar.
- Se Cabnal e Haesbaert foram lidos online (o PDF do livreto e o do repositório
  da CLACSO), a NBR 6023 pede "Disponível em:" e "Acesso em:" nas duas.
- O livro de Haesbaert pode ter uma coedição em Niterói (Programa de
  Pós-Graduação em Geografia da UFF), citada num resumo de busca, mas não
  conferida.

### O que as obras dizem

- **Noelli et al.**: o artigo traduz o ñande reko como "nosso modo de ser" (p.
  17, citando Melià, Grünberg e Grünberg, 2008) e o liga à territorialidade e
  aos assentamentos Guarani, o que sustenta o uso no texto. Lida a p. 17; o
  restante do artigo, não.
- **Cabnal**: o livreto confirma a ideia do corpo como "primer territorio" e a
  "recuperación y defensa de nuestro territorio cuerpo-tierra" (seção 2.6). O
  texto fala em "corpo-território"; Cabnal escreve "territorio cuerpo-tierra".
- **Albán Achinte**: o capítulo usa "re-existencia" em contraste com
  "resistencia", como diz o texto. Só a página do capítulo foi lida, e em parte.
- **Cunha e Antonello**: só o resumo foi lido. Ele fala em mapas afetivos como
  forma de sistematizar dados qualitativos para a gestão de serviços de
  assistência social, o que aproxima a ideia de "aproximar a realidade dos dados
  quantitativos produzidos e utilizados pela gestão pública". Não foi conferido
  se o artigo diz que "a percepção sobre um mesmo espaço não é uniforme".
- **Santos, 1997**: o capítulo não foi lido; só o início dele, num resumo de
  busca, fala em "cidadanias mutiladas" no trabalho e no acesso a oportunidades.
  Não foi conferido se ele define a cidadania mutilada como direitos garantidos
  por lei e negados na prática, como diz o texto.
- **Haesbaert**: o livro não foi lido (o PDF da CLACSO recusou o acesso). A
  resenha de Zanotelli transcreve um trecho da introdução (p. 26-27) que cita
  "o entendimento dos processos de des-re-territorialização dentro da
  multiplicidade que nos permite falar de multi-, inter- ou transterritorialidade
  (como reivindicam os indígenas guarani), esse ir e vir entre territórios que
  pode revelar uma prática descolonial 'antropofágica' de r-existir pela própria
  capacidade de trânsito entre múltiplos territórios". Isso sustenta, no livro de
  2021, a multiterritorialidade, a des-re-territorialização (reterritorialização),
  a r-existência e a leitura do trânsito Guarani entre territórios. A resenha
  também cita a "proposição do território como espaço de vida ou de
  r-existência". Haesbaert grafa "r-existência"; o texto usa "re-existência", a
  grafia de Albán Achinte. "Território-rede" não aparece no que foi lido sobre
  o livro de 2021; por isso, cita *O mito da desterritorialização* (2004).
- **Santos**: as afirmações atribuídas a ele não foram conferidas nos livros.

### Figuras

- A fonte das fotos é "Os autores (2026)"; falta confirmar quem as tirou e, se
  for o caso, a data da oficina na EEIEF Arasaty.
- O uso de imagem de crianças e adolescentes, mesmo com o rosto desfocado, pode
  exigir autorização dos responsáveis ou da escola; isso não foi verificado.

### Dados não conferidos

- As oficinas (datas, número de participantes, idades) e o "território
  compartilhado" vêm do trabalho de campo e do inventário da realidade; não foram
  conferidos.
- O texto inclui Eldorado do Sul no território compartilhado; o título do
  inventário da realidade fala só em Guaíba, Mariana Pimentel e Barra do Ribeiro.
