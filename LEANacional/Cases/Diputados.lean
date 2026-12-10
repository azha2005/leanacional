import LEANacional.Const
import LEANacional.Kernel.Search
/-!
# ¿Cuántos diputados manda el art. 45?

«El número de representantes será de uno por cada treinta y tres mil habitantes
o fracción que no baje de dieciséis mil quinientos. Después de la realización
de cada censo, el Congreso fijará la representación con arreglo al mismo,
pudiendo aumentar pero no disminuir la base expresada para cada diputado.»

La base de 33.000 es de 1898. La Cámara de hoy (257) sale de la Ley 22.847 de
1983 (base 161.000, fracción 80.500, más tres por distrito, mínimo cinco y
ningún distrito por debajo de lo que tenía), con el censo de 1980.

Población: censo 2022 en viviendas particulares por distrito (suma de los radios
de CONICET, 45.618.784 habitantes; el total oficial de INDEC, que suma viviendas
colectivas y situación de calle, es mayor). Mismos números que
`analisis/uninominal/reparto.py` del proyecto de atlas.

Lo que Lean prueba es la aritmética de cada regla con esas poblaciones; que la
regla sea la del texto es nuestra lectura.
-/

namespace Carta.Cases.Diputados

cite a45_base : a45 at 20261210 says "uno por cada treinta y tres mil habitantes o fracción que no baje de dieciséis mil quinientos"
cite a45_censo : a45 at 20261210 says "Después de la realización de cada censo, el Congreso fijará la representación con arreglo al mismo, pudiendo aumentar pero no disminuir la base expresada para cada diputado"

/-- Distrito, población 2022 (viviendas particulares) y bancas que tiene hoy. -/
def distritos : List (String × Nat × Nat) := [
  ("Capital Federal", 3095454, 25), ("Buenos Aires", 17408906, 70), ("Catamarca", 427625, 5),
  ("Córdoba", 3812064, 18), ("Corrientes", 1209671, 7), ("Chaco", 1124603, 7),
  ("Chubut", 589454, 5), ("Entre Ríos", 1415097, 9), ("Formosa", 605507, 5),
  ("Jujuy", 809364, 6), ("La Pampa", 359193, 5), ("La Rioja", 382453, 5),
  ("Mendoza", 2030773, 10), ("Misiones", 1273347, 7), ("Neuquén", 708578, 5),
  ("Río Negro", 747697, 5), ("Salta", 1434225, 7), ("San Juan", 819445, 6),
  ("San Luis", 540548, 5), ("Santa Cruz", 335677, 5), ("Santa Fe", 3519059, 19),
  ("Santiago del Estero", 1057749, 7), ("Tucumán", 1727337, 9), ("Tierra del Fuego", 184958, 5)]

/-- Uno por cada `base` habitantes o fracción que no baje de `frac`. -/
def bancas (base frac pob : Nat) : Nat := pob / base + (if frac ≤ pob % base then 1 else 0)

def suma (f : Nat × Nat → Nat) : Nat := (distritos.map (fun (_, p, h) => f (p, h))).foldl (· + ·) 0

theorem hoy : suma (fun (_, h) => h) = 257 := by decide +kernel
theorem poblacion : suma (fun (p, _) => p) = 45618784 := by decide +kernel

/-- El art. 45 al pie de la letra: 1.385 diputados. -/
theorem art45_literal : suma (fun (p, _) => bancas 33000 16500 p) = 1385 := by decide +kernel

/-- La Ley 22.847 con el censo 2022, sin la garantía de 1983: 358. -/
theorem ley22847_sin_garantia : suma (fun (p, _) => max (bancas 161000 80500 p + 3) 5) = 358 := by decide +kernel

/-- Con la garantía (ningún distrito baja de lo que tiene): 361. -/
theorem ley22847_con_garantia : suma (fun (p, h) => max (max (bancas 161000 80500 p + 3) 5) h) = 361 := by decide +kernel

/-- Sin sumar tres por distrito ni piso, la base que deja la Cámara en 257 o menos ronda los 177.000
habitantes: con 176.000 todavía sobran bancas. -/
theorem base_257 :
    suma (fun (p, _) => bancas 177000 88500 p) ≤ 257 ∧
    257 < suma (fun (p, _) => bancas 176000 88000 p) := by decide +kernel

/-- La Capital tiene hoy 25 bancas; con la regla de 1983 y el censo 2022, sin garantía, le tocarían 22. -/
theorem capital : max (bancas 161000 80500 3095454 + 3) 5 = 22 := by decide +kernel

/-- Art. 46: el reparto de 1853 suma 50 diputados en 14 provincias. -/
def primeraLegislatura : List (String × Nat) := [
  ("Buenos Aires", 12), ("Córdoba", 6), ("Catamarca", 3), ("Corrientes", 4), ("Entre Ríos", 2),
  ("Jujuy", 2), ("Mendoza", 3), ("La Rioja", 2), ("Salta", 3), ("Santiago", 4), ("San Juan", 2),
  ("Santa Fe", 2), ("San Luis", 2), ("Tucumán", 3)]
theorem primera_legislatura : primeraLegislatura.length = 14 ∧
    (primeraLegislatura.map (·.2)).foldl (· + ·) 0 = 50 := by decide +kernel
cite a46_reparto : a46 at 20261210 says "por la provincia de Buenos Aires doce: por la de Córdoba seis: por la de Catamarca tres: por la de Corrientes cuatro: por la de Entre Ríos dos: por la de Jujuy dos: por la de Mendoza tres: por la de La Rioja dos: por la de Salta tres: por la de Santiago cuatro: por la de San Juan dos: por la de Santa Fe dos: por la de San Luis dos: y por la de Tucumán tres."

end Carta.Cases.Diputados
