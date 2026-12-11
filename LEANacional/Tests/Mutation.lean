import LEANacional.Const
/-!
# Prueba de mutaciones del verificador

Cada cambio fechado se estropea de hasta cinco maneras (quitarlo, correr el
corte un byte, cambiar la primera letra de lo que quita o de lo que pone,
aplicarlo dos veces) y el núcleo de Lean comprueba si `Article.ok` lo rechaza.
Un mutante aceptado es un sobreviviente. Copiado de chiLEAN.
-/

namespace Carta.Tests

inductive Mutation | drop | shift | typoOld | typoNew | twice
  deriving Repr, DecidableEq

def Mutation.all : List Mutation := [.drop, .shift, .typoOld, .typoNew, .twice]

/-- Corrupt the first byte of a non-empty `Text`. -/
def spoil (t : Text) : Option Text :=
  if t.len = 0 then none
  else some ⟨t.len, if t.code % 256 = 120 then t.code + 1 else t.code - t.code % 256 + 120⟩

/-- Apply one mutation to a single edit. -/
def Mutation.on : Mutation → Edit → Option (List Edit)
  | .drop, _ => some []
  | .twice, e => some [e, e]
  | .shift, ⟨s, c, d, .splice i o n⟩ => some [⟨s, c, d, .splice (i + 1) o n⟩]
  | .typoOld, ⟨s, c, d, .splice i o n⟩ => (spoil o).map fun o => [⟨s, c, d, .splice i o n⟩]
  | .typoNew, ⟨s, c, d, .splice i o n⟩ => (spoil n).map fun n => [⟨s, c, d, .splice i o n⟩]
  | .typoNew, ⟨s, c, d, .create n⟩ => (spoil n).map fun n => [⟨s, c, d, .create n⟩]
  | _, _ => none

/-- Every single-edit mutant of an article. -/
def mutants (a : Article) : List (Nat × Mutation × Article) :=
  (List.range a.edits.length).flatMap fun k => Mutation.all.filterMap fun m =>
    match a.edits.drop k with
    | e :: rest => (m.on e).map fun es => (k, m, { a with edits := a.edits.take k ++ es ++ rest })
    | [] => none

/-- Mutants accepted by `Article.ok`. -/
def survivors (a : Article) : List (Nat × Mutation) :=
  (mutants a).filterMap fun (k, m, b) => if b.ok then some (k, m) else none

def countIn (as : List Article) (f : Article → Nat) : Nat :=
  (as.map f).foldl (· + ·) 0

def count (f : Article → Nat) : Nat := countIn constitution f

/-- 611 mutantes: tres por cada alta (quitarla, aplicarla dos veces, cambiar su primera letra),
cinco por cada cambio fechado (además, correr el corte un byte y cambiar la primera letra de lo
que quita) y uno menos si el cambio no pone nada (las dos supresiones de «confederada(s)» en 1860)
o no quita nada (el agregado al art. 77). -/
theorem how_many : count (fun a => (mutants a).length) = 611 := by decide +kernel

/-- No sobrevive ninguno. -/
theorem none_survive : count (fun a => (survivors a).length) = 0 := by decide +kernel

end Carta.Tests
