# LEANacional frente a chiLEAN y leanvidhan

LEANacional copia el núcleo de [chiLEAN](https://github.com/maria-rcks/chiLEAN) (Chile),
que a su vez sigue el diseño de [leanvidhan](https://github.com/Kuberwastaken/leanvidhan)
(India, el proyecto original). Los tres usan Lean 4.36 sin Mathlib, guardan cada
disposición como un número (sus bytes UTF-8 en base 256) y prueban en el núcleo
de Lean que la historia de reformas lleva al texto oficial de hoy, byte a byte.

## Las tres constituciones como datos

| | India (leanvidhan) | Chile (chiLEAN) | Argentina (LEANacional, fase 1) |
|---|---|---|---|
| Texto de partida | 1949, rearmado con cuatro testigos que votan cada palabra dudosa | 1980 (DL 3.464), de la BCN | 1994 (Ley 24.430), de InfoLEG |
| Reformas | 106 enmiendas | 74 leyes de reforma | 6 reformas desde 1853 (1860, 1866, 1898, 1957, 1994; 1949 anulada) |
| Versiones fechadas | se derivan de las notas al pie y de las leyes | 78 que la BCN publica | 1 en la fase 1; la fase 2 necesita fijar cada texto con su fuente |
| Cambios exactos | 710 | 1.009 | 149 (148 altas y el párrafo del art. 77 que agregó la Ley 24.430) |
| Disposiciones | 507 | 257 | 148 (preámbulo, 129 artículos + 14 bis, 17 transitorias) |
| Texto muerto | no lo mide así | 48 % | 10 % (13 de 17 transitorias y restos de 1853) |
| Contradicciones | 23 artículos donde la edición oficial no sale de la historia | 15 (2 en Lean) | ninguna en sentido fuerte; ambigüedades y plazos vencidos |
| Prueba de mutaciones | 2.955 de 2.974 rechazadas | 4.456 de 4.471 | 448 de 448 (casi todas altas: controla poco todavía) |
| Además | 861 leyes centrales, 2.623 reglas leídas, 1.129 proyectos de enmienda | reforma por proyecto (`bill`), 36 pruebas | igual que chiLEAN; leyes y proyectos, pendientes |

## Qué cambia en la Argentina

**Pocas reformas, y una de golpe.** India y Chile reforman seguido; la historia
son cientos de cambios chicos. La Argentina reformó seis veces en 173 años y la
de 1994 renumeró todo («texto ordenado»). Una historia byte a byte desde 1853
necesita una tabla de correspondencia de artículos (como la `concordance_2005`
de chiLEAN para el texto refundido chileno de 2005) y textos fijados de cada
reforma. Por eso la fase 1 arranca en 1994.

**No hay una BCN.** chiLEAN baja 78 versiones fechadas de un solo servicio
oficial. Acá el texto vigente está en InfoLEG; los de 1853, 1860, 1866, 1898,
1949 y 1957 hay que buscarlos en el Registro Nacional, el Boletín Oficial y las
ediciones del Congreso, y fijar cada uno con su hash. Es más parecido al
problema de leanvidhan con el texto de 1949, que reconstruyó votando entre
cuatro testigos.

**Una reforma anulada por decreto.** La Constitución de 1949 la dejó sin efecto
la proclama del 27 de abril de 1956, y la Convención de 1957 volvió al texto de
1853 con sus reformas y agregó el art. 14 bis. En la historia de la fase 2 eso
es un cambio que deshace otro con una fuente que no es una Convención: el tipo
`Source.decreto` ya está para eso.

**El Congreso no reforma.** En Chile e India el Parlamento reforma la
Constitución con mayorías especiales, y los dos proyectos modelan esos quórums.
Acá el art. 30 lo reserva a una Convención; el Congreso solo declara la
necesidad. Por eso `#lint` no clasifica quórums por capítulo como en Chile: dice
siempre lo mismo (art. 30) y avisa cuando un proyecto toca los arts. 1 a 35, que
la Ley 24.309 le prohibió modificar a la Convención de 1994.

**Hallazgos de otra clase.** Con tan pocas reformas casi no hay choques entre
una regla nueva y una vieja que nadie borró, que es la mayoría de los hallazgos
chilenos. Lo que aparece es otra cosa: texto de 1853 que regula la primera
Legislatura, plazos de 1994 que vencieron sin cumplirse, una ley del Congreso
que fijó un párrafo de la Constitución (art. 77) y dos fórmulas de quórum que
no dicen sobre quiénes se cuentan (arts. 30 y 85).

## Qué tiene leanvidhan que acá falta

- La historia completa reproducida desde el texto original (fase 2).
- Las leyes que la Constitución nombra o manda dictar, con sus citas
  comprobadas (leanvidhan carga 861 leyes centrales; acá el `statute` está
  pero sin uso todavía: Ley 22.847, Ley 23.548 de coparticipación, Ley 26.122
  de DNU, Ley 24.309 que habilitó la reforma de 1994).
- Las reglas de cada artículo leídas como «quién debe, puede o no puede qué»
  (2.623 en India) y la cuenta de atribuciones por órgano a lo largo del tiempo.
- Los proyectos de reforma presentados en el Congreso (en India, 1.129
  enmiendas de diputados; en Chile, 1.173 proyectos).
- El sitio para escribir un proyecto en el navegador con un segundo motor en
  JavaScript comprobado contra Lean (`agree.mjs`).
