#!/usr/bin/env python3
"""Cambios silenciosos de 1994: palabras que cambiaron en artículos que la
Convención no estaba habilitada a tocar.

La Ley 24.309 (art. 2 y 3) lista los artículos de 1853-1957 que se podían
reformar; el art. 7 prohíbe «modificación alguna» en las Declaraciones,
Derechos y Garantías (arts. 1 a 35) y el art. 6 declara nulas «de nulidad
absoluta» las modificaciones fuera de lo habilitado.

Para cada artículo no habilitado se compara el texto de hoy (InfoLEG, Ley
24.430) con dos testigos del texto 1957-1994 que no dependen uno del otro:
  A. la edición de la Imprenta del Congreso (1992), por el OCR de su PDF;
  B. Wikisource «Constitución de la Nación Argentina (1957)».
El OCR de A mete ruido y B tiene errores de transcripción, pero rara vez en
el mismo lugar: una diferencia que dan los dos contra hoy en las mismas
palabras de hoy es candidata, y se confirma mirando las imágenes (la de 1992 y
el Boletín Oficial N.º 27.959 del 23-ago-1994). La lista confirmada va a
data/silenciosos.json a mano, con la página de cada imagen.
"""
from __future__ import annotations

import difflib
import re
import sys
from pathlib import Path

sys.path.insert(0, str(Path(__file__).resolve().parent))
import testigos as T  # noqa: E402

ROOT = T.ROOT

# Artículos de la numeración 1957 habilitados por la Ley 24.309.
HABILITADOS = {45, 46, 48, 55, 63, 67, 68, 69, 70, 71, 72, 76, 77, 78, 80, 81, 82, 83, 84, 85, 86,
               87, 88, 89, 90, 91, 92, 93,  # art. 2 b: Capítulo IV, Sección II, Parte Segunda (ministros)
               99, 106, 107, 108}


def wikisource(anio: str = "1957") -> dict[str, str]:
    s = (T.LOCAL / "wikisource" / f"{anio}.wiki").read_text(encoding="utf-8")
    out: dict[str, str] = {}
    cur = None
    for line in s.splitlines():
        m = re.match(r"\s*Art[íi]culo\s+(\d+)\s*(bis)?\s*[°º]?\s*[:.\-]+\s*(.*)", line)
        if m:
            cur = m.group(1) + ("bis" if m.group(2) else "")
            out[cur] = m.group(3)
        elif line.startswith(("=", "{{", "|", "}}")) or not line.strip():
            if line.startswith("="):
                cur = None
        elif cur:
            out[cur] += " " + line
    return {k: re.sub(r"'{2,}|<[^>]+>|\{\{[^}]*\}\}", "", v).strip() for k, v in out.items()}


def emparejar(viejos: dict[str, str], hoy: dict[str, str]) -> dict[str, str]:
    """Artículo de hoy para cada artículo viejo: el de texto más parecido."""
    ids = [k for k in hoy if not k.startswith("t") and k != "preambulo"]
    kh = {k: [T.pliegue(w) for w in T.palabras(hoy[k])] for k in ids}
    out = {}
    for v, txt in viejos.items():
        kv = [T.pliegue(w) for w in T.palabras(txt)]
        best = max(ids, key=lambda k: difflib.SequenceMatcher(a=kv, b=kh[k], autojunk=False).ratio())
        out[v] = best
    return out


def cambios(viejo: str, hoy: str):
    """{(i1, i2) en palabras de hoy: (texto viejo, texto de hoy)}"""
    wv, wh = T.palabras(viejo), T.palabras(hoy)
    sm = difflib.SequenceMatcher(a=[T.pliegue(w) for w in wv], b=[T.pliegue(w) for w in wh], autojunk=False)
    return {(j1, j2): (" ".join(wv[i1:i2]), " ".join(wh[j1:j2]))
            for op, i1, i2, j1, j2 in sm.get_opcodes() if op != "equal"}


def main():
    hoy = T.infoleg()
    a = T.congreso1992()
    b = wikisource("1957")
    par = emparejar(b, hoy)
    filas = []
    for v in sorted(b, key=lambda k: (int(re.match(r"\d+", k).group()), k)):
        n = int(re.match(r"\d+", v).group())
        if n in HABILITADOS or v not in a:
            continue
        h = par[v]
        texto_hoy = re.sub(r"^Artículo \S+( bis)?\s*", "", hoy[h])
        ca, cb = cambios(a[v], texto_hoy), cambios(b[v], texto_hoy)
        # candidatos: tramos de hoy que cambian en los dos testigos (se solapan o tocan)
        for sb in sorted(cb):
            sa = [x for x in ca if x[0] <= sb[1] and sb[0] <= x[1]]
            if sa:
                filas.append((v, h, " / ".join(ca[x][0] for x in sa), cb[sb][0], cb[sb][1]))
    print(f"{len(filas)} candidatos (diferencia en los dos testigos, mismas palabras de hoy)\n")
    for v, h, pa, pb, ph in filas:
        print(f"1957 art. {v:>5} -> hoy {h:>6} | 1992: {pa!r:30} | Wikisource: {pb!r:30} | hoy: {ph!r}")


if __name__ == "__main__":
    main()
