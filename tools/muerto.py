#!/usr/bin/env python3
"""Texto ya cumplido o vencido: data/muerto.json (lo comprueba LEANacional/Cases/TextoMuerto.lean).

Clasificación leída a mano, una por una (ver docs/HALLAZGOS.md). Dos clases:
- «vencida»: disposición transitoria cuyo objeto ya ocurrió o cuyo plazo pasó.
- «tramo»: frase de un artículo permanente que regula algo que ya pasó (1853-1860).
Las transitorias que siguen operando (1, 2, 6 en su congelamiento, 7) no cuentan.
"""
import json
from pathlib import Path
ROOT = Path(__file__).resolve().parent.parent
VENCIDAS = {
    "T3": "la ley de iniciativa popular debía sancionarse dentro de los 18 meses (hasta febrero de 1996)",
    "T4": "senadores 1995-2001 elegidos por las legislaturas; los mandatos terminaron el 9-dic-2001",
    "T5": "elección de todo el Senado antes del 10-dic-2001",
    "T8": "la legislación delegada preexistente caducaba a los cinco años (agosto de 1999)",
    "T9": "el mandato de 1989-1995 cuenta como primer período",
    "T10": "el mandato de 1995 terminó el 10-dic-1999",
    "T11": "el límite de 75 años de los jueces rige desde agosto de 1999",
    "T12": "el jefe de gabinete existe desde el 8-jul-1995",
    "T13": "jueces por el Consejo de la Magistratura a los 360 días de la reforma",
    "T14": "causas de juicio político en trámite al instalarse el Consejo (1998)",
    "T15": "Capital hasta que se constituyeran los poderes autónomos (1996)",
    "T16": "vigencia y jura del 24-ago-1994",
    "T17": "el texto ordenado reemplaza al anterior",
}
TRAMOS = [
    ("15", "los pocos que hoy existen quedan libres desde la jura de esta Constitución; y una ley especial reglará las indemnizaciones a que dé lugar esta declaración"),
    ("31", ", salvo para la provincia de Buenos Aires, los tratados ratificados después del Pacto de 11 de noviembre de 1859"),
    ("46", None),
    ("47", "Para la segunda Legislatura deberá realizarse el censo general, y arreglarse a él el número de diputados"),
    ("49", "Por esta vez las Legislaturas de las provincias reglarán los medios de hacer efectiva la elección directa de los diputados de la Nación"),
    ("50", "; a cuyo efecto los nombrados para la primera Legislatura, luego que se reúnan, sortearán los que deban salir en el primer período"),
    ("112", "En la primera instalación de la Corte Suprema, los individuos nombrados prestarán juramento en manos del Presidente de la Nación, de desempeñar sus obligaciones, administrando justicia bien y legalmente, y en conformidad a lo que prescribe la Constitución."),
]
vig = {p["id"]: p for p in json.loads((ROOT / "data" / "vigente.json").read_text(encoding="utf-8"))["provisions"]}
b = lambda s: len(s.encode("utf-8"))
total_b = sum(b(p["text"]) for p in vig.values())
total_w = sum(len(p["text"].split()) for p in vig.values())
rows = []
for k, why in VENCIDAS.items():
    t = vig[k]["text"]
    rows.append({"id": k, "clase": "vencida", "texto": t, "motivo": why, "bytes": b(t), "palabras": len(t.split())})
for k, s in TRAMOS:
    t = vig[k]["text"]
    s = t if s is None else s
    assert s in t, (k, s[:40])
    rows.append({"id": k, "clase": "tramo", "texto": s, "bytes": b(s), "palabras": len(s.split())})
vb = sum(r["bytes"] for r in rows); vw = sum(r["palabras"] for r in rows)
res = {"total_bytes": total_b, "total_palabras": total_w, "muerto_bytes": vb, "muerto_palabras": vw,
       "transitorias_vencidas": len(VENCIDAS), "transitorias": 17, "filas": rows}
(ROOT / "data" / "muerto.json").write_text(json.dumps(res, ensure_ascii=False, indent=1) + "\n", encoding="utf-8")
tb = sum(r["bytes"] for r in rows if r["clase"] == "vencida"); tw = sum(r["palabras"] for r in rows if r["clase"] == "vencida")
print(f"muerto {vw}/{total_w} palabras = {100*vw/total_w:.1f} %, {vb}/{total_b} bytes = {100*vb/total_b:.1f} %")
print(f"transitorias vencidas {tw} palabras ({100*tw/total_w:.1f} %), tramos {vw-tw} palabras")
