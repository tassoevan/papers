# Recorta e reduz as fotos de figuras/candidatas/ para o caderno, nesta pasta.
# Uso: python3 -I scripts/recortar-fotos.py
#
# Cada linha: nome do arquivo gerado, prefixo do arquivo em candidatas/,
# formato (largura:altura), centro do recorte (x, y, em fração da foto) e
# tamanho do recorte (fração do maior recorte possível nesse formato).
import glob, os
from PIL import Image

RECORTES = [
    # faixas e fotos grandes
    ("campo-ibirapuita", "06", (170, 52), 0.5, 0.42, 1.0),
    ("itapua", "11", (170, 62), 0.5, 0.6, 1.0),
    ("guaiba", "10", (170, 52), 0.5, 0.55, 1.0),
    ("coxilhas", "05", (83, 55), 0.5, 0.5, 1.0),
    ("banhado", "08", (83, 55), 0.62, 0.55, 0.85),
    ("epifitas", "14", (56, 80), 0.5, 0.5, 1.0),
    # fotos redondas
    ("ema", "26", (1, 1), 0.5, 0.5, 0.8),
    ("seriema", "27", (1, 1), 0.5, 0.45, 0.85),
    ("quero-quero", "28", (1, 1), 0.45, 0.45, 0.85),
    ("joao-de-barro", "19", (1, 1), 0.5, 0.38, 0.6),
    ("tatu", "21", (1, 1), 0.45, 0.5, 0.85),
    ("veado-campeiro", "20", (1, 1), 0.5, 0.5, 0.85),
    ("graxaim", "16", (1, 1), 0.55, 0.5, 0.95),
    ("capivara", "17", (1, 1), 0.5, 0.5, 1.0),
    ("bugio-ruivo", "24", (1, 1), 0.53, 0.45, 0.7),
    ("onca-parda", "31", (1, 1), 0.5, 0.55, 0.8),
    ("carcara", "29", (1, 1), 0.5, 0.3, 0.7),
    ("teiu", "23", (1, 1), 0.35, 0.4, 0.85),
    ("corticeira", "46", (1, 1), 0.55, 0.45, 0.9),
    ("butia", "45", (1, 1), 0.3, 0.5, 1.0),
    ("maria-mole", "40", (1, 1), 0.5, 0.6, 0.8),
    ("gravata", "38", (1, 1), 0.5, 0.45, 0.75),
    ("tuna", "41", (1, 1), 0.48, 0.45, 0.75),
    ("trevo", "44", (1, 1), 0.27, 0.5, 0.6),
    ("araucaria", "15", (1, 1), 0.5, 0.4, 1.0),
    ("bromelia", "13", (1, 1), 0.55, 0.45, 0.85),
    ("ipe-roxo", "50", (1, 1), 0.5, 0.4, 1.0),
    ("jaguatirica", "34", (1, 1), 0.6, 0.45, 0.9),
    ("quati", "33", (1, 1), 0.6, 0.5, 0.8),
    ("tucano", "32", (1, 1), 0.45, 0.45, 0.7),
    ("jacutinga", "36", (1, 1), 0.55, 0.45, 0.75),
    ("araponga", "35", (1, 1), 0.55, 0.42, 0.9),
    ("camboata-vermelho", "53", (1, 1), 0.5, 0.5, 1.0),
    ("camboata-branco", "54", (1, 1), 0.5, 0.6, 1.0),
    ("figueira", "51", (1, 1), 0.5, 0.5, 1.0),
    ("araca", "49", (1, 1), 0.5, 0.5, 1.0),
    ("guajuvira", "48", (1, 1), 0.5, 0.4, 1.0),
    ("sucara", "55", (1, 1), 0.3, 0.5, 0.9),
    ("cambara", "56", (1, 1), 0.45, 0.5, 1.0),
    ("cauna", "57", (1, 1), 0.5, 0.5, 0.9),
]

RAIZ = os.path.dirname(os.path.dirname(os.path.abspath(__file__)))
ORIGEM = os.path.join(RAIZ, "figuras", "candidatas")
DESTINO = os.path.join(RAIZ, "figuras", "fotos")

for nome, prefixo, (fl, fa), cx, cy, z in RECORTES:
    [arq] = glob.glob(os.path.join(ORIGEM, prefixo + "-*"))
    im = Image.open(arq).convert("RGB")
    w, h = im.size
    # maior recorte no formato pedido, reduzido por z
    if w / h > fl / fa:
        ch = h * z; cw = ch * fl / fa
    else:
        cw = w * z; ch = cw * fa / fl
    x0 = min(max(cx * w - cw / 2, 0), w - cw)
    y0 = min(max(cy * h - ch / 2, 0), h - ch)
    im = im.crop((round(x0), round(y0), round(x0 + cw), round(y0 + ch)))
    # 300 dpi na largura em que a foto aparece no caderno
    larg = 2000 if fl > 100 else 1000 if fl > 1 else 400
    if im.width > larg:
        im = im.resize((larg, round(larg * im.height / im.width)), Image.LANCZOS)
    im.save(os.path.join(DESTINO, nome + ".jpg"), quality=85, optimize=True)
    print(nome, im.size)
