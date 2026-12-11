#!/usr/bin/env python3
"""Genera LEANacional/Const/*.lean y LEANacional/Const.lean desde data/vigente.json.

Fase 1: cada disposición nace con la reforma de 1994 (`create` el día de su
vigencia). Única excepción documentada: el segundo párrafo del art. 77, que la
Ley 24.430 (art. 2) declara incluido como «Artículo 77, segunda parte»,
aprobado en la sesión del 1 de agosto de 1994: entra como un cambio propio
con fecha del Boletín Oficial de esa ley.

Fase 2 (piloto): las disposiciones que tienen historia en
data/historia/primera_parte_generado.json (preámbulo, arts. 1-35 y 14 bis,
salida de tools/historia.py) nacen el día de su sanción (1853, 1860 o 1957) y
llevan cada reforma como un cambio fechado con su instrumento.
"""

from __future__ import annotations

import json
import sys
from pathlib import Path

ROOT = Path(__file__).resolve().parent.parent
DATA = ROOT / "data"
CONST_DIR = ROOT / "LEANacional" / "Const"

VIGENCIA_1994 = 19940824
LEY_24430 = 19950110

MODULES = [
    ("PrimeraParte", "primeraParte", "Primera parte: Preámbulo, declaraciones, derechos y garantías (arts. 1-43)"),
    ("Legislativo", "legislativo", "Segunda parte, título primero, sección primera: Poder Legislativo (arts. 44-86)"),
    ("Ejecutivo", "ejecutivo", "Sección segunda: Poder Ejecutivo (arts. 87-107)"),
    ("Judicial", "judicial", "Secciones tercera y cuarta: Poder Judicial y Ministerio Público (arts. 108-120)"),
    ("Provincias", "provincias", "Título segundo: Gobiernos de provincia (arts. 121-129)"),
    ("Transitorias", "transitorias", "Disposiciones transitorias (primera a decimoséptima)"),
]


def lean_str(s: str) -> str:
    out = []
    for ch in s:
        if ch == "\\":
            out.append("\\\\")
        elif ch == '"':
            out.append('\\"')
        elif ch == "\n":
            out.append("\\n")
        elif ord(ch) < 32:
            out.append(f"\\x{ord(ch):02x}")
        else:
            out.append(ch)
    return '"' + "".join(out) + '"'


def ident(pid: str) -> str:
    if pid == "P":
        return "preambulo"
    if pid.startswith("T"):
        return "t" + pid[1:]
    return "a" + pid


HISTORIA = DATA / "historia" / "primera_parte_generado.json"


def fuente_lean(f: str) -> str:
    if f == "print":
        return ".print"
    tipo, anio = f.split()
    return f".{tipo} {anio}"


def edits_hist(h: dict) -> list[str]:
    c = h["creado"]
    out = [f"    ⟨{fuente_lean(c['fuente'])}, {lean_str(c['sec'])}, {c['dia']}, .create law!{lean_str(c['texto'])}⟩"]
    for e in h["ediciones"]:
        out.append(f"    ⟨{fuente_lean(e['fuente'])}, {lean_str(e['sec'])}, {e['dia']}, "
                   f".splice {e['pos']} law!{lean_str(e['viejo'])} law!{lean_str(e['nuevo'])}⟩")
    return out


def edits_for(p: dict) -> list[str]:
    hist = json.loads(HISTORIA.read_text(encoding="utf-8")) if HISTORIA.exists() else {}
    if p["id"] in hist:
        return edits_hist(hist[p["id"]])
    text = p["text"]
    if p["id"] == "77":
        first, second = text.split("\n", 1)
        pos = len(first.encode("utf-8"))
        return [
            f"    ⟨.convencion 1994, \"\", {VIGENCIA_1994}, .create law!{lean_str(first)}⟩",
            f"    ⟨.ley 24430, \"art. 2\", {LEY_24430}, .splice {pos} law!\"\" law!{lean_str(chr(10) + second)}⟩",
        ]
    return [f"    ⟨.convencion 1994, \"\", {VIGENCIA_1994}, .create law!{lean_str(text)}⟩"]


def main() -> int:
    vig = json.loads((DATA / "vigente.json").read_text(encoding="utf-8"))["provisions"]
    CONST_DIR.mkdir(parents=True, exist_ok=True)
    for f in CONST_DIR.glob("*.lean"):
        f.unlink()
    total = 0
    nedits = 0
    for mod, lst, title in MODULES:
        arts = [p for p in vig if p["chapter_key"] == mod]
        lines = [
            "import LEANacional.Kernel.Syntax",
            "import LEANacional.Kernel.History",
            "/-!",
            f"# {title}",
            "",
            "Generado por `tools/gen_lean.py` desde `data/vigente.json` (Ley 24.430, InfoLEG).",
            "-/",
            "",
            "namespace Carta",
            "",
        ]
        ids = []
        for p in arts:
            i = ident(p["id"])
            ids.append(i)
            ed = edits_for(p)
            total += 1
            nedits += len(ed)
            lines += [
                f"def {i} : Article where",
                f"  id := {lean_str(p['id'])}",
                f"  title := {lean_str(p['title'])}",
                f"  chapter := {lean_str(mod)}",
                "  adopted := none",
                "  edits := [\n" + ",\n".join(ed) + "]",
                f"  today := some law!{lean_str(p['text'])}",
                "",
            ]
        lines += [
            f"def {lst} : List Article := [{', '.join(ids)}]",
            "",
            f"theorem {lst}_ok : {lst}.all Article.ok = true := by decide +kernel",
            f"theorem {lst}_accounted : {lst}.all Article.accounted = true := by decide +kernel",
            "",
            "end Carta",
            "",
        ]
        (CONST_DIR / f"{mod}.lean").write_text("\n".join(lines), encoding="utf-8")

    agg = [f"import LEANacional.Const.{m}" for m, _, _ in MODULES] + [
        "/-!",
        "# Constitución de la Nación Argentina (texto vigente)",
        "",
        f"{total} disposiciones ({nedits} cambios fechados). Generado por `tools/gen_lean.py`.",
        "-/",
        "",
        "namespace Carta",
        "",
        "def constitution : List Article :=",
        "  " + " ++ ".join(l for _, l, _ in MODULES),
        "",
        "def chapters : List (String × List Article) := [",
        ",\n".join(f"  ({lean_str(m)}, {l})" for m, l, _ in MODULES),
        "]",
        "",
        "theorem all_ok : constitution.all Article.ok = true := by",
        "  simp [constitution, " + ", ".join(f"{l}_ok" for _, l, _ in MODULES) + "]",
        "",
        "theorem all_accounted : constitution.all Article.accounted = true := by",
        "  simp [constitution, " + ", ".join(f"{l}_accounted" for _, l, _ in MODULES) + "]",
        "",
        "end Carta",
        "",
    ]
    (ROOT / "LEANacional" / "Const.lean").write_text("\n".join(agg), encoding="utf-8")
    print(f"{total} disposiciones, {nedits} cambios")
    return 0


if __name__ == "__main__":
    sys.exit(main())
