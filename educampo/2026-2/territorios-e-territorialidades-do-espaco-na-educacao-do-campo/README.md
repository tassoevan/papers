# Análise das oficinas "Territórios de Vida – cartografia afetiva"

Análise das oficinas de cartografia afetiva realizadas na EMEF São Paulo e na
EEIEF Arasaty (Guaíba/RS), para a disciplina Territórios e Territorialidades do
Espaço na Educação do Campo, de Alexandre da Cruz, Juliane Nunes Hallal Cabral e
Tasso Evangelista Pinto (2026).

O documento segue as convenções de [../../ABNT.md](../../ABNT.md). Este arquivo
registra as decisões próprias dele e o que ainda está em aberto.

## Arquivos

- `analise-oficina.md`: texto original, de onde o código-fonte foi convertido.
- `analise-oficina.typ`: código-fonte.
- `analise-oficina.pdf`: PDF gerado, versionado junto com o código.
- `figuras/`: logotipos do curso e da UFRGS, copiados de
  `../manejo-e-conservacao-de-recursos-naturais/figuras/`, porque o Typst não lê
  arquivos fora da pasta do documento.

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
- Os links das referências perderam o parâmetro `utm_source=chatgpt.com` do
  original.

### Referências

Conferidas em 29 nov. 2026. Alterações em relação ao original:

- **Albán Achinte**: conferido na página do capítulo e na página do livro no
  site da TeseoPress. O título do capítulo usa mesmo "re-existencia" (uma
  resenha na revista ACME o cita como "resistencia", por engano). Os
  organizadores aparecem como "compiladores", daí "(comp.)" em vez de "(org.)".
  O negrito passou do título do capítulo para o título do livro, como pede a NBR
  6023. A editora passou a "Teseo" (Editorial Teseo), já que "TeseoPress" é o
  nome do site; o local, Buenos Aires, vem da linha "Cómo citar" do site, e não
  há páginas. O DOI é o do livro, não o do capítulo, e leva à página do livro.
- **Cabnal**: conferido no PDF do livreto *Feminismos diversos: el feminismo
  comunitario* (ACSUR-Las Segovias, 2010, licença CC BY-NC-SA 3.0), numa cópia
  hospedada em lazarzamora.cl. O título do capítulo segue o cabeçalho dele ("de
  la propuesta de pensamiento"); o sumário omite "la propuesta de". O capítulo
  vai da p. 10 à p. 25. Foram acrescentados o livro, a editora e as páginas. O
  local não está impresso na cópia lida, daí "[S. l.]"; a ACSUR tinha sede em
  Madri, que é o local dado em outras citações, mas isso não foi conferido no
  livro.
- **Cunha e Antonello**: conferidos na página do artigo na revista (OJS da UEL):
  autores, título, volume, número, identificador e48840, ano e DOI. Sem
  alterações.
- **Haesbaert**: a entrada original misturava o título de 2021 com "Rio de
  Janeiro: Bertrand Brasil, 2004" (dados de outro livro do autor, aparentemente
  *O mito da desterritorialização*). Como o título, o texto e a menção "de 2021"
  apontam para *Território e descolonialidade*, a entrada foi refeita com os
  dados dele: subtítulo com "de(s)colonial" e "América Latina" entre aspas,
  Buenos Aires: CLACSO, 2021, conforme a resenha de Cláudio Zanotelli
  (*Geografares*, n. 32, 2021, DOI 10.47456/geo.v1i32.36036) e o registro do
  repositório da CLACSO. O PDF do livro no repositório da CLACSO recusou o
  acesso (HTTP 403), então a folha de rosto não foi lida.
- **Santos, 1996**: São Paulo, Hucitec, 1996, conferido só em fontes
  secundárias (resenha em revista da UFF e artigos que citam o livro). Uma fonte
  cita 1997, provavelmente outra impressão. O subtítulo deixou de ficar em
  negrito, como pede a NBR 6023.
- **Santos, 2024**: conferido no catálogo da Edusp: "7ª edição, impressão de
  2024", 175 páginas, ISBN 978-85-314-0971-4. A 7ª edição é anterior (uma resenha
  a data de 2007); 2024 é o ano da impressão.

## Em aberto

### Citações no texto

- "(_O espaço do cidadão_, 2024)", que citava pelo título, passou a "(Santos,
  2024)", conforme a NBR 10520.
- Haesbaert, Cabnal e Albán Achinte ganharam o ano depois do nome. Cunha ganhou
  "(Cunha; Antonello, 2023)", já que o artigo tem dois autores e o texto cita só
  o primeiro.
- "Alban Achinte" passou a "Albán Achinte", como na referência.
- Milton Santos é citado sem ano em vários pontos (cidadania mutilada,
  localização das pessoas como produto do mercado e do governo, "sentido
  miltoniano" de lugar). Falta indicar de qual obra vem cada ideia.
- Os conceitos de Haesbaert citados (multiterritorialidade, território-rede,
  reterritorialização, re-existência) aparecem também em outros livros dele, como
  *O mito da desterritorialização* (2004). Se algum vier de lá, ele precisa
  entrar nas referências.
- "_Ñande Reko_", "_oguata_" e "_opy_" e as afirmações sobre o território-rede
  Guarani e o acampamento do Petim não têm fonte. Podem vir do trabalho de campo,
  mas convém dizer.

### O que as obras dizem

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
- **Haesbaert e Santos**: as afirmações atribuídas a eles não foram conferidas
  nos livros.

### Dados não conferidos

- As oficinas (datas, número de participantes, idades) e o "território
  compartilhado" vêm do trabalho de campo e do inventário da realidade; não foram
  conferidos.
- O texto inclui Eldorado do Sul no território compartilhado; o título do
  inventário da realidade fala só em Guaíba, Mariana Pimentel e Barra do Ribeiro.
