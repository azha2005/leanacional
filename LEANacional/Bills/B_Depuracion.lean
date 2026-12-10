import LEANacional.Lang.Lint
import LEANacional.Charter
/-!
# Proyecto de depuración: transitorias vencidas y erratas

* Deroga las trece disposiciones transitorias vencidas (ver `Cases.TextoMuerto`).
* Corrige «totalidad da los» y «rentas da la» (arts. 75 inc. 24 y 99 inc. 10).
* «Undécimo» no hace falta corregirlo: la undécima se deroga.

Por el art. 30 esto solo lo puede hacer una Convención. `#lint` muestra qué
referencias quedan colgadas y `#test`, que no cae ninguna prueba.
-/
namespace Carta

bill Depuracion "Depuración: deroga las transitorias vencidas y corrige erratas" at 20270101 where
  clause "1" strike t3
  clause "2" strike t4
  clause "3" strike t5
  clause "4" strike t8
  clause "5" strike t9
  clause "6" strike t10
  clause "7" strike t11
  clause "8" strike t12
  clause "9" strike t13
  clause "10" strike t14
  clause "11" strike t15
  clause "12" strike t16
  clause "13" strike t17
  clause "14" in a75 replace "totalidad da los miembros" with "totalidad de los miembros"
  clause "15" in a99 replace "rentas da la Nación" with "rentas de la Nación"

#lint Depuracion
#test Depuracion

end Carta
