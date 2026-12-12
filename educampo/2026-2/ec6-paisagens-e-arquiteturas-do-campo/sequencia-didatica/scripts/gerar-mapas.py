# Gera os mapas dos biomas (SVG), o do Brasil e o do RS com os quatro
# municípios do território, a partir dos dados do IBGE:
# - biomas: "Biomas e Sistema Costeiro-Marinho do Brasil" 1:250 000, base
#   de 2019 (Biomas_250mil.zip, em
#   geoftp.ibge.gov.br/informacoes_ambientais/estudos_ambientais/biomas/vetores/),
#   a mesma das referências do caderno (ibge2019, _comum.typ);
# - limites: API de malhas do IBGE (servicodados.ibge.gov.br/api/v3/malhas),
#   em GeoJSON: UFs do Brasil (qualidade mínima), o RS (intermediária), os
#   seus municípios (mínima) e os quatro do território (máxima).
# Precisa de pyshp e shapely. Uso:
#   python3 -I scripts/gerar-mapas.py <pasta do shapefile> <pasta das malhas>
# A pasta das malhas tem uf.json, rs.json, rs-mun.json e <código>.json de
# cada um dos quatro municípios.
import json, math, sys
from pathlib import Path
import shapefile
from shapely.geometry import shape, mapping
from shapely.ops import unary_union

shp_dir, malhas = Path(sys.argv[1]), Path(sys.argv[2])
saida = Path(__file__).resolve().parent.parent / "figuras" / "mapas"

CORES = {
    "Amazônia": "#9bb88a", "Caatinga": "#e3cf9f", "Cerrado": "#cdb98a",
    "Mata Atlântica": "#5f7f34", "Pampa": "#d2a63c", "Pantanal": "#a9c4cf",
}
MUNICIPIOS = {"4309308": "Guaíba", "4306767": "Eldorado do Sul",
              "4311981": "Mariana Pimentel", "4301909": "Barra do Ribeiro"}

r = shapefile.Reader(str(next(shp_dir.glob("*.shp"))))
campo = "Bioma" if "Bioma" in [f.name for f in r.fields] else "NM_BIOMA"
biomas = {rec[campo]: shape(s.__geo_interface__) for s, rec in zip(r.shapes(), r.records())}

def carrega(nome):
    fc = json.loads((malhas / nome).read_text())
    return [(f.get("properties", {}), shape(f["geometry"])) for f in fc["features"]]

class Proj:
    def __init__(self, geom, largura, margem_direita=0):
        x0, y0, x1, y1 = geom.bounds
        self.k = math.cos(math.radians((y0 + y1) / 2))
        self.x0, self.y1 = x0, y1
        self.esc = largura / ((x1 - x0) * self.k)
        self.w, self.h = largura + margem_direita, (y1 - y0) * self.esc
    def p(self, x, y):
        return (x - self.x0) * self.k * self.esc, (self.y1 - y) * self.esc

def caminho(geom, pr):
    partes = []
    polys = getattr(geom, "geoms", [geom])
    for pol in polys:
        if pol.geom_type != "Polygon" or pol.is_empty:
            continue
        for anel in [pol.exterior, *pol.interiors]:
            pts = [pr.p(x, y) for x, y in anel.coords]
            partes.append("M" + " L".join(f"{x:.1f},{y:.1f}" for x, y in pts) + " Z")
    return " ".join(partes)

def svg(pr, corpo):
    return (f'<svg xmlns="http://www.w3.org/2000/svg" width="{pr.w:.0f}" height="{pr.h:.0f}" '
            f'viewBox="0 0 {pr.w:.1f} {pr.h:.1f}">\n{corpo}</svg>\n')

def rotulo(x, y, texto, tam, peso="normal", ancora="middle"):
    return (f'<text x="{x:.1f}" y="{y:.1f}" font-family="Carlito" font-size="{tam}" font-weight="{peso}" '
            f'text-anchor="{ancora}" fill="#2e2a24" stroke="white" stroke-width="{tam / 4:.1f}" '
            f'paint-order="stroke" stroke-linejoin="round">{texto}</text>\n')

ufs = carrega("uf.json")
brasil = unary_union([g for _, g in ufs])
rs = unary_union([g for _, g in carrega("rs.json")])
territorio = unary_union([unary_union([g for _, g in carrega(c + ".json")]) for c in MUNICIPIOS])
CINZA = "#e4ded1"
POS_BRASIL = {"Mata Atlântica": (-49.5, -24.8), "Pampa": (-54.5, -30.3), "Pantanal": (-57.0, -18.5),
              "Amazônia": (-62.0, -5.0), "Cerrado": (-48.0, -13.0), "Caatinga": (-40.0, -8.0)}


def mapa_brasil(arquivo, destaque=None, tam=30):
    """Biomas do Brasil com o RS contornado. Com `destaque`, só esses biomas
    têm cor e rótulo; os outros ficam em cinza."""
    pr = Proj(brasil, 600)
    corpo = ""
    for nome, g in biomas.items():
        cor = CORES[nome] if destaque is None or nome in destaque else CINZA
        corpo += f'<path d="{caminho(g.simplify(0.05), pr)}" fill="{cor}" stroke="none"/>\n'
    for _, g in ufs:
        corpo += f'<path d="{caminho(g.simplify(0.05), pr)}" fill="none" stroke="white" stroke-width="0.6" stroke-opacity="0.8"/>\n'
    corpo += f'<path d="{caminho(rs.simplify(0.01), pr)}" fill="none" stroke="#2e2a24" stroke-width="1.8"/>\n'
    for nome, pos in POS_BRASIL.items():
        if destaque is None or nome in destaque:
            x, y = pr.p(*pos)
            corpo += rotulo(x, y, nome, tam, "bold")
    (saida / arquivo).write_text(svg(pr, corpo))


def mapa_rs(arquivo, linhas, tam_rotulo=25, tam_bioma=36, margem=300):
    """Biomas do RS com os municípios e os quatro do território em destaque,
    apontados por um rótulo de uma ou mais `linhas`."""
    pr = Proj(rs, 600, margem_direita=margem)
    corpo = ""
    for nome in ("Pampa", "Mata Atlântica"):
        g = biomas[nome].intersection(rs)
        corpo += f'<path d="{caminho(g.simplify(0.005), pr)}" fill="{CORES[nome]}" fill-opacity="0.85" stroke="none"/>\n'
    for _, g in carrega("rs-mun.json"):
        corpo += f'<path d="{caminho(g.simplify(0.005), pr)}" fill="none" stroke="white" stroke-width="0.35" stroke-opacity="0.7"/>\n'
    corpo += f'<path d="{caminho(rs.simplify(0.002), pr)}" fill="none" stroke="#2e2a24" stroke-width="1.2"/>\n'
    corpo += f'<path d="{caminho(territorio, pr)}" fill="#b0522b" fill-opacity="0.85" stroke="#2e2a24" stroke-width="0.8"/>\n'
    cx, cy = pr.p(territorio.centroid.x, territorio.centroid.y)
    lx, ly = pr.p(-49.6, -30.9)
    corpo += f'<line x1="{cx + 14:.1f}" y1="{cy + 10:.1f}" x2="{lx - 4:.1f}" y2="{ly - tam_rotulo / 2:.1f}" stroke="#2e2a24" stroke-width="0.8"/>\n'
    for k, linha in enumerate(linhas):
        corpo += rotulo(lx, ly + k * tam_rotulo * 1.16, linha, tam_rotulo, "bold", "start")
    for nome, pos in {"Pampa": (-55.0, -30.8), "Mata Atlântica": (-52.2, -28.3)}.items():
        x, y = pr.p(*pos)
        corpo += rotulo(x, y, nome, tam_bioma, "bold")
    (saida / arquivo).write_text(svg(pr, corpo))


# Caderno do professor e banco de imagens.
mapa_brasil("biomas-brasil.svg")
mapa_rs("biomas-rs.svg", ["Guaíba, Eldorado do Sul,", "Mariana Pimentel e", "Barra do Ribeiro"])
# Fichas do aluno, em tamanho menor: rótulos maiores e só o que o texto usa.
mapa_brasil("aluno-mata-atlantica.svg", destaque=("Mata Atlântica", "Pampa"), tam=40)
mapa_rs("aluno-rs.svg", ["Nossa", "região"], tam_rotulo=44, tam_bioma=52, margem=190)

print("ok")
