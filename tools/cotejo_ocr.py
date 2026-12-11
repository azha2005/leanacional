#!/usr/bin/env python3
"""Coteja letra por letra el texto proyectado de una época con el OCR de una
edición impresa (p. ej. la transcripción diplomática de Ravignani de 1853).

    python tools/cotejo_ocr.py 1853 ocr0794.txt ocr0796.txt ...
    python tools/cotejo_ocr.py 1860 ocr_1898_p629.txt ...

Ambos lados se pliegan igual: minúsculas, sin tildes ni puntuación ni espacios
(las ediciones de época juntan «dela», «enla»), abreviaturas desplegadas (q.e,
p.a, p.r, Prov.a) y las grafías de data/ortografia.json (x/s, j/g, y/i...). Lo
que queda distinto es una diferencia de palabras o ruido de OCR, y se mira en
la imagen. Imprime cada tramo con contexto en el texto proyectado.
"""
from __future__ import annotations

import difflib
import json
import re
import sys
import unicodedata
from pathlib import Path

ROOT = Path(__file__).resolve().parent.parent
GEN = ROOT / "data" / "historia" / "primera_parte_generado.json"
ORTO = ROOT / "data" / "ortografia.json"

ABREV = [
    (r"\bq\s*\.\s*[°ºe*'‘’`\"]", "que"),
    (r"\bp\s*\.\s*[*ªa]", "para"),
    (r"\bp\s*\.\s*[‘'’r`]", "por"),
    (r"\bprov\s*\.\s*[*ªa]", "provincia"),
    (r"\bgob\s*\.\s*[°ºo]", "gobierno"),
]


def sin_tildes(s: str) -> str:
    return "".join(c for c in unicodedata.normalize("NFD", s) if unicodedata.category(c) != "Mn")


def plegar(s: str, letras: list[tuple[str, str]]) -> tuple[str, list[int]]:
    """Texto plegado y, para cada letra, su posición en `s`."""
    s2 = s.lower()
    for pat, rep in ABREV:
        s2 = re.sub(pat, rep, s2)
    # índice aproximado: se pliega sobre s2 (las abreviaturas cambian poco la longitud)
    out, idx = [], []
    for i, c in enumerate(s2):
        c = sin_tildes(c)
        if c.isalpha():
            out.append(c)
            idx.append(i)
    t = "".join(out)
    for a, b in letras:
        t = t.replace(a, b)
    return t, idx


def main() -> int:
    epoca, archivos = sys.argv[1], sys.argv[2:]
    gen = json.loads(GEN.read_text(encoding="utf-8"))
    orto = json.loads(ORTO.read_text(encoding="utf-8"))["letras"]
    dia = {"1853": 18530501, "1860": 18600925}[epoca]
    partes = []
    for aid, h in gen.items():
        t = h["creado"]["texto"] if h["creado"]["dia"] <= dia else None
        if t is None:
            continue
        for e in h["ediciones"]:
            if e["dia"] <= dia:
                b = t.encode("utf-8")
                t = (b[:e["pos"]] + e["nuevo"].encode() + b[e["pos"] + len(e["viejo"].encode()):]).decode("utf-8")
        t = re.sub(r"^Artículo \S+( bis)?\.- ", "", t)
        partes.append((aid, t))
    orden = ["P"] + [str(i) for i in range(1, 36)]
    proy = " ".join(t for a in orden for (x, t) in partes if x == a)
    ocr = " ".join(Path(f).read_text(encoding="utf-8", errors="replace") for f in archivos)
    ocr = re.sub(r"(\w)-\s*\n\s*(\w)", r"\1\2", ocr)
    ocr = re.sub(r"(?m)^\s*\d+[.,°º*o0]{1,3}\s*", " ", ocr)   # números de artículo
    pa, ia = plegar(proy, orto)
    pb, _ = plegar(ocr, orto)
    sm = difflib.SequenceMatcher(a=pa, b=pb, autojunk=False)
    n = 0
    for op, i1, i2, j1, j2 in sm.get_opcodes():
        if op == "equal":
            continue
        if max(i2 - i1, j2 - j1) < 1:
            continue
        a0 = ia[max(0, i1 - 1)] if ia else 0
        ctx = proy.lower()[max(0, a0 - 40):a0 + 40].replace("\n", " ")
        print(f"{op:7} proyectado {pa[i1:i2]!r:22} edición {pb[j1:j2]!r:22} | …{ctx}…")
        n += 1
    print(f"\n{n} tramos distintos ({len(pa)} letras proyectadas, {len(pb)} en el OCR)")
    return 0


if __name__ == "__main__":
    raise SystemExit(main())
