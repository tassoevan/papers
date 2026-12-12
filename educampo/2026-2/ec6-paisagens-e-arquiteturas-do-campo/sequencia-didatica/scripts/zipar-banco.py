# Recria banco-de-imagens.zip, o pacote que acompanha banco-de-imagens.pdf:
# os originais em resolução cheia de figuras/candidatas/, com os nomes dados
# em "Arquivo:" no PDF (coluna `na_pasta` de imagens.csv), os mapas do
# caderno (figuras/mapas/) e a lista de créditos imagens.csv.
# O zip não vai para o repositório (.gitignore). Uso, de qualquer pasta:
#   python3 -I scripts/zipar-banco.py
import csv, io, zipfile
from pathlib import Path

FIGURAS = Path(__file__).resolve().parent.parent / "figuras"
BANCO = FIGURAS / "banco"
SAIDA = FIGURAS.parent / "banco-de-imagens.zip"
PASTA = "banco-de-imagens/"
MAPAS = [
    ("biomas-brasil.svg", "Biomas do Brasil"),
    ("biomas-rs.svg", "Biomas do Rio Grande do Sul"),
]

with open(BANCO / "imagens.csv", encoding="utf-8") as f:
    imagens = list(csv.DictReader(f))

campos = ["tema", "nome", "local", "autor", "ano", "licenca", "pagina", "observacao"]
lista = io.StringIO()
w = csv.writer(lista)
w.writerow(["arquivo", *campos])
for i in imagens:
    w.writerow([i["na_pasta"], *(i[c] for c in campos)])
for arquivo, nome in MAPAS:
    w.writerow([arquivo, "Mapas", nome, "", "Elaborado pelos autores com dados do IBGE", "2026", "", "", ""])

# As imagens já são comprimidas: guardadas sem nova compressão.
with zipfile.ZipFile(SAIDA, "w", zipfile.ZIP_STORED) as z:
    for i in imagens:
        z.write(FIGURAS / i["original"], PASTA + i["na_pasta"])
    for arquivo, _ in MAPAS:
        z.write(FIGURAS / "mapas" / arquivo, PASTA + arquivo)
    z.writestr(PASTA + "imagens.csv", lista.getvalue())

print(f"{SAIDA}: {len(imagens) + len(MAPAS) + 1} arquivos")
