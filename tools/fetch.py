#!/usr/bin/env python3
"""Baja el texto oficial de la Constitución Nacional (Ley 24.430) de InfoLEG.

Guarda el HTML tal cual en fuentes/infoleg_24430.html y anota su SHA-256 en
data/MANIFEST.json. No toca el texto: la normalización está en tools/parse.py.

    python tools/fetch.py            # baja si no está
    python tools/fetch.py --force    # vuelve a bajar y avisa si cambió
"""

from __future__ import annotations

import datetime as dt
import hashlib
import json
import sys
import urllib.request
from pathlib import Path

ROOT = Path(__file__).resolve().parent.parent
FUENTES = ROOT / "fuentes"
MANIFEST = ROOT / "data" / "MANIFEST.json"

SOURCES = {
    "infoleg_24430": {
        "url": "https://servicios.infoleg.gob.ar/infolegInternet/anexos/0-4999/804/norma.htm",
        "file": "infoleg_24430.html",
        "what": "Ley 24.430 (texto oficial de la Constitución Nacional, sancionada 15-dic-1994, "
                "promulgada 3-ene-1995), versión de InfoLEG (Ministerio de Justicia).",
        "encoding": "cp1252",
    },
}

UA = "Mozilla/5.0 (LEANacional; texto constitucional)"


def sha256(b: bytes) -> str:
    return hashlib.sha256(b).hexdigest()


def main() -> int:
    force = "--force" in sys.argv
    FUENTES.mkdir(exist_ok=True)
    MANIFEST.parent.mkdir(exist_ok=True)
    man = json.loads(MANIFEST.read_text(encoding="utf-8")) if MANIFEST.exists() else {"sources": {}}
    for key, src in SOURCES.items():
        path = FUENTES / src["file"]
        if path.exists() and not force:
            data = path.read_bytes()
        else:
            req = urllib.request.Request(src["url"], headers={"User-Agent": UA})
            with urllib.request.urlopen(req, timeout=60) as r:
                data = r.read()
            old = man["sources"].get(key, {}).get("sha256")
            if old and old != sha256(data):
                print(f"AVISO: {key} cambió en el sitio ({old[:12]} -> {sha256(data)[:12]})")
            path.write_bytes(data)
            man["sources"].setdefault(key, {})["fetched"] = dt.date.today().isoformat()
        entry = man["sources"].setdefault(key, {})
        entry.update({k: v for k, v in src.items()})
        entry["bytes"] = len(data)
        entry["sha256"] = sha256(data)
        print(f"{key}: {len(data)} bytes, sha256 {entry['sha256']}")
    MANIFEST.write_text(json.dumps(man, ensure_ascii=False, indent=1) + "\n", encoding="utf-8")
    return 0


if __name__ == "__main__":
    sys.exit(main())
