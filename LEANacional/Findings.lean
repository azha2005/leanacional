import LEANacional.Const
import LEANacional.Lang.Statute
import LEANacional.Kernel.Search
/-!
# Hallazgos comprobados en el texto vigente (InfoLEG, 10-dic-2026)

Cada cita está byte a byte en el texto oficial (Ley 24.430, versión InfoLEG)
el día indicado: si un byte difiere, el archivo no compila. Lo que Lean prueba
son las palabras; lo que significan (si una frase está vencida, si dos reglas
chocan) es una lectura, y se dice cuál en `docs/HALLAZGOS.md`.
-/

namespace Carta.Findings

/-! ## Erratas del texto oficial (según InfoLEG; falta cotejar con el Boletín Oficial) -/

/-- Art. 75 inc. 24: «da» por «de». -/
cite errata_da_75 : a75 at 20261210 says "la mayoría absoluta de la totalidad da los miembros de cada Cámara"
/-- Art. 99 inc. 10: otra vez «da» por «de». -/
cite errata_da_99 : a99 at 20261210 says "la recaudación de las rentas da la Nación"
/-- El art. 99 no dice «rentas de la Nación» en ninguna parte. -/
theorem errata_da_no_de : a99.speaks 20261210 law!"rentas de la Nación" = false := by
  decide +kernel

/-- Art. 75 inc. 17: «personería Jurídica», con mayúscula en medio de la oración. -/
cite errata_juridica_75 : a75 at 20261210 says "reconocer la personería Jurídica de sus comunidades"

/-- La undécima disposición transitoria es la única en masculino: «Undécimo». -/
cite errata_undecimo : t11 at 20261210 says "Undécimo. La caducidad"

/-- Duodécima: falta la puntuación entre «1995» y «hasta esa fecha». -/
cite errata_t12 : t12 at 20261210 says "será designado por primera vez el 8 de julio de 1995 hasta esa fecha sus facultades"

/-- Decimoquinta, tercer párrafo: termina sin punto. -/
cite errata_t15 : t15 at 20261210 says "a partir de la vigencia de esta Constitución\nHasta tanto"

/-- Decimosexta: el último párrafo termina sin punto. -/
cite t16_final : t16 at 20261210 says "disponen lo necesario para que sus miembros y funcionarios juren esta Constitución"
theorem errata_t16 : t16.speaks 20261210 law!"juren esta Constitución." = false := by
  decide +kernel

/-! ## El párrafo del art. 77 que fijó una ley

El art. 2 de la Ley 24.430 declara incluido como «Artículo 77, segunda parte»
un párrafo aprobado por la Convención el 1-ago-1994. Se carga como `statute`
(el texto de la ley, del mismo HTML de InfoLEG) y se citan sus palabras. Que
el texto publicado en agosto de 1994 no lo traía es una deducción de ese art. 2:
falta verlo en el Boletín Oficial del 23-ago-1994. En el modelo el párrafo
entra el 10-ene-1995 (`tools/gen_lean.py`), pero eso es una decisión del
generador, no algo que Lean pruebe de la fuente. -/

statute ley24430_art2 "Ley 24.430, art. 2" at 19950110
  source "https://servicios.infoleg.gob.ar/infolegInternet/anexos/0-4999/804/norma.htm" page 1 sha "b9d72e39fce3248bb5d098db54e98dc46be738b7464ab2752c02908f0a577fd8"
  text "ARTICULO 2º.- El texto transcripto en el Artículo 1º de la presente ley incluye todas las disposiciones constitucionales sancionadas por la Convención Nacional Constituyente reunida en las ciudades de Santa Fe y Paraná en el año 1994, comprendiendo como Artículo 77, segunda parte, la aprobada en la sesión del primero de agosto de 1994 que expresa:\n\"Los proyectos de ley que modifiquen el régimen electoral y de partidos políticos deberán ser aprobados por mayoría absoluta del total de los miembros de las Cámaras\"."

cite ley24430_incluye : ley24430_art2 at 19950110 says "incluye todas las disposiciones constitucionales sancionadas por la Convención Nacional Constituyente"
cite ley24430_art77 : ley24430_art2 at 19950110 says "comprendiendo como Artículo 77, segunda parte, la aprobada en la sesión del primero de agosto de 1994"
/-- Las palabras que la ley transcribe son las que hoy están en el art. 77. -/
theorem ley_y_constitucion_coinciden :
    ley24430_art2.speaks 19950110 law!"Los proyectos de ley que modifiquen el régimen electoral y de partidos políticos deberán ser aprobados por mayoría absoluta del total de los miembros de las Cámaras" = true ∧
    a77.speaks 20261210 law!"Los proyectos de ley que modifiquen el régimen electoral y de partidos políticos deberán ser aprobados por mayoría absoluta del total de los miembros de las Cámaras." = true := by
  decide +kernel
cite a30_convencion : a30 at 20261210 says "pero no se efectuará sino por una Convención convocada al efecto"

/-! ## Restos de 1853 que siguen vigentes -/

/-- Art. 46: el reparto de diputados «para la primera Legislatura» (1854). -/
cite a46_primera_legislatura : a46 at 20261210 says "Los diputados para la primera Legislatura se nombrarán en la proporción siguiente: por la provincia de Buenos Aires doce"
/-- Art. 46 nombra catorce provincias: ninguna de las nueve que se crearon desde 1951. -/
theorem a46_sin_provincias_nuevas :
    ([law!"Chaco", law!"Misiones", law!"Formosa", law!"Pampa", law!"Neuquén", law!"Río Negro",
      law!"Chubut", law!"Santa Cruz", law!"Tierra del Fuego"].all (fun q => !a46.speaks 20261210 q)) = true := by
  decide +kernel
/-- Art. 46 dice «Santiago», sin «del Estero». -/
theorem a46_santiago : a46.speaks 20261210 law!"por la de Santiago cuatro" = true ∧
    a46.speaks 20261210 law!"Estero" = false := by
  decide +kernel
cite a47_segunda_legislatura : a47 at 20261210 says "Para la segunda Legislatura deberá realizarse el censo general"
cite a49_por_esta_vez : a49 at 20261210 says "Por esta vez las Legislaturas de las provincias reglarán"
cite a50_sorteo : a50 at 20261210 says "los nombrados para la primera Legislatura, luego que se reúnan, sortearán"
cite a112_primera_instalacion : a112 at 20261210 says "En la primera instalación de la Corte Suprema"
cite a15_esclavos : a15 at 20261210 says "los pocos que hoy existen quedan libres desde la jura de esta Constitución; y una ley especial reglará las indemnizaciones"
cite a31_pacto_1859 : a31 at 20261210 says "salvo para la provincia de Buenos Aires, los tratados ratificados después del Pacto de 11 de noviembre de 1859"
/-- Art. 55: para ser senador hay que tener una renta en una moneda que dejó de existir en 1881. -/
cite a55_pesos_fuertes : a55 at 20261210 says "disfrutar de una renta anual de dos mil pesos fuertes o de una entrada equivalente"
cite a25_inmigracion_europea : a25 at 20261210 says "El Gobierno federal fomentará la inmigración europea"
cite a69_pena_de_muerte : a69 at 20261210 says "algún crimen que merezca pena de muerte, infamante, u otra aflictiva"
cite a73_eclesiasticos : a73 at 20261210 says "Los eclesiásticos regulares no pueden ser miembros del Congreso"

/-! ## Juicio por jurados: tres artículos desde 1853 -/

cite jurados_24 : a24 at 20261210 says "el establecimiento del juicio por jurados"
cite jurados_75 : a75 at 20261210 says "las que requiera el establecimiento del juicio por jurados"
cite jurados_118 : a118 at 20261210 says "se terminarán por jurados, luego que se establezca en la República esta institución"

/-! ## Plazos de 1994 -/

cite t3_dieciocho_meses : t3 at 20261210 says "deberá ser aprobada dentro de los dieciocho meses de esta sanción"
cite t6_coparticipacion_1996 : t6 at 20261210 says "serán establecidos antes de la finalización del año 1996"
/-- El congelamiento de la sexta sigue «hasta el dictado del mencionado régimen». -/
cite t6_congelamiento : t6 at 20261210 says "tampoco podrá modificarse en desmedro de las provincias la distribución de recursos vigente a la sanción de esta reforma y en ambos casos hasta el dictado del mencionado régimen de coparticipación"
cite t15_jefe_1995 : t15 at 20261210 says "El jefe de Gobierno será elegido durante el año mil novecientos noventa y cinco."
cite t15_270_dias : t15 at 20261210 says "deberá ser sancionada dentro del plazo de doscientos setenta días"
cite t4_2001 : t4 at 20261210 says "durarán hasta el nueve de diciembre del dos mil uno"
cite t10_1999 : t10 at 20261210 says "se extinguirá el 10 de diciembre de 1999"

/-! ## ¿Dos tercios de quiénes? -/

/-- Art. 30 pide «dos terceras partes, al menos, de sus miembros», sin decir si son los presentes o el total. -/
cite a30_dos_tercios : a30 at 20261210 says "con el voto de dos terceras partes, al menos, de sus miembros"
theorem a30_no_aclara :
    a30.speaks 20261210 law!"presentes" = false ∧
    a30.speaks 20261210 law!"totalidad" = false ∧
    a30.speaks 20261210 law!"total de" = false := by
  decide +kernel
/-- Otros artículos sí lo aclaran, de las dos maneras. -/
theorem otros_aclaran :
    a53.speaks 20261210 law!"dos terceras partes de sus miembros presentes" = true ∧
    a86.speaks 20261210 law!"dos terceras partes de los miembros presentes" = true ∧
    a75.speaks 20261210 law!"dos terceras partes de la totalidad de los miembros de cada Cámara" = true ∧
    a39.speaks 20261210 law!"mayoría absoluta de la totalidad de los miembros de cada Cámara" = true := by
  decide +kernel
/-- Y otros tampoco: la misma fórmula sin «presentes» ni «totalidad» está en artículos de 1853
(66, 70, 83: «dos tercios de votos») y de 1994 (85; 101, para remover al jefe de gabinete). -/
theorem tampoco_aclaran :
    a66.speaks 20261210 law!"podrá con dos tercios de votos, corregir" = true ∧
    a70.speaks 20261210 law!"podrá cada Cámara, con dos tercios de votos, suspender" = true ∧
    a83.speaks 20261210 law!"si lo confirma por mayoría de dos tercios de votos" = true ∧
    a85.speaks 20261210 law!"deberá ser aprobada por mayoría absoluta de los miembros de cada Cámara" = true ∧
    a101.speaks 20261210 law!"ser removido por el voto de la mayoría absoluta de los miembros de cada una de las Cámaras" = true := by
  decide +kernel
/-- En el art. 101 la interpelación sí dice «totalidad»; la remoción, dos líneas después, no. -/
theorem a101_dos_formulas :
    a101.speaks 20261210 law!"por el voto de la mayoría absoluta de la totalidad de los miembros de cualquiera de las Cámaras" = true := by
  decide +kernel

/-! ## «Presidente de la República» y «Presidente de la Nación» -/

/-- El título del cargo es «Presidente de la Nación Argentina» (art. 87); tres disposiciones dicen
«de la República». El art. 35 permite usar los dos nombres, así que no es un choque: es una huella
de cuándo se escribió cada frase (1853, 1860 y 1994). -/
cite a87_titulo : a87 at 20261210 says "con el título de \"Presidente de la Nación Argentina\""
theorem presidente_de_la_republica :
    a23.speaks 20261210 law!"presidente de la República" = true ∧
    a75.speaks 20261210 law!"presidente o vicepresidente de la República" = true ∧
    t12.speaks 20261210 law!"Presidente de la República" = true := by
  decide +kernel

end Carta.Findings
