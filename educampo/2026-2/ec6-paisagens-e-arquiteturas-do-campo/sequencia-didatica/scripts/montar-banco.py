# Monta o banco de imagens de apoio ao professor (banco-de-imagens.typ):
# lê a lista abaixo, tira autor, ano, licença e página do Commons de
# figuras/candidatas/creditos.tsv, grava figuras/banco/imagens.csv e uma cópia
# reduzida de cada imagem em figuras/banco/ (lado maior de 1200 px), para o
# PDF. Os originais ficam em figuras/candidatas/; `na_pasta` é o nome de cada
# original na pasta que acompanha o banco.
# Uso: python3 -I scripts/montar-banco.py
import csv, re, unicodedata
from pathlib import Path
from PIL import Image

FIGURAS = Path(__file__).resolve().parent.parent / "figuras"
PASTA = FIGURAS / "banco"
CANDIDATAS = FIGURAS / "candidatas"

# Ficaram de fora: 01 (mapa do IBGE, licença incerta; o caderno tem mapas
# próprios), 18 (placa de estrada com o desenho do gato-do-mato-grande), 25
# (o "bugio-preto" não parece um bugio) e 52 (exsicata do açoita-cavalo).
# Cada linha: número em candidatas/, tema, nome, local, observação.
IMAGENS = [
    ("02", "Mapas", "Biomas do Brasil", "", "Legenda em inglês."),
    ("03", "Mapas", "Uso da terra no RS em 2024", "Rio Grande do Sul", "Último quadro de uma animação de 1985 a 2024, com dados do MapBiomas (Coleção 10); a imagem não traz a legenda das cores."),
    ("04", "Paisagens do Pampa", "Paisagem do Pampa", "RS", ""),
    ("05", "Paisagens do Pampa", "Coxilhas com campos e matas", "Morro Redondo (RS)", ""),
    ("06", "Paisagens do Pampa", "Campo nativo", "APA do Ibirapuitã (RS)", ""),
    ("07", "Paisagens do Pampa", "Cerro de Palomas", "Santana do Livramento (RS)", ""),
    ("08", "Paisagens do Pampa", "Rio Gravataí no Banhado Grande", "APA do Banhado Grande (RS)", ""),
    ("09", "Paisagens do Pampa", "Butiazal", "Rocha (Uruguai)", ""),
    ("10", "Paisagens da região e da Mata Atlântica", "Entrada do Guaíba, entre Barra do Ribeiro e Viamão", "Parque Estadual de Itapuã (RS)", ""),
    ("11", "Paisagens da região e da Mata Atlântica", "Vista do morro do Pontal de Itapuã", "Parque Estadual de Itapuã, Viamão (RS)", ""),
    ("12", "Paisagens da região e da Mata Atlântica", "Campo e mata", "RS", "A descrição do arquivo fala em \"encontro de dois biomas\"; as coordenadas apontam para o Vale dos Sinos (não conferido)."),
    ("13", "Paisagens da região e da Mata Atlântica", "Bromélia e barba-de-velho, epífitas", "local não informado", ""),
    ("14", "Paisagens da região e da Mata Atlântica", "Epífitas sobre o tronco de uma árvore", "Serra dos Órgãos (RJ)", ""),
    ("15", "Paisagens da região e da Mata Atlântica", "Araucária", "FLONA de São Francisco de Paula (RS)", ""),
    ("16", "Fauna do Pampa", "graxaim", "RS", ""),
    ("17", "Fauna do Pampa", "capivara", "Banhado do Taim (RS)", ""),
    ("19", "Fauna do Pampa", "joão-de-barro no ninho", "Colonia (Uruguai)", ""),
    ("20", "Fauna do Pampa", "veado-campeiro", "Rocha (Uruguai)", ""),
    ("21", "Fauna do Pampa", "tatu-galinha", "Uruguai", ""),
    ("22", "Fauna do Pampa", "zorrilho", "Uruguai", "Foto noturna, escura."),
    ("23", "Fauna do Pampa", "teiú", "Treinta y Tres (Uruguai)", ""),
    ("24", "Fauna do Pampa", "bugio-ruivo", "Passo do Verde", "A descrição não diz o município."),
    ("26", "Fauna do Pampa", "ema", "Pantanal", ""),
    ("27", "Fauna do Pampa", "seriema", "Paraíba", ""),
    ("28", "Fauna do Pampa", "quero-quero", "Pantanal", ""),
    ("29", "Fauna do Pampa", "carcará", "Pantanal", ""),
    ("30", "Fauna do Pampa", "gambá-de-orelha-branca", "Uruguai", ""),
    ("31", "Fauna do Pampa", "onça-parda", "Chile", ""),
    ("32", "Fauna da Mata Atlântica", "tucano-de-bico-verde", "Santa Maria (RS)", ""),
    ("33", "Fauna da Mata Atlântica", "quati", "Uruguai", ""),
    ("34", "Fauna da Mata Atlântica", "jaguatirica", "Parque Estadual do Rio Doce (MG)", "Armadilha fotográfica, pouco nítida."),
    ("35", "Fauna da Mata Atlântica", "araponga", "local não informado", ""),
    ("36", "Fauna da Mata Atlântica", "jacutinga", "Argentina", ""),
    ("37", "Flora do Pampa", "espinilho", "Parque Estadual do Espinilho (RS)", ""),
    ("38", "Flora do Pampa", "gravatá (caraguatá)", "Bagé (RS)", ""),
    ("39", "Flora do Pampa", "pega-pega", "Bagé (RS)", ""),
    ("40", "Flora do Pampa", "maria-mole", "entre São Miguel e São Borja (RS)", ""),
    ("41", "Flora do Pampa", "tuna", "RS", ""),
    ("42", "Flora do Pampa", "carqueja", "Rivera (Uruguai)", ""),
    ("43", "Flora do Pampa", "chirca", "Soriano (Uruguai)", ""),
    ("44", "Flora do Pampa", "trevo nativo", "Uruguai", "Montagem de várias fotos."),
    ("45", "Flora do Pampa", "butiá", "Rocha (Uruguai)", ""),
    ("46", "Flora do Pampa", "corticeira", "Buenos Aires (Argentina)", ""),
    ("47", "Flora do Pampa", "capim-limão", "Soriano (Uruguai)", "Montagem; a espécie (Elionurus muticus) foi escolhida sem conferir qual o texto quer."),
    ("48", "Árvores da região", "guajuvira", "Bagé (RS)", ""),
    ("49", "Árvores da região", "araçá", "Bagé (RS)", ""),
    ("50", "Árvores da região", "ipê-roxo", "Bagé (RS)", ""),
    ("51", "Árvores da região", "figueira", "Imigrante (RS)", ""),
    ("53", "Árvores da região", "camboatá-vermelho", "Rivera (Uruguai)", ""),
    ("54", "Árvores da região", "camboatá-branco", "Uruguai", ""),
    ("55", "Árvores da região", "sucará", "Artigas (Uruguai)", "Montagem de várias fotos."),
    ("56", "Árvores da região", "cambará", "Tacuarembó (Uruguai)", ""),
    ("57", "Árvores da região", "caúna (Ilex dumosa)", "Rivera (Uruguai)", ""),
    ("58", "Árvores da região", "caúna (Ilex dumosa), frutos", "Rivera (Uruguai)", ""),
    ("59", "Árvores da região", "caúna (Ilex theezans)", "Santa Catarina", ""),
    ("60", "Ameaças", "lebre-europeia", "Uruguai", ""),
    ("61", "Ameaças", "lavoura de soja", "RS", ""),
    ("62", "Ameaças", "eucaliptos na paisagem", "região de Santa Maria (RS)", ""),
    ("63", "Ameaças", "caça ao javali", "sul do Brasil", "O javali não aparece na foto."),
]

creditos = {}
with open(CANDIDATAS / "creditos.tsv", encoding="utf-8") as f:
    for linha in csv.DictReader(f, delimiter="\t"):
        creditos[linha["arquivo"][:2]] = linha


def credito(texto):
    # "Autor (ano), licença, via Wikimedia Commons…"
    m = re.match(r"(.+?) \(([^)]+)\)(?:, com dados [^,]+?\([^)]*\))?, (CC0|CC BY[^,]*|domínio público)", texto)
    assert m, texto
    return m.group(1), m.group(2), m.group(3)


def slug(texto):
    t = unicodedata.normalize("NFKD", texto).encode("ascii", "ignore").decode().lower()
    return re.sub(r"[^a-z0-9]+", "-", t).strip("-")


def reduz(origem, destino):
    im = Image.open(origem)
    if getattr(im, "n_frames", 1) > 1:
        im.seek(im.n_frames - 1)
    if im.mode in ("RGBA", "LA", "P"):
        im = im.convert("RGBA")
        fundo = Image.new("RGB", im.size, "white")
        fundo.paste(im, mask=im.split()[-1])
        im = fundo
    im = im.convert("RGB")
    im.thumbnail((1200, 1200))
    im.save(destino, "JPEG", quality=82, optimize=True)


linhas = []
for num, tema, nome, local, obs in IMAGENS:
    c = creditos[num]
    original = next(CANDIDATAS.glob(num + "-*"))
    autor, ano, licenca = credito(c["crédito"])
    arquivo = slug(nome) + ".jpg"
    assert not (PASTA / arquivo).exists() or arquivo not in [l["arquivo"] for l in linhas], arquivo
    reduz(original, PASTA / arquivo)
    linhas.append(dict(arquivo=arquivo, original="candidatas/" + original.name,
                       na_pasta=slug(nome) + original.suffix.lower(), tema=tema, nome=nome,
                       local=local, autor=autor, ano=ano, licenca=licenca,
                       pagina=c["página no Commons"], observacao=obs))

with open(PASTA / "imagens.csv", "w", encoding="utf-8", newline="") as f:
    w = csv.DictWriter(f, fieldnames=list(linhas[0]))
    w.writeheader()
    w.writerows(linhas)
print(len(linhas), "imagens")
