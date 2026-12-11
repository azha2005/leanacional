#!/usr/bin/env python3
"""Historia de la Primera Parte desde 1853 (fase 2, piloto).

Lee data/historia/primera_parte.json, deshace las reformas sobre el texto de
hoy para obtener cada versión anterior y las coteja con los testigos:

  1853       Wikisource (transcripción de Ravignani), a confirmar con el
             manuscrito (HCDN, Textos_Constitucion_Nacional_1853.pdf)
  1860-1957  Wikisource 1860 y 1957, Imprenta del Congreso 1992 (OCR)
  hoy        InfoLEG (Ley 24.430), confirmado con el Boletín Oficial 27.959

Toda diferencia que quede después del pliegue (mayúsculas, tildes,
puntuación y la tabla data/ortografia.json) se lista: es un error de testigo,
una grafía o una reforma que falta, y se decide mirando la imagen.
Escribe data/historia/primera_parte_generado.json con las versiones y las
ediciones (con su posición en bytes) que usa tools/gen_lean.py.
"""
from __future__ import annotations

import json
import re
import sys
from pathlib import Path

sys.path.insert(0, str(Path(__file__).resolve().parent))
import silenciosos as S  # noqa: E402
import testigos as T  # noqa: E402

ROOT = T.ROOT
DATA = ROOT / "data" / "historia"
IDS = ["P"] + [str(i) for i in range(1, 15)] + ["14bis"] + [str(i) for i in range(15, 36)]
SANCION_1853 = 18530501

# Texto concordado de 1860: «Confederación» pasa a «Nación» y se suprime «confederada(s)».
CONCORDANCIA = [("Confederación", "Nación"), (" confederada", ""), (" confederadas", "")]


def header(aid: str, text: str) -> tuple[str, str]:
    m = re.match(r"(Artículo \S+( bis)?\.- )", text)
    return (m.group(1), text[m.end():]) if m else ("", text)


def unico(texto: str, trozo: str, que: str) -> int:
    n = texto.count(trozo)
    if n != 1:
        raise SystemExit(f"{que}: «{trozo}» aparece {n} veces")
    return texto.index(trozo)


def main() -> int:
    spec = json.loads((DATA / "primera_parte.json").read_text(encoding="utf-8"))
    inst = spec["instrumentos"]
    hoy = T.infoleg()
    w53, w60, w57 = S.wikisource("1853"), S.wikisource("1860"), S.wikisource("1957")
    pre = (T.LOCAL / "wikisource" / "1853.wiki").read_text(encoding="utf-8")
    i = pre.index("''Nos")
    w53["P"] = pre[i:pre.index("==", i)].strip().strip("'")
    tabla = T.ortografia()

    por_art: dict[str, list[dict]] = {a: [] for a in IDS}
    for e in spec["ediciones"]:
        por_art[e["art"]].append(dict(e))

    salida = {}
    problemas = 0
    for aid in IDS:
        texto = hoy[aid]
        eds = sorted(por_art[aid], key=lambda e: inst[e["inst"]]["dia"])
        creado = spec["creados"].get(aid, {"inst": None, "sec": ""})
        # Deshacer, de la más nueva a la más vieja.
        versiones = [("hoy", texto)]
        for e in reversed(eds):
            k = unico(texto, e["antes"] + e["nuevo"], f"art. {aid}, deshacer {e['sec']}")
            texto = texto[:k] + e["antes"] + e["viejo"] + texto[k + len(e["antes"] + e["nuevo"]):]
            versiones.append((e["inst"], texto))
        # Concordancia 1860: para lo que existía en 1853, ver qué palabras de
        # Wikisource 1853 vuelven con la regla CONCORDANCIA.
        conc = []
        if creado["inst"] is None:
            h, cuerpo = header(aid, texto)
            ref = w53[aid]
            for viejo, nuevo in CONCORDANCIA:
                # Posiciones del texto de 1853 (Wikisource) donde la regla aplica.
                for m in re.finditer(re.escape(viejo) + r"\b", ref):
                    conc.append((viejo, nuevo, T.palabras(ref[:m.start()])[-3:]))
            for viejo, nuevo, pal in conc:
                ctx = r"\W+".join(map(re.escape, pal))
                if re.search(ctx + r"\W*" + re.escape(viejo.strip()) + r"\b", cuerpo):
                    continue  # ya volvió con una reforma del Códice (p. ej. art. 3)
                if nuevo:
                    ms = list(re.finditer(ctx + r"(\W+)" + re.escape(nuevo) + r"\b", cuerpo))
                else:
                    ms = list(re.finditer(ctx + r"\b", cuerpo))
                if len(ms) != 1:
                    print(f"art. {aid}: concordancia «{viejo}» tras «{' '.join(pal)}»: {len(ms)} lugares")
                    problemas += 1
                    continue
                m = ms[0]
                if nuevo:
                    k = m.end() - len(nuevo)
                    cuerpo = cuerpo[:k] + viejo + cuerpo[m.end():]
                else:
                    k = m.end()
                    cuerpo = cuerpo[:k] + viejo + cuerpo[k:]
                eds.append({"art": aid, "inst": "concordancia1860", "sec": "texto concordado",
                            "antes": cuerpo[max(0, k - 30):k], "viejo": viejo, "nuevo": nuevo})
            texto = h + cuerpo
        # Cotejo de la versión más vieja con su testigo.
        base = texto
        _, cuerpo = header(aid, base)
        testigo = w53[aid] if creado["inst"] is None else (w60.get(aid) if creado["inst"] != "reforma1957" else w57.get(aid))
        difs = T.diferencias(cuerpo, testigo, tabla) if testigo else [("sin testigo", "", "")]
        resueltos = {(r["art"], T.pliegue(r["dice"]), T.pliegue(r["original"])) for r in spec.get("testigos_resueltos", [])}
        difs = [d for d in difs if (aid, " ".join(T.pliegue(w) for w in T.palabras(d[2])), " ".join(T.pliegue(w) for w in T.palabras(d[1]))) not in resueltos]
        for op, a, b in difs:
            print(f"art. {aid:>5} [{'1853' if creado['inst'] is None else creado['inst']}] {op:8} | proyectado: {a!r} | testigo: {b!r}")
            problemas += 1
        # Reaplicar hacia adelante en orden y calcular posiciones en bytes.
        eds.sort(key=lambda e: inst[e["inst"]]["dia"])
        t = base
        pasos = []
        for e in eds:
            if e["inst"] == "concordancia1860" and t.count(e["antes"] + e["viejo"]) != 1:
                # el contexto tomado de 1853 pudo cambiar con el Códice (dos días antes): acortarlo
                while e["antes"] and t.count(e["antes"] + e["viejo"]) != 1:
                    e["antes"] = e["antes"][1:]
            k = unico(t, e["antes"] + e["viejo"], f"art. {aid}, aplicar {e['sec']}") + len(e["antes"])
            pasos.append({**e, "dia": inst[e["inst"]]["dia"], "fuente": inst[e["inst"]]["fuente"],
                          "pos": len(t[:k].encode("utf-8"))})
            t = t[:k] + e["nuevo"] + t[k + len(e["viejo"]):]
        if t != hoy[aid]:
            raise SystemExit(f"art. {aid}: la historia no llega al texto de hoy")
        ci = inst[creado["inst"]] if creado["inst"] else {"fuente": "convencion 1853", "dia": SANCION_1853}
        salida[aid] = {"creado": {"fuente": ci["fuente"], "dia": ci["dia"], "sec": creado["sec"], "texto": base},
                       "ediciones": pasos}
    (DATA / "primera_parte_generado.json").write_text(json.dumps(salida, ensure_ascii=False, indent=1), encoding="utf-8")
    n = sum(len(v["ediciones"]) for v in salida.values())
    print(f"\n{len(salida)} disposiciones, {n} ediciones; {problemas} diferencias por mirar")
    return 0


if __name__ == "__main__":
    raise SystemExit(main())
