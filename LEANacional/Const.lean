import LEANacional.Const.PrimeraParte
import LEANacional.Const.Legislativo
import LEANacional.Const.Ejecutivo
import LEANacional.Const.Judicial
import LEANacional.Const.Provincias
import LEANacional.Const.Transitorias
/-!
# Constitución de la Nación Argentina (texto vigente)

148 disposiciones (182 cambios fechados). Generado por `tools/gen_lean.py`.
-/

namespace Carta

def constitution : List Article :=
  primeraParte ++ legislativo ++ ejecutivo ++ judicial ++ provincias ++ transitorias

def chapters : List (String × List Article) := [
  ("PrimeraParte", primeraParte),
  ("Legislativo", legislativo),
  ("Ejecutivo", ejecutivo),
  ("Judicial", judicial),
  ("Provincias", provincias),
  ("Transitorias", transitorias)
]

theorem all_ok : constitution.all Article.ok = true := by
  simp [constitution, primeraParte_ok, legislativo_ok, ejecutivo_ok, judicial_ok, provincias_ok, transitorias_ok]

theorem all_accounted : constitution.all Article.accounted = true := by
  simp [constitution, primeraParte_accounted, legislativo_accounted, ejecutivo_accounted, judicial_accounted, provincias_accounted, transitorias_accounted]

end Carta
