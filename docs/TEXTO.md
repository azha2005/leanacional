# El texto

**Fuente**: Ley 24.430, InfoLEG,
`https://servicios.infoleg.gob.ar/infolegInternet/anexos/0-4999/804/norma.htm`.
El HTML se guarda tal cual en `fuentes/infoleg_24430.html` con su SHA-256 en
`data/MANIFEST.json`. Si InfoLEG cambia la página, `python tools/fetch.py --force`
avisa.

**Qué es «byte a byte»**: el texto de cada disposición en `data/vigente.json`
sale del HTML con estas reglas y ninguna otra (`tools/parse.py`):

1. Se decodifica como windows-1252, que es lo que declara la página. Todas sus
   letras no ASCII (á, é, í, ó, ú, ñ, ü, Á, Í, Ó, Ñ, º, °) están en ese juego.
2. Cada párrafo es un elemento `<p>`. Se quitan las etiquetas, se resuelven las
   entidades y cualquier tramo de blancos pasa a ser un espacio: el HTML corta
   las líneas en medio de las oraciones.
3. Los párrafos de una disposición se unen con un salto de línea.
4. Una disposición empieza en «Artículo N.-», «Artículo N bis.-» o en el ordinal
   de una transitoria («Primera.» a «Decimoséptima.»). InfoLEG escribe
   «Undécimo.»: se acepta y se registra como errata.
5. El texto va desde «PREÁMBULO» hasta la fórmula de cierre de la Convención
   («DADA EN LA SALA DE SESIONES…»), que no entra. La ley que ordena el texto
   (arts. 1 a 4 de la Ley 24.430) se guarda aparte en `data/ley24430.json`.

Las notas «(Corresponde al Artículo N)» al pie de las transitorias son parte del
texto publicado y se conservan.

**Cursiva**: InfoLEG pone en cursiva lo que escribió o reformó la Convención de
1994. Se guarda por párrafo (`paras_italic`) pero no se usa para ningún
hallazgo: es una marca del sitio, no del texto, y no es confiable (el preámbulo,
que no se reformó, sale en cursiva).

**Pendiente**: cotejar con el Boletín Oficial del 23-ago-1994 (texto de la
Convención) y del 10-ene-1995 (Ley 24.430), sobre todo las siete erratas y el
párrafo del art. 77.
