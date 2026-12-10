import LEANacional.Kernel.Cite
/-!
# External statutes (`statute`)

    statute ley22847 "Ley 22.847, art. 3" at 19830712
      source "https://www.argentina.gob.ar/normativa/..." page 1 sha "..."
      text "..."

Enters an external statute as an `Article` so it can be cited, searched, and
amended by `bill` alongside the Constitution.
-/
open Lean Elab Command

namespace Carta

structure SourceNote where
  url : String
  page : Nat
  sha : String
  deriving Repr, Inhabited

structure StatuteRecord where
  name : Name
  title : String
  day : Nat
  source : SourceNote
  deriving Inhabited

initialize statuteExt : SimplePersistentEnvExtension StatuteRecord (Array StatuteRecord) ←
  registerSimplePersistentEnvExtension {
    addEntryFn := Array.push
    addImportedFn := fun xs => xs.foldl (· ++ ·) #[]
  }

syntax (docComment)? "statute " ident str " at " num ppLine &"source " str &" page " num &" sha " str ppLine &"text " str : command

elab_rules : command
  | `($[$doc:docComment]? statute $n $t at $d source $u page $p sha $h text $w) => do
    elabCommand (← `($[$doc:docComment]? def $n : Article where
      id := $t
      title := $t
      chapter := ""
      adopted := none
      edits := [⟨.instrument $t, "", $d, .create (law!$w)⟩]
      today := some (law!$w)))
    modifyEnv (statuteExt.addEntry · {
      name := (← getCurrNamespace) ++ n.getId
      title := t.getString
      day := d.getNat
      source := ⟨u.getString, p.getNat, h.getString⟩
    })

end Carta
