# Historia de la Primera Parte (fase 2, piloto)

El preámbulo, los arts. 1 a 35 y el 14 bis nacen el día de su sanción y llevan cada
reforma como un cambio fechado. La cadena es la oficial que declara la Ley 24.430:
1853, 1860, 1866, 1898, 1957 y 1994. La reforma de 1949, su derogación de 1956 y la
enmienda de 1972 quedan para una capa aparte, porque la Ley 24.430 no las cuenta.

## Cómo se arma

`data/historia/primera_parte.json` lista las reformas: qué palabras cambian, dónde
(un trozo de texto que va justo antes, `antes`) y por qué instrumento.
`tools/historia.py` parte del texto de hoy (InfoLEG), deshace las reformas de la más
nueva a la más vieja y obtiene así cada versión anterior. Después las vuelve a aplicar
hacia adelante y exige llegar al texto de hoy byte por byte. El texto de cada época
queda en la ortografía y la puntuación de hoy, como hace chiLEAN: lo que se modela
son los cambios de palabras, no los de tipografía («Nacion» por «Nación», «á» por «a»,
«p.a» por «para»).

La regla del texto concordado de 1860 («Confederación» → «Nación» y la supresión de
«confederada(s)») la aplica el script donde la trae el testigo de 1853, y cada lugar
se miró en el manuscrito. El resto de las reformas está escrito a mano.

El cotejo automático compara cada versión vieja con Wikisource sin mayúsculas, tildes
ni puntuación. Como Wikisource tiende a normalizar hacia el texto moderno, el de 1853
se cotejó además letra por letra (`tools/cotejo_ocr.py`, con las grafías de
`data/ortografia.json`) contra el OCR de la transcripción diplomática de Ravignani
(p. 794-802), y cada tramo distinto se miró en la imagen. Las diferencias que quedan se resolvieron mirando las imágenes. Las que
eran errores del testigo están en `testigos_resueltos`, las que siguen abiertas en
`dudas`. Hoy el script da 0 diferencias abiertas.

`tools/gen_lean.py` pasa todo a Lean: 37 altas y 35 cambios fechados. `Historia.lean`
tiene los teoremas sobre las palabras de cada fecha.

## Testigos, leídos en imagen

| Época | Testigo | Dónde |
|---|---|---|
| 1853 | Manuscrito original (facsímil) | HCDN, *Textos de la Constitución Nacional de 1853*, p. 2-6; Ravignani, *Asambleas Constituyentes Argentinas*, t. VI, 2.ª parte (1939), p. 793, 795, 797 |
| 1853 | Transcripción diplomática de Ravignani | ídem, p. 794, 796, 798 |
| 1860 | Códice de las reformas (23-sep) | Registro Nacional 1857-1869, n.º 5208, p. 333-334 (Internet Archive `registronacional1857arge`, hojas 389-390); *Convención Nacional de 1898. Antecedentes* (Buenos Aires, 1898), p. 626 (HCDN, debates de 1860) |
| 1860 | Texto concordado (25-sep) | Registro Nacional, n.º 5209, p. 334-336 (hojas 390-392); edición de 1898, p. 629-632 |
| 1866 | Reforma del art. 4 (12-sep) | Registro Nacional, n.º 6680, p. 284 (hoja 1068) |
| 1957-1994 | Imprenta del Congreso (1992), «confrontada con los documentos originales» | HCDN, *Texto de la Constitución Nacional conforme las reformas de 1860, 1866, 1898 y 1955* |
| 1994 | Boletín Oficial N.º 27.959, suplemento del 23-ago-1994 | HCDN, p. 1-2 |
| 1994 | Ley 24.430 | InfoLEG (fase 1) y PDF de la HCDN |

Las dos impresiones del siglo XIX tienen erratas propias. Por eso nada se da por
cambiado con un solo testigo.

- **Registro Nacional.** Omite en el art. 6 «de Gobierno, ó repeler invasiones
  esteriores, y», que el Códice sanciona y la edición de 1898 imprime. Trae «Bajo estas
  condiciones ... garantiza» en el art. 5 (manuscrito, 1898 y hoy: «Bajo de estas ...
  garante») y «que ponga en peligro» en el 23. Su copia del Códice omite la «y» del
  art. 33.
- **Edición de 1898.** Imprime «según lo establece» en el art. 1, «reos retenidos» en
  el 18 y «en que obtenga su carta» en el 21.
- **Transcripción de Ravignani.** «el Congreso y General, delos empréstitos» (art. 4;
  el manuscrito dice «Congreso General, y de los») y «establecido» (art. 27; en el
  manuscrito se lee «establecidos»).
- **Wikisource.** Errores de transcripción: «urgencia» (art. 4 de 1853), «abolidos»
  (art. 18 de 1853), «ni del servicio» (art. 34 de 1860), «según lo establece»,
  «ella» por «ellas» (art. 31 de 1853), y «según lo establece», «formando» y
  «consideración» (que en 1860 ya era «condición») en sus versiones de 1860 y 1957.

## Lo que salió

**Cinco cambios de 1860 que no pide ninguna reforma del Códice.** Los trae el texto
concordado y lo confirman las dos impresiones de 1860 y la edición de 1992:

- Art. 4: el Códice agrega «hasta 1866»; el texto concordado dice «hasta mil ochocientos
  sesenta y seis» (y la reforma de 1866, al suprimirlo, lo vuelve a citar con cifras).
- Art. 31: «obligadas a conformarse a *ellas*» (manuscrito de 1853 y transcripción de
  Ravignani) pasa a «a *ella*».

- Art. 16: «sin otra *consideración* que la idoneidad» (1853) pasa a «sin otra
  *condición*». El Códice no menciona el art. 16.
- Art. 18: «Quedan *abolidas* para siempre la pena de muerte ..., toda especie de
  tormento, los azotes y las ejecuciones a lanza o cuchillo» (1853) pasa a «Quedan
  *abolidos*», concordando con lo que quedó después de suprimir las ejecuciones.
- Art. 33: el Códice lo sanciona como «no serán *entendidas*» y el texto concordado dice
  «no serán *entendidos*».

**El Códice cita mal el texto que reforma.** El manuscrito dice «gratuita. Las
constituciones provinciales» (art. 5) y «a lanza o cuchillo» (art. 18). El Códice cita
«gratuita, y las Constituciones Provinciales» y «á lanza y cuchillo». La reforma se
aplica igual, porque lo que suprime es identificable.

**Dos fechas en 1860.** Las reformas son del 23 de septiembre (Códice) y el texto
concordado es del 25. Las fuentes secundarias que dan una u otra fecha tienen razón
las dos. La renumeración también es del texto concordado: la reforma 2ª remite al
«artículo 64» y dice «El número de este artículo será el que corresponda según la
nueva numeración». El texto concordado dice «67».

**El art. 30 de 1853 prohibía reformar la Constitución antes de diez años de jurada.**
La reforma de 1860 se hizo siete años después, con ese texto vigente, y una de las
reformas que sancionó fue justamente suprimir esa cláusula (reforma 8ª).

**1994: un cambio en la parte que la Ley 24.309 blindaba.** En el art. 34, «en que
accidentalmente se encuentre» (1860, Códice y texto concordado; 1992) pasa a «se
encuentren» en el Boletín Oficial del 23-ago-1994, y la Ley 24.430 lo repite. La
Ley 24.309 (art. 7) dice que la Convención «no podrá introducir modificación alguna» a
las Declaraciones, Derechos y Garantías, y el art. 6 declara nulas las modificaciones
fuera de lo habilitado. Es el único cambio de palabras de 1994 en los arts. 1 a 35
(barrido de `tools/silenciosos.py` contra dos testigos de 1957, y lectura en imagen del
Boletín de 1994).
No hay a mano el texto sancionado por la Convención, así que no consta quién lo cambió.
Se registra como diferencia de edición (`Source.print`) del 23-ago-1994. El texto
digital que la HCDN publica fechado «22 de agosto de 1994» dice «encuentre».

**1994: el Boletín vuelve al «ellas» de 1853.** El art. 31 del suplemento dice
«obligadas a conformarse a ellas», como el manuscrito de 1853. El texto concordado de
1860, la edición de 1992 y la Ley 24.430 dicen «a ella». Va como `statute` en
`Historia.lean`, no como cambio del texto legal.

**Tipografía, sin modelar.** El preámbulo de 1853 y 1860 dice «esta Constitución para
la Confederación/Nación». La coma de hoy («Constitución, para») ya está en la edición
de 1992 y en el Boletín de 1994. Las cursivas del art. 29 («facultades
extraordinarias», «la suma del poder público», «sumisiones o supremacías») son los
subrayados del manuscrito de 1853. El Boletín de 1994 pone además cursivas sin motivo
en partes de los arts. 20 y 31.

## Qué se leyó en imagen y qué no

- 1853: el manuscrito entero para el preámbulo y los arts. 1-31 (HCDN, con la ampliación
  de Ravignani donde hizo falta), más el OCR de la transcripción de Ravignani contra el
  texto proyectado.
- 1860, Códice: en imagen las reformas 1ª a 10ª en el Registro Nacional, y la 5ª a 12ª y
  la 10ª completa en la edición de 1898.
- 1860, texto concordado: la edición de 1898 entera para el preámbulo y los arts. 1-35.
  En el Registro Nacional, en imagen los arts. 4-8 (p. 335) y 20-35 (p. 336); los arts.
  9-19 solo por OCR.
- 1866: la reforma entera (Registro Nacional, n.º 6680).
- 1957: solo el OCR de la edición de 1992 y Wikisource. El 14 bis no se vio en una imagen
  de 1957.
- 1994: el Boletín Oficial en imagen para el preámbulo, los arts. 1-35 y el 14 bis.

## Dudas abiertas

- Art. 29: las dos impresiones del siglo XIX del texto de 1860 dicen «el honor ó la
  fortuna». El manuscrito de 1853, la edición de 1992 y hoy dicen «las fortunas». Se
  toma como errata compartida y no se modela. Falta el original de 1860.
- Art. 34: quién introdujo «encuentren» (Convención o imprenta). Faltan los diarios de
  sesiones de 1994 (el zip de la HCDN da 404).
- Art. 14 bis: la fecha (24-oct-1957) sale de Wikisource y el texto no se vio en una
  imagen de 1957. Faltan los debates de 1957 (el PDF de la HCDN da 404) y el número del
  Boletín Oficial.
- Art. 27: Ravignani transcribe «establecido»; en el manuscrito leo «establecidos», como
  las impresiones de 1860 y hoy. No se modela cambio.

## Fuera del piloto, ya visto

`tools/silenciosos.py` compara todos los artículos que la Ley 24.309 no habilitaba a
reformar. Además del art. 34, encuentra cambios en los arts. 36 y 37 de la numeración
vieja (44 y 45 de hoy), que agregaron «la ciudad de Buenos Aires» y «la Capital en caso
de traslado» sin estar en las listas de los arts. 2 y 3 de esa ley. El núcleo de
coincidencias (punto F) pedía la autonomía porteña reformando el art. 67 inc. 27 y el
86 inc. 3. También encuentra la referencia del art. 100 (116 de hoy) al «inciso 11 del
artículo 67», que pasa a «inc. 12 del artículo 75» por la renumeración.
