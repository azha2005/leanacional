#!/usr/bin/env python3
"""Lee fuentes/infoleg_24430.html y escribe el texto vigente por disposición.

Normalización (la única; queda documentada en docs/TEXTO.md):
1. El HTML se decodifica como windows-1252 (lo declara la página; todas sus
   letras no ASCII son todas de ese juego).
2. Cada párrafo es un elemento <p>. Se quitan las etiquetas, se resuelven las
   entidades y todo blanco seguido (incluidos los cortes de línea del HTML, que
   parten las oraciones) pasa a ser un espacio. No se cambia ninguna letra,
   número ni signo.
3. Los párrafos de una disposición se unen con un salto de línea (\n).

InfoLEG pone en cursiva lo que escribió la Convención de 1994 (artículos
nuevos o reformados). Se guarda, por párrafo, qué parte del texto está en
cursiva: es una marca editorial del sitio, no del texto oficial.

Salidas:
- data/vigente.json   disposiciones (preámbulo, 129 artículos + 14 bis, 17 transitorias)
- data/ley24430.json  la ley que ordena el texto (arts. 1 a 4, sin la constitución)
"""

from __future__ import annotations

import html
import json
import re
import sys
from pathlib import Path

ROOT = Path(__file__).resolve().parent.parent
SRC = ROOT / "fuentes" / "infoleg_24430.html"
DATA = ROOT / "data"

ORDINALES = [
    "Primera", "Segunda", "Tercera", "Cuarta", "Quinta", "Sexta", "Séptima", "Octava",
    "Novena", "Décima", "Undécima", "Duodécima", "Decimotercera", "Decimocuarta",
    "Decimoquinta", "Decimosexta", "Decimoséptima",
]
RE_ART = re.compile(r"^Artículo (\d+)[º°]?( bis)?\s*\.\s*-")
# InfoLEG escribe «Undécimo» (en masculino) en la undécima: se acepta y se anota.
VARIANTES = {"Undécimo": "Undécima"}
RE_TRANS = re.compile(r"^(" + "|".join(ORDINALES + list(VARIANTES)) + r")\s*\.\s")
RE_TAG = re.compile(r"(<[^>]+>)")


def paragraphs(src: str):
    """[(align, text, italic_chars, total_chars)] en orden, sin los vacíos."""
    out = []
    ital = 0
    cur = None  # [align, [(text, italic)]]
    for tok in RE_TAG.split(src):
        if not tok:
            continue
        if tok.startswith("<"):
            name = re.match(r"</?\s*([a-zA-Z0-9]+)", tok)
            name = name.group(1).lower() if name else ""
            closing = tok.startswith("</")
            if name == "i":
                ital = max(0, ital - 1) if closing else ital + 1
            elif name == "p":
                if closing:
                    if cur is not None:
                        out.append(cur)
                    cur = None
                else:
                    if cur is not None:
                        out.append(cur)
                    al = re.search(r'align="([a-z]+)"', tok)
                    cur = [al.group(1) if al else "", []]
            elif name == "br" and cur is not None:
                cur[1].append(("\n", ital > 0))
            continue
        if cur is not None:
            cur[1].append((html.unescape(tok), ital > 0))
    res = []
    for align, pieces in out:
        raw = "".join(t for t, _ in pieces)
        text = re.sub(r"\s+", " ", raw).strip()
        if not text:
            continue
        it = sum(len(re.sub(r"\s+", "", t)) for t, i in pieces if i)
        tot = sum(len(re.sub(r"\s+", "", t)) for t, _ in pieces)
        res.append((align, text, it, tot))
    return res


def chapter_of(kind: str, num: int) -> str:
    if kind == "preambulo":
        return "PrimeraParte"
    if kind == "transitoria":
        return "Transitorias"
    if num <= 43:
        return "PrimeraParte"
    if num <= 86:
        return "Legislativo"
    if num <= 107:
        return "Ejecutivo"
    if num <= 120:
        return "Judicial"
    return "Provincias"


def main() -> int:
    src = SRC.read_bytes().decode("cp1252")
    ps = paragraphs(src)
    texts = [t for _, t, _, _ in ps]

    i0 = texts.index("PREÁMBULO")
    i_fin = next(i for i, t in enumerate(texts) if t.startswith("DADA EN LA SALA DE SESIONES DE LA CONVENCIÓN"))

    # Conservación: todo el texto del HTML entre «PREÁMBULO» y la fórmula de cierre,
    # sin etiquetas ni blancos, tiene que ser exactamente el de los párrafos leídos.
    # Si hubiera texto fuera de un <p>, o un párrafo perdido, esto falla.
    plano = re.sub(r"\s+", "", html.unescape(re.sub(r"<[^>]+>", "", src)))
    a = plano.index("PREÁMBULO")
    b = plano.index("DADAENLASALADESESIONESDELACONVENCIÓN")
    leido = "".join(re.sub(r"\s+", "", t) for t in texts[i0:i_fin])
    if plano[a:b] != leido:
        k = next(i for i, (x, y) in enumerate(zip(plano[a:b], leido)) if x != y)
        raise SystemExit(f"se pierde texto cerca de: {plano[a + k - 40:a + k + 40]!r}")

    provisions = []
    rotulos: list[str] = []
    headings: dict[str, str] = {}
    cur = None
    for align, text, it, tot in ps[i0:i_fin]:
        m_art = RE_ART.match(text) if align != "center" else None
        m_tr = RE_TRANS.match(text) if align != "center" else None
        if text == "PREÁMBULO":
            cur = {"id": "P", "num": 0, "kind": "preambulo", "title": "Preámbulo", "paras": []}
            provisions.append(cur)
            continue
        if align == "center":
            # un párrafo centrado es un rótulo; si pareciera texto normativo, parar
            if len(text) > 120 or text.endswith("."):
                raise SystemExit(f"párrafo centrado que no parece rótulo: {text[:80]!r}")
            rotulos.append(text)
            up = text.upper()
            if up.startswith(("PRIMERA PARTE", "SEGUNDA PARTE")):
                headings = {"parte": text}
            elif up.startswith("TITULO") or up.startswith("TÍTULO"):
                headings = {"parte": headings.get("parte", ""), "titulo": text}
            elif up.startswith("SECCION") or up.startswith("SECCIÓN"):
                headings = {k: v for k, v in headings.items() if k in ("parte", "titulo")} | {"seccion": text}
            elif up.startswith("CAPITULO") or up.startswith("CAPÍTULO"):
                headings = {k: v for k, v in headings.items() if k in ("parte", "titulo", "seccion")} | {"capitulo": text}
            elif up == "DISPOSICIONES TRANSITORIAS":
                headings = {"parte": text}
            else:
                # rótulo del bloque anterior (p. ej. «De la Cámara de Diputados»)
                last = next((k for k in ("capitulo", "seccion", "titulo", "parte") if k in headings), None)
                if last:
                    headings[last + "_nombre"] = text
            cur = None
            continue
        if m_art:
            num = int(m_art.group(1))
            bis = bool(m_art.group(2))
            aid = f"{num}{'bis' if bis else ''}"
            cur = {"id": aid, "num": num, "kind": "articulo",
                   "title": f"Artículo {num}{' bis' if bis else ''}", "paras": [], "headings": dict(headings)}
            provisions.append(cur)
        elif m_tr:
            n = ORDINALES.index(VARIANTES.get(m_tr.group(1), m_tr.group(1))) + 1
            cur = {"id": f"T{n}", "num": n, "kind": "transitoria",
                   "title": f"Disposición transitoria {ORDINALES[n - 1].lower()}", "paras": [], "headings": dict(headings)}
            provisions.append(cur)
        if cur is None:
            raise SystemExit(f"párrafo fuera de una disposición: {text[:80]!r}")
        cur["paras"].append({"text": text, "italic": round(it / tot, 3) if tot else 0.0})

    out = []
    for p in provisions:
        text = "\n".join(x["text"] for x in p["paras"])
        out.append({
            "id": p["id"], "num": p["num"], "kind": p["kind"], "title": p["title"],
            "chapter_key": chapter_of(p["kind"], p["num"]),
            "headings": p.get("headings", {}),
            "text": text,
            "paras_italic": [x["italic"] for x in p["paras"]],
            "italic_1994": any(x["italic"] > 0.5 for x in p["paras"]),
            "bytes": len(text.encode("utf-8")),
            "words": len(text.split()),
        })

    # control de la numeración
    nums = [p["num"] for p in out if p["kind"] == "articulo"]
    ids = [p["id"] for p in out if p["kind"] == "articulo"]
    esperado = [str(n) for n in range(1, 130)]
    esperado.insert(esperado.index("14") + 1, "14bis")
    if ids != esperado:
        raise SystemExit(f"numeración inesperada: {[x for x in ids if x not in esperado]} / faltan {[x for x in esperado if x not in ids]}")
    tr = [p["num"] for p in out if p["kind"] == "transitoria"]
    if tr != list(range(1, 18)):
        raise SystemExit(f"transitorias inesperadas: {tr}")

    # la ley que ordena el texto
    i_ley = texts.index("Ley Nº 24.430") if "Ley Nº 24.430" in texts else None
    ley = {
        "encabezado": texts[i_ley - 1:i0 - 1] if i_ley else [],
        "cierre_convencion": texts[i_fin:i_fin + 1],
        "resto": [t for t in texts[i_fin + 1:] if not t.startswith(("(function", "window."))][:12],
    }

    DATA.mkdir(exist_ok=True)
    (DATA / "vigente.json").write_text(json.dumps({
        "source": "fuentes/infoleg_24430.html",
        "normalization": "cp1252; párrafos <p>; blancos colapsados; párrafos unidos con \\n",
        "conservacion": "texto del HTML sin etiquetas ni blancos == párrafos leídos (comprobado)",
        "rotulos": rotulos,
        "provisions": out,
    }, ensure_ascii=False, indent=1) + "\n", encoding="utf-8")
    (DATA / "ley24430.json").write_text(json.dumps(ley, ensure_ascii=False, indent=1) + "\n", encoding="utf-8")
    words = sum(p["words"] for p in out)
    print(f"{len(out)} disposiciones, {words} palabras, {sum(p['bytes'] for p in out)} bytes; "
          f"{sum(p['italic_1994'] for p in out)} en cursiva (1994)")
    return 0


if __name__ == "__main__":
    sys.exit(main())
