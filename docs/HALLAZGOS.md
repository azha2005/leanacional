# Hallazgos

**Lean** quiere decir que el núcleo de Lean prueba que esas palabras están (o no
están) en el texto vigente, o que la cuenta da lo que dice. **Lectura** quiere
decir que lo que significan, o un hecho de afuera del texto (una ley que se
dictó tarde, una elección), lo pusimos nosotros: las citas están comprobadas,
la interpretación no. Ningún abogado revisó estas lecturas.

Texto: Ley 24.430 en InfoLEG, bajado el 10-dic-2026 (`data/MANIFEST.json`).

## 1. Un décimo del texto ya se cumplió o venció

1.244 de 12.396 palabras (10,0 %; 7.676 de 79.367 bytes). En Chile, chiLEAN
mide 48 %. `Cases/TextoMuerto.lean`.

- **13 de las 17 disposiciones transitorias** regulan cosas que ya pasaron:
  la ley de iniciativa popular a sancionar en 18 meses (tercera), los senadores
  de 1995 a 2001 elegidos por las legislaturas (cuarta y quinta), la caducidad
  de la legislación delegada en 1999 (octava), el mandato de Menem como primer
  período (novena), el de 1995 a 1999 (décima), el jefe de gabinete desde el
  8-jul-1995 (duodécima), etcétera. Siguen operando la primera (Malvinas), la
  segunda (acciones positivas), la sexta (el congelamiento hasta la ley de
  coparticipación) y la séptima (Congreso y Capital). Lectura.
- **El art. 46 entero** reparte los diputados «para la primera Legislatura»
  de 1854: 50 en 14 provincias. No nombra ninguna de las nueve provincias que
  se crearon desde 1951 y dice «Santiago» por Santiago del Estero. Lean.
- **Otros restos de 1853 y 1860**: el censo «para la segunda Legislatura»
  (art. 47), «Por esta vez las Legislaturas» (art. 49), el sorteo de los
  primeros diputados (art. 50), la primera instalación de la Corte (art. 112),
  la indemnización por los esclavos liberados «desde la jura de esta
  Constitución» (art. 15) y la excepción para Buenos Aires de los tratados
  posteriores al Pacto del 11 de noviembre de 1859 (art. 31). Lean las citas,
  lectura que estén cumplidas.

## 2. El art. 45 manda 1.385 diputados

«Uno por cada treinta y tres mil habitantes o fracción que no baje de
dieciséis mil quinientos». Con el censo 2022 (población en viviendas
particulares por distrito) eso da **1.385** bancas; hay 257. El mismo artículo
deja aumentar la base, y la Ley 22.847 (1983) la llevó a 161.000 más tres por
distrito con mínimo de cinco: aplicada al censo 2022 da **358**, o **361** si
ningún distrito baja de lo que tiene. Sin los tres por distrito, la base que
deja la Cámara en 257 ronda los 177.000. Lean (la aritmética); lectura (que la
regla de la ley sea esa). `Cases/Diputados.lean`.

El art. 45 también dice que «después de la realización de cada censo, el
Congreso fijará la representación». Desde 1983 hubo censos en 1991, 2001, 2010
y 2022, y el reparto sigue siendo el de 1983 (más Tierra del Fuego). Lectura.

## 3. ¿Dos tercios de quiénes?

El art. 30 pide «dos terceras partes, al menos, de sus miembros» para declarar
la necesidad de la reforma. No dice «presentes» ni «totalidad». La
Constitución usa tres fórmulas: «presentes» (arts. 53, 86), «totalidad» o
«total» (arts. 39, 75, 77) y la desnuda, que no dice sobre quiénes se cuenta.
Esa última está en artículos de 1853 (66, 70 y 83: «dos tercios de votos») y
de 1994: la ley de la Auditoría General (art. 85) y la remoción del jefe de
gabinete (art. 101), dos líneas después de una interpelación que sí dice
«totalidad». Lean.

Con 257 diputados y 72 senadores, la lectura estricta pide **172 y 48**; la
laxa, dos tercios de los presentes con el quórum justo del art. 64, **86 y 25**:
la mitad. Con los mismos 172 y 48 el Congreso solo, sin Convención, puede dar
jerarquía constitucional a un tratado de derechos humanos (art. 75 inc. 22).
Lean (la aritmética, y que la laxa pide menos en cualquier Cámara de 4 a 1.000
miembros). La duda se discutió al declarar la necesidad de la reforma de 1949
(Ley 13.233). Lectura, por cotejar. `Cases/Quorum.lean`.

## 4. Un párrafo de la Constitución lo fijó una ley

El art. 2 de la Ley 24.430 (sancionada el 15-dic-1994) dice que el texto
oficial incluye «como Artículo 77, segunda parte» un párrafo aprobado por la
Convención el 1-ago-1994: las leyes electorales y de partidos necesitan
mayoría absoluta del total de cada Cámara. La Constitución la reforma una
Convención (art. 30); este párrafo quedó en el texto oficial por una ley del
Congreso. Lean: el art. 2 de la ley está cargado como `statute` y se citan sus
palabras, que coinciden con las del art. 77 de hoy
(`Findings.ley_y_constitucion_coinciden`). Lectura: que el texto publicado en
agosto de 1994 no lo traía se deduce de ese art. 2; falta verlo en el Boletín
Oficial del 23-ago-1994. En el modelo el párrafo entra el 10-ene-1995, pero eso
lo decide el generador.

## 5. Plazos de 1994 que vencieron sin cumplirse

- **Coparticipación**: la sexta transitoria manda establecer el régimen del
  art. 75 inc. 2 «antes de la finalización del año 1996». No se dictó: rige la
  Ley 23.548 de 1988. Su congelamiento («hasta el dictado del mencionado
  régimen») sigue vigente treinta años después. Lean la cita; lectura el resto.
- **Jefe de Gobierno porteño**: la decimoquinta dice «será elegido durante el
  año mil novecientos noventa y cinco». Se eligió el 30 de junio de 1996.
  Lectura.
- **Ley de garantía de los intereses federales en la Capital**: 270 días desde
  la vigencia (mayo de 1995); la Ley 24.588 es de noviembre de 1995. Lectura.
- **Iniciativa popular**: 18 meses desde la sanción (febrero de 1996); la Ley
  24.747 es de fines de 1996. Lectura, fechas por cotejar en InfoLEG.

## 6. Juicio por jurados, tres veces desde 1853

Los arts. 24, 75 inc. 12 y 118 piden juicio por jurados; el 118, «luego que se
establezca en la República esta institución». Para los delitos federales no hay
ley que lo establezca; varias provincias lo tienen para sus propios juicios.
Lean las citas; lectura el estado de la ley.

## 7. Erratas del texto oficial

Según InfoLEG; falta cotejarlas con el Boletín Oficial.

| Dónde | Texto | |
|---|---|---|
| Art. 75 inc. 24 | «la mayoría absoluta de la totalidad **da** los miembros» | Lean |
| Art. 99 inc. 10 | «la recaudación de las rentas **da** la Nación» | Lean |
| Art. 75 inc. 17 | «reconocer la personería **J**urídica» | Lean |
| Undécima transitoria | «**Undécimo**.», la única en masculino | Lean |
| Duodécima | «el 8 de julio de 1995 hasta esa fecha»: falta la puntuación | Lean |
| Decimoquinta | el tercer párrafo termina sin punto | Lean |
| Decimosexta | el último párrafo termina sin punto | Lean |

## 8. Fósiles

- Para ser senador hay que «disfrutar de una renta anual de dos mil pesos
  fuertes» (art. 55); el peso fuerte se dejó de usar en 1881. Lean la cita.
- «El Gobierno federal fomentará la inmigración europea» (art. 25). Lean.
- Los fueros de los legisladores exceptúan el crimen «que merezca pena de
  muerte, infamante, u otra aflictiva» (art. 69). Lean.
- «Los eclesiásticos regulares no pueden ser miembros del Congreso» (art. 73).
  Lean.
- «Presidente de la República» en los arts. 23 y 75 inc. 21 y en la duodécima
  transitoria; el cargo se llama «Presidente de la Nación Argentina» (art. 87).
  No es un choque: el art. 35 permite los dos nombres. Lean.

## Hechos de afuera del texto, por cotejar

Están escritos de memoria y falta una fuente para cada uno: la elección del
jefe de Gobierno porteño el 30-jun-1996; las fechas de las Leyes 24.588 y
24.747; que la Ley 23.548 (1988) sigue rigiendo la coparticipación; el fin del
peso fuerte en 1881; la discusión de 1948 sobre los dos tercios (Ley 13.233);
la proclama del 27-abr-1956 que dejó sin efecto la reforma de 1949; y que la
Ley 24.309 le prohibió a la Convención de 1994 modificar los arts. 1 a 35 (lo
usa `#lint`).

## Qué no es

Un modelo de las palabras. No sabe de fallos de la Corte ni de cómo se
resolvió en la práctica cada caso. No es una edición oficial ni asesoramiento
legal.

## Fase 2: la historia de la Primera Parte

Detalle, testigos e imágenes en `docs/HISTORIA.md`. «Lean» quiere decir que Lean
comprueba las palabras en cada fecha del modelo (`LEANacional/Historia.lean`); que el
modelo siga a las fuentes lo respalda el cotejo en imagen, no la prueba.

- **Art. 34 (Lean + cotejo):** «se encuentre» desde 1860 pasa a «se encuentren» en el
  Boletín Oficial del 23-ago-1994 y en la Ley 24.430, aunque la Ley 24.309 (art. 7,
  cargado como `statute`) prohibía «modificación alguna» en las Declaraciones, Derechos y
  Garantías. Según el cotejo, es el único cambio de palabras de 1994 en los arts. 1 a 35.
- **Art. 31 (Lean + cotejo):** el manuscrito de 1853 dice «conformarse a ellas»; el
  texto concordado de 1860 y la Ley 24.430, «a ella»; el Boletín Oficial de 1994 vuelve a
  imprimir «ellas».
- **Arts. 4, 16, 18, 31 y 33 (Lean + cotejo):** el texto concordado de 1860 trae cambios
  que no pide ninguna de las 22 reformas del Códice: el año «1866» en letras,
  «consideración» → «condición», «abolidas» → «abolidos», «ellas» → «ella» y
  «entendidas» → «entendidos».
- **Art. 30 (Lean + cotejo):** la reforma de 1860 se hizo mientras regía la cláusula de
  1853 que la impedía antes de diez años, y la suprimió.
- **Arts. 44 y 45 de hoy (lectura):** en 1994 agregaron «la ciudad de Buenos Aires» sin
  figurar en las listas de artículos habilitados de la Ley 24.309.
