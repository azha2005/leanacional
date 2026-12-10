import LEANacional.Const
import LEANacional.Kernel.Search
/-!
# Dos tercios de quiénes: el art. 30 y el art. 75 inc. 22

El art. 30 pide que la necesidad de la reforma la declare el Congreso «con el
voto de dos terceras partes, al menos, de sus miembros». No dice si son los
miembros presentes o el total. La Constitución usa las dos fórmulas explícitas
(arts. 39, 53, 75, 86) y también la desnuda (arts. 66, 70, 83, 85 y la remoción
del jefe de gabinete en el 101): ver `Findings.a30_no_aclara` y
`Findings.tampoco_aclaran`. Para el art. 30 la duda pesa más que en ningún otro,
porque es la puerta de la reforma (ver `docs/HALLAZGOS.md`).

Con 257 diputados y 72 senadores (tres por cada una de las 23 provincias y la
Ciudad, art. 54), y el quórum del art. 64 (mayoría absoluta de sus miembros):

* lectura estricta, dos tercios del total: 172 diputados y 48 senadores;
* lectura laxa, dos tercios de los presentes en una sesión con quórum justo:
  86 diputados y 25 senadores.

La misma Cámara puede declarar la reforma con 86 votos o necesitar 172.
Y con los 172 y 48 de la lectura estricta el Congreso ya puede, sin Convención,
dar jerarquía constitucional a un tratado de derechos humanos (art. 75 inc. 22).
-/

namespace Carta.Cases.Quorum

cite a30_dos_tercios : a30 at 20261210 says "dos terceras partes, al menos, de sus miembros"
cite a64_quorum : a64 at 20261210 says "Ninguna de ellas entrará en sesión sin la mayoría absoluta de sus miembros"
cite a75_jerarquia : a75 at 20261210 says "requerirán del voto de las dos terceras partes de la totalidad de los miembros de cada Cámara para gozar de la jerarquía constitucional"
cite a54_tres : a54 at 20261210 says "tres senadores por cada provincia y tres por la ciudad de Buenos Aires"

def diputados : Nat := 257
def senadores : Nat := 3 * (23 + 1)

/-- Menor número entero de votos `v` con `v / n ≥ num / den`. -/
def minVotes (num den n : Nat) : Nat := (num * n + (den - 1)) / den

/-- Mayoría absoluta: más de la mitad. -/
def mayoria (n : Nat) : Nat := n / 2 + 1

theorem senado : senadores = 72 := rfl

/-- Lectura estricta: dos tercios del total. -/
theorem estricta : minVotes 2 3 diputados = 172 ∧ minVotes 2 3 senadores = 48 := by decide +kernel

/-- Quórum (art. 64): 129 diputados y 37 senadores. -/
theorem quorum : mayoria diputados = 129 ∧ mayoria senadores = 37 := by decide +kernel

/-- Lectura laxa: dos tercios de los presentes con el quórum justo. -/
theorem laxa : minVotes 2 3 (mayoria diputados) = 86 ∧ minVotes 2 3 (mayoria senadores) = 25 := by decide +kernel

/-- Entre una lectura y la otra hay el doble de votos en Diputados. -/
theorem el_doble : 2 * minVotes 2 3 (mayoria diputados) = minVotes 2 3 diputados := by decide +kernel

/-- La jerarquía constitucional de un tratado (art. 75 inc. 22) pide lo mismo que la lectura estricta del art. 30. -/
theorem tratado_igual_que_reforma :
    minVotes 2 3 diputados = 172 ∧ minVotes 2 3 senadores = 48 := estricta

/-- Para cualquier Cámara con al menos un miembro, la lectura laxa nunca pide más que la estricta. -/
theorem laxa_le_estricta (n : Nat) (h : 1 ≤ n) : minVotes 2 3 (mayoria n) ≤ minVotes 2 3 n := by
  unfold minVotes mayoria
  simp only [show (3 : Nat) - 1 = 2 from rfl]
  omega

/-- Y con 4 a 1.000 miembros pide estrictamente menos (cualquier Cámara real cae en ese rango). -/
theorem laxa_lt_estricta : ∀ n, n < 1001 → 4 ≤ n → minVotes 2 3 (mayoria n) < minVotes 2 3 n := by
  decide +kernel

end Carta.Cases.Quorum
