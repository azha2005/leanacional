# Fuentes primarias para la historia 1853-1994 (fase 2)

Regla: cada versión del texto se fija con al menos dos testigos, uno de ellos
primario (publicación oficial de la época o el original). Donde los testigos no
coinciden se mira la imagen y se decide a ojo; la decisión queda anotada. Los
textos modernos (Wikisource, ediciones de estudio) solo sirven para encontrar
diferencias, nunca para resolverlas.

Estado al 10-dic-2026. «Ubicado» = se sabe dónde está y se comprobó que trae el
texto; «bajado» = está en disco con su hash; «leído» = transcripto y cotejado.

## Cadena oficial (la que declara la Ley 24.430)

| Versión | Testigo primario | Dónde | Estado |
|---|---|---|---|
| 1853 | Manuscrito original, en facsímil | Ravignani, *Asambleas Constituyentes Argentinas*, t. VI, 2.ª parte (1939), p. 793 y ss.; imágenes `ravignanidigital.com.ar/asambleas/asa62/asa621NNNN.jpg` | leído para el preámbulo y los arts. 1-31 (con la transcripción de Ravignani, p. 794-798) |
| 1853 | Edición impresa oficial | Registro Nacional, tomo de 1852-1856: no está en Internet Archive; *El Nacional Argentino* (Paraná), Hemeroteca de la Biblioteca Nacional, colección 000038659, años 1852-1860 (catálogo del relevamiento de 257arg) | por buscar el número que la publica |
| 1853 | «Textos de la Constitución Nacional de 1853» | HCDN, página de la reforma constitucional (PDF de 6,7 MB) | ubicado; el sitio bloquea la descarga automática |
| 1860 | Códice de las reformas y Constitución reformada | Registro Nacional 1857-1869, Internet Archive `registronacional1857arge`, n.º 5208-5209, hojas 389-392 | leído en imagen (con erratas propias) |
| 1860 | Actas, Códice y texto concordado | *Convención Nacional de 1898. Antecedentes* (Buenos Aires, 1898), en el PDF de la HCDN «Convención Nacional Constituyente 1860. Debates», p. 626-632 | leído en imagen |
| 1860 | Antecedentes nacionales de la reforma de 1860 | Ravignani, t. IV, p. 989 y ss. (índice en `catalogo_fuentes.json` de 257arg) | ubicado |
| 1860 | Convención del Estado de Buenos Aires (propuestas) | Internet Archive `bub_gb_I1xOAAAAYAAJ`; Ravignani t. IV, p. 705 y ss. (copias en 257arg, `fuentes/digital_1809_1870`) | bajado en 257arg |
| 1866 | Sanción de la Convención ad hoc, Santa Fe, 12-sep-1866 | Registro Nacional 1857-1869, n.º 6680, hoja 1068 | leído en imagen |
| 1898 | Reforma de los arts. 37 y 87 | Registro Nacional, primer semestre de 1898: no está en Internet Archive (solo `registronacional1898arge`, 2.º semestre); Ravignani t. VI, 2.ª parte, sección de constituciones (p. 599-924) | por buscar |
| 1860-1898 | «Texto de la Constitución Nacional, conforme las reformas de 1860, 1866, 1898 y 1955» | HCDN (PDF de 1,1 MB) | ubicado; descarga bloqueada |
| 1957 | Arts. 14 bis y 67 inc. 11 | Boletín Oficial, 1.ª sección, octubre-diciembre de 1957 en Internet Archive: el OCR no lo encuentra; falta mirar las imágenes | por buscar |
| 1994 | Texto publicado | Boletín Oficial N.º 27.959, suplemento del 23-ago-1994 (copia en HCDN) | leído en imagen el preámbulo y los arts. 1-35 |
| 1994 | Texto oficial, Ley 24.430 | Boletín Oficial, suplemento del 10-ene-1995: el número principal en Internet Archive lo anuncia; HCDN tiene la ley | ubicado |

## Fuera de la cadena oficial (capa posterior)

| Versión | Testigo | Dónde |
|---|---|---|
| 1949 | Texto completo | Boletín Oficial del 16-mar-1949, Internet Archive (`..._1ra_seccion_1949-03-16`); edición de la Subsecretaría de Informaciones, `B080987` |
| 1956 | Proclama del 27-abr-1956 | Boletín Oficial de 1956: el OCR solo la encuentra citada (15-may-1956); falta el número que la publica |
| 1972 | Enmienda del 24-ago-1972 | sin buscar |

## Segundos testigos no primarios (solo para encontrar diferencias)

- Biblioteca del Congreso, *Dossier legislativo* n.º 301 (julio de 2024): texto
  vigente con los antecedentes de 1853 y de cada reforma, en ortografía de
  época. © BCN: se usa para cotejar y no se copia al repo.
- Wikisource: 1853 (dice venir de Ravignani), 1860, 1949, 1957 y 1994, en
  ortografía moderna y con errores de edición (en 1860, «partes, .» donde se
  quitó la cláusula de los diez años; en 1957, «formando» por «formado»).

## Archivos de la Cámara de Diputados

`tools/bajar_hcdn.ps1` baja o junta los documentos de la reforma de 1994 y los
debates de las Convenciones (1853, 1860, 1865-66, 1898, 1949, 1957 y el zip de
1994) en `fuentes/locales/hcdn/` (no van al repo) y escribe sus SHA-256 en
`docs/fuentes_hcdn.csv`. El sitio corta las descargas automáticas: el script lo
intenta sin disfrazarse y, si no puede, abre el enlace en el navegador para
guardarlo a mano y lo levanta de Descargas en la corrida siguiente.

La Cámara sirve el mismo PDF para «Texto de la Constitución Nacional de 1994» y
para «Esquema general de la Reforma constitucional» (mismo hash), y las etiquetas
de las dos leyes están cruzadas en su página (el enlace «Ley 24.309» apunta a
`Ley_n24430.pdf` y al revés): hay que mirar el contenido de cada uno.

## Pendiente

- El número de *El Nacional Argentino* que publica la Constitución de 1853.
- El Registro Nacional del primer semestre de 1898 y el Boletín Oficial de 1957
  con la reforma.
