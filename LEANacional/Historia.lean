import LEANacional.Const
import LEANacional.Lang.Statute
import LEANacional.Kernel.Search
/-!
# La Primera Parte desde 1853 (fase 2, piloto)

El preámbulo, los arts. 1 a 35 y el 14 bis ya no nacen en 1994: nacen el día
de su sanción y llevan cada reforma como un cambio fechado (`tools/historia.py`,
`data/historia/primera_parte.json`). El texto de cada época se obtiene deshaciendo
las reformas sobre el de hoy, en la ortografía y la puntuación de hoy, y se cotejó
palabra por palabra con las imágenes de los originales (ver `docs/HISTORIA.md`):

* 1853: el manuscrito (HCDN, *Textos de la Constitución Nacional de 1853*;
  Ravignani, *Asambleas Constituyentes Argentinas*, t. VI, 2.ª parte, facsímil y
  transcripción, p. 793 y ss.);
* 1860: el Códice de las reformas del 23 de septiembre y el texto concordado del 25,
  en el Registro Nacional (n.º 5208 y 5209) y en la edición oficial de 1898
  (*Convención Nacional de 1898. Antecedentes*, p. 626-632);
* 1866: la reforma del art. 4 (Registro Nacional, n.º 6680);
* 1994: el Boletín Oficial N.º 27.959 (23-ago-1994) y la Ley 24.430.

Lo que sigue son las palabras que Lean comprueba en cada fecha.
-/

namespace Carta

/-! ## 1860: cambios del texto concordado que ninguna reforma del Códice pide

El Códice del 23 de septiembre enumera 22 reformas. El texto concordado dos
días después trae, además del cambio de «Confederación» por «Nación» y de la
renumeración, cinco palabras distintas que el Códice no pide: arts. 4 (el año en
letras), 16, 18, 31 y 33. -/

/-- Art. 16: «consideración» (manuscrito de 1853 y transcripción de Ravignani)
pasa a «condición» (Registro Nacional, edición de 1898). El Códice no menciona el art. 16. -/
theorem a16_consideracion_condicion :
    a16.speaks 18530501 law!"sin otra consideración que la idoneidad" = true ∧
    a16.speaks 18600925 law!"sin otra condición que la idoneidad" = true ∧
    a16.speaks 18600924 law!"sin otra consideración que la idoneidad" = true := by
  decide +kernel

/-- Art. 18: en 1853 «Quedan abolidas ... las ejecuciones a lanza o cuchillo»; la
reforma 7ª quita las ejecuciones y el texto concordado pasa a «abolidos». -/
theorem a18_abolidas_abolidos :
    a18.speaks 18530501 law!"Quedan abolidas para siempre" = true ∧
    a18.speaks 18530501 law!"las ejecuciones a lanza o cuchillo" = true ∧
    a18.speaks 18600925 law!"Quedan abolidos para siempre" = true ∧
    a18.speaks 18600925 law!"lanza" = false := by
  decide +kernel

/-- Art. 33: el Códice lo sanciona con «entendidas»; el texto concordado, con «entendidos». -/
theorem a33_entendidas_entendidos :
    a33.speaks 18600922 law!"Las declaraciones" = false ∧
    a33.speaks 18600923 law!"no serán entendidas como negación" = true ∧
    a33.speaks 18600925 law!"no serán entendidos como negación" = true := by
  decide +kernel

/-! ## 1853 y 1860: lo que se reformó -/

/-- Art. 30 de 1853: no se podía reformar hasta diez años después de jurada.
La reforma de 1860 se hizo con ese texto vigente, siete años después. -/
theorem a30_diez_anios :
    a30.speaks 18600922 law!"pasados diez años desde el día en que la juren los Pueblos" = true ∧
    a30.speaks 18600923 law!"pasados diez años" = false := by
  decide +kernel

/-- Art. 3: en 1853 la capital era Buenos Aires; desde 1860, la ciudad que declare una ley. -/
theorem a3_capital :
    a3.speaks 18530501 law!"residen en la ciudad de Buenos Aires, que se declara Capital de la Confederación" = true ∧
    a3.speaks 18600923 law!"residen en la ciudad que se declare Capital de la República" = true := by
  decide +kernel

/-- Art. 6: la intervención federal de 1853 («con requisición ... o sin ella») y la de 1860. -/
theorem a6_intervencion :
    a6.speaks 18530501 law!"con requisición de las Legislaturas o gobernadores provinciales, o sin ella" = true ∧
    a6.speaks 18600923 law!"para garantir la forma republicana de gobierno, o repeler invasiones exteriores" = true := by
  decide +kernel

/-- Art. 4: los derechos de exportación «hasta 1866». El Códice lo escribe con cifras y
remite al art. 64; el texto concordado pone el año en letras y el número de inciso de la
nueva numeración (67). La reforma del 12 de septiembre de 1866 lo suprime. -/
theorem a4_exportacion :
    a4.speaks 18600923 law!"hasta 1866, con arreglo a lo estatuido en el inciso 1º del artículo 64" = true ∧
    a4.speaks 18600925 law!"hasta mil ochocientos sesenta y seis, con arreglo a lo estatuido en el inciso 1º del artículo 67" = true ∧
    a4.speaks 18660912 law!"hasta mil" = false := by
  decide +kernel

/-- El preámbulo: «Confederación Argentina» hasta el texto concordado de 1860. -/
theorem preambulo_confederacion :
    preambulo.speaks 18530501 law!"pueblo de la Confederación Argentina" = true ∧
    preambulo.speaks 18600925 law!"Confederación" = false := by
  decide +kernel

/-- En el modelo, después de 1860 la Primera Parte de 1853 cambia solo en el art. 4 (1866),
el 14 bis (1957) y el art. 34 (1994). Lean comprueba lo que dicen los datos; que no haya
otros cambios en las fuentes lo respalda el cotejo de `docs/HISTORIA.md`, no esta prueba. -/
theorem despues_de_1860 :
    (primeraParte.filter (fun a => a.edits.any (fun e => decide (18600925 < e.day) && decide (e.day ≤ 19940823))
      && !(a.edits.any (fun e => decide (e.day ≥ 19940824))))).map (·.id) = ["4", "14bis", "34"] := by
  decide +kernel

/-! ## 1994: el art. 34, que la Ley 24.309 prohibía tocar -/

statute ley24309_art7 "Ley 24.309, art. 7" at 19931229
  source "https://www.hcdn.gob.ar/_ext/www3.hcdn.gob.ar/reforma_constitucional/documentos/Ley_n24309.pdf" page 10 sha "6f7131967ad2714537ebb335bb7e91012fc403735b8065d3ee1572c1b2a6bad5"
  text "ARTICULO 7º-La Convención Constituyente no podrá introducir modificación alguna a las Declaraciones, Derechos y Garantías contenidos en el Capítulo Unico de la Primera Parte de la Constitución Nacional."

cite ley24309_sin_modificacion : ley24309_art7 at 19931229 says "no podrá introducir modificación alguna a las Declaraciones, Derechos y Garantías"

/-- Art. 34: «se encuentre» desde 1860 hasta la publicación de agosto de 1994; desde
entonces «se encuentren». Lean comprueba las palabras en cada fecha. Que sea el único
cambio de palabras de 1994 en los arts. 1 a 35 sale del cotejo (`tools/silenciosos.py` y
las imágenes del Boletín). Que se registre como diferencia de edición (`Source.print`)
es una decisión del modelo: no consta si lo cambió la Convención o la imprenta. -/
theorem a34_encuentren :
    a34.speaks 18600923 law!"en que accidentalmente se encuentre." = true ∧
    a34.speaks 19940822 law!"en que accidentalmente se encuentre." = true ∧
    a34.speaks 20261210 law!"en que accidentalmente se encuentren." = true ∧
    a34.edits.getLast?.map (·.source) = some .print := by
  decide +kernel

/-! ## Art. 31: «ellas» en 1853 y en el Boletín de 1994, «ella» en 1860 y en la Ley 24.430

El manuscrito de 1853 dice «obligadas a conformarse a ellas» (también la transcripción de
Ravignani); el texto concordado de 1860 (Registro Nacional y edición de 1898), la edición
del Congreso de 1992 y la Ley 24.430 dicen «a ella». El suplemento del Boletín Oficial del
23-ago-1994 vuelve a imprimir «ellas». Se carga el párrafo del Boletín (leído de la imagen,
p. 2) como testigo; el texto legal sigue el de la Ley 24.430. -/

statute bo27959_art31 "Boletín Oficial N.º 27.959, art. 31" at 19940823
  source "https://www.hcdn.gob.ar/_ext/www3.hcdn.gob.ar/reforma_constitucional/documentos/Boletin_Oficial_n27959.pdf" page 2 sha "5c64442b40ddeec1b5d4525a996d248fbf0082d085c17383516a5218f2864581"
  text "Artículo 31.- Esta Constitución, las leyes de la Nación que en su consecuencia se dicten por el Congreso y los tratados con las potencias extranjeras son la ley suprema de la Nación; y las autoridades de cada provincia están obligadas a conformarse a ellas, no obstante cualquiera disposición en contrario que contengan las leyes o constituciones provinciales, salvo para la provincia de Buenos Aires, los tratados ratificados después del Pacto de 11 de noviembre de 1859."

theorem a31_ellas_ella :
    bo27959_art31.speaks 19940823 law!"obligadas a conformarse a ellas," = true ∧
    a31.speaks 20261210 law!"obligadas a conformarse a ella," = true ∧
    a31.speaks 18530501 law!"obligadas a conformarse a ellas," = true ∧
    a31.speaks 18600925 law!"obligadas a conformarse a ella," = true := by
  decide +kernel

end Carta
