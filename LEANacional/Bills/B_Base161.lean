import LEANacional.Lang.Lint
import LEANacional.Charter
/-!
# Proyecto: llevar al art. 45 la base de la Ley 22.847

El art. 45 deja que el Congreso aumente la base de 33.000 habitantes por
diputado; la Ley 22.847 (1983) la llevó a 161.000. Este proyecto escribe esa
base en la Constitución. La prueba `base_33000` cae, como corresponde.
-/
namespace Carta

bill Base161 "Base de 161.000 habitantes por diputado en el art. 45" at 20270101 where
  clause "único" in a45 replace "uno por cada treinta y tres mil habitantes o fracción que no baje de dieciséis mil quinientos" with "uno por cada ciento sesenta y un mil habitantes o fracción que no baje de ochenta mil quinientos"

#lint Base161
#test Base161

end Carta
