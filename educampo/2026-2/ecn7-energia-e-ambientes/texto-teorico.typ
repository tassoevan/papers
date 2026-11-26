// Versão avulsa do texto teórico (Apêndice A do roteiro), para entregar aos
// estudantes depois dos ensaios. O texto vem do roteiro, que é a fonte: aqui
// mudam só a página e o quadro "Para saber mais", que traz as referências
// completas, já que os estudantes não têm o roteiro em mãos.

#import "roteiro.typ": autores, texto-teorico, referencias-do-texto

#set document(title: "O Motor Stirling: transformando calor em movimento", author: autores)

#set page(
  paper: "a4",
  margin: (x: 20mm, top: 15mm, bottom: 16mm),
  footer: {
    set text(font: "Inter", size: 7.5pt, fill: rgb("#5b6472"))
    grid(
      columns: (1fr, auto),
      align: (left, right),
      [#autores.slice(0, -1).join(", ") e #autores.last() · Licenciatura em Educação do Campo – UFRGS],
      context counter(page).display(),
    )
  },
)
#set text(lang: "pt", region: "br", hyphenate: false)
// Em português, o hífen se repete no início da linha seguinte quando a quebra
// cai nele; num endereço, isso o alteraria.
#show link: set text(lang: "en")

#texto-teorico(referencias: referencias-do-texto.values())
