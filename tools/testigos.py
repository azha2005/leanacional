#!/usr/bin/env python3
"""Lectores de testigos para la fase 2 y comparación palabra por palabra.

Cada lector devuelve {id_de_artículo: texto} con la numeración de su época.
Los textos salen tal cual del testigo (con su ortografía y sus errores de OCR);
la comparación usa `pliegue`, que ignora mayúsculas, tildes y puntuación, y una
tabla cerrada de grafías de época (`data/ortografia.json`). Lo que no se pliega
es una diferencia y se mira en la imagen.
"""
from __future__ import annotations

import difflib
import json
import re
import unicodedata
from pathlib import Path

ROOT = Path(__file__).resolve().parent.parent
LOCAL = ROOT / "fuentes" / "locales"

# ---------------------------------------------------------------- pliegue

def _sin_tildes(s: str) -> str:
    return "".join(c for c in unicodedata.normalize("NFD", s) if unicodedata.category(c) != "Mn")


def ortografia() -> dict[str, str]:
    p = ROOT / "data" / "ortografia.json"
    return json.loads(p.read_text(encoding="utf-8"))["grafias"] if p.exists() else {}


def palabras(s: str) -> list[str]:
    """Palabras del texto tal cual (para mostrar)."""
    return re.findall(r"[\wÀ-ÿ]+", s)


def pliegue(w: str, tabla: dict[str, str] | None = None) -> str:
    k = _sin_tildes(w.lower())
    if tabla:
        k = tabla.get(k, k)
    return k


def diferencias(a: str, b: str, tabla=None):
    """[(op, palabras_a, palabras_b)] donde los textos plegados no coinciden."""
    wa, wb = palabras(a), palabras(b)
    ka = [pliegue(w, tabla) for w in wa]
    kb = [pliegue(w, tabla) for w in wb]
    sm = difflib.SequenceMatcher(a=ka, b=kb, autojunk=False)
    out = []
    for op, i1, i2, j1, j2 in sm.get_opcodes():
        if op != "equal":
            out.append((op, " ".join(wa[i1:i2]), " ".join(wb[j1:j2])))
    return out

# ---------------------------------------------------------------- InfoLEG (hoy)

def infoleg() -> dict[str, str]:
    v = json.loads((ROOT / "data" / "vigente.json").read_text(encoding="utf-8"))["provisions"]
    return {p["id"]: p["text"] for p in v}

# ---------------------------------------------------------------- Congreso 1992

def congreso1992() -> dict[str, str]:
    """Edición de la Imprenta del Congreso (1992): texto 1853/1860 con las reformas
    de 1866, 1898 y 1957, «confrontada con los documentos originales». OCR del PDF
    de la HCDN. Numeración anterior a 1994 (arts. 1 a 110 y 14 bis)."""
    import pymupdf
    d = pymupdf.open(LOCAL / "hcdn" / "documentos" / "Texto_Constitucion_Nacional_reformas_1860_1866_1898_1955.pdf")
    t = "\n".join(p.get_text() for p in d)
    t = re.sub(r"(\w)-\s*\n\s*(\w)", r"\1\2", t)          # palabras cortadas al final de línea
    t = re.sub(r"\s+", " ", t)
    i0 = t.find("PRIMERA PARTE")
    t = t[i0:]
    # notas al pie que el OCR mete en medio del texto
    t = re.sub(r"\(\S{0,3}\)\s*(?:Texto de acuerdo con l ?a reforma de \d{4}|Art[íi]culo nuevo incorporado por la reforma de \d{4})\.?\s*", "", t)
    # Comienzos de artículo, con el número mal leído («Artículo 10 -», «Ar t. 19.», «&t. 79.»)
    # y el 14 bis, que la edición presenta como «Artículo nuevo (*):».
    # «artículo» en minúscula es una referencia dentro del texto, no un comienzo.
    num = r"(?:\bAr ?t(?:ículo|iculo|\.)|\bart\.|&t\.)\s*([0-9OoSIl][0-9OoSIl?º%° ]{0,4}?)\s*[.,:]?\s*(?:\(\*+\))?\s*\.?\s*(?:[2?]\s+)?"  # «Art. 3 9 . 2 Para»: guion leído como 2
    pat = num + r"(?:[-–—]+\s*(?=\S)|(?=[A-ZÁÉÍÓÚ]|E[l1]\b))|~ ?r ?t ?\$ ?u ?l ?o nuevo \(\*\):\s*"
    starts = list(re.finditer(pat, t))
    out: dict[str, str] = {}
    n = 0
    for k, m in enumerate(starts):
        bis = m.group(1) is None
        if not bis:
            n += 1
        aid = f"{n}bis" if bis else str(n)
        fin = starts[k + 1].start() if k + 1 < len(starts) else len(t)
        out[aid] = t[m.end():fin].strip()
    if n != 110 or "14bis" not in out:
        print(f"AVISO edición de 1992: se leyeron {n} artículos (deberían ser 110 y el 14 bis)")
    return out


if __name__ == "__main__":
    import sys
    c = congreso1992()
    print(len(c), "artículos en la edición de 1992; último:", list(c)[-1])
    for k in ["1", "9", "14", "14bis", "15", "35", "110"]:
        print(k, "|", c.get(k, "—")[:120])
