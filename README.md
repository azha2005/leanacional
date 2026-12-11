# LEANacional

La Nacional, en Lean: la Constitución de la Nación Argentina como un programa de [Lean 4](https://lean-lang.org).
Cada palabra del texto vigente está guardada byte a byte y cada cita de abajo
la comprueba el núcleo de Lean: si un byte difiere, no compila.

Hecho sobre el núcleo de [chiLEAN](https://github.com/maria-rcks/chiLEAN) (Chile),
que sigue el diseño de [leanvidhan](https://github.com/Kuberwastaken/leanvidhan) (India).
La comparación entre los tres está en [`docs/COMPARACION.md`](docs/COMPARACION.md).

## Qué encontró

- **Un décimo del texto ya se cumplió o venció**: 1.244 de 12.396 palabras.
  Trece de las diecisiete disposiciones transitorias de 1994 y restos de 1853,
  como el art. 46, que reparte los diputados «para la primera Legislatura».
- **El art. 45 manda 1.385 diputados**: uno cada 33.000 habitantes, con la
  población del censo 2022 en viviendas particulares (con el total de INDEC
  serían algunos más). Hay 257, por la Ley 22.847 de 1983, que con el censo
  2022 daría 358.
- **Dos tercios de quiénes**: el art. 30 no dice si los dos tercios para declarar
  la reforma son de los presentes o del total (otros artículos tampoco, y
  algunos sí). En Diputados es la diferencia entre 86 y 172 votos.
- **Un párrafo de la Constitución lo fijó una ley**: el segundo párrafo del
  art. 77 (leyes electorales por mayoría absoluta del total) entra al texto
  oficial por el art. 2 de la Ley 24.430, una ley del Congreso.
- **Plazos de 1994 vencidos**: el régimen de coparticipación «antes de la
  finalización del año 1996» nunca se dictó; el jefe de Gobierno porteño iba a
  elegirse en 1995 y se eligió en 1996 (fechas por cotejar).
- **Juicio por jurados** en tres artículos desde 1853 y sin ley federal.
- **Siete erratas** en el texto oficial de InfoLEG, entre ellas «la totalidad
  **da** los miembros» (art. 75 inc. 24) y «las rentas **da** la Nación»
  (art. 99 inc. 10).

Cada hallazgo, con qué prueba Lean y qué es lectura nuestra:
[`docs/HALLAZGOS.md`](docs/HALLAZGOS.md).

## Cómo funciona

1. `tools/fetch.py` baja la Ley 24.430 de InfoLEG y anota su SHA-256.
2. `tools/parse.py` la parte en 148 disposiciones (preámbulo, 129 artículos más
   el 14 bis y 17 transitorias). La única normalización está en
   [`docs/TEXTO.md`](docs/TEXTO.md).
3. `tools/gen_lean.py` escribe cada disposición en Lean como un número: sus bytes
   UTF-8 en base 256.
4. `lake build` reproduce la historia y prueba que da el texto vigente, byte a
   byte (`Carta.all_ok`, `Carta.all_accounted`).
5. Una prueba de mutaciones estropea cada cambio de la historia: el núcleo
   rechaza los 448 mutantes.

Sin Mathlib, sin `sorry`, sin `native_decide`, sin axiomas propios
(`bash tools/audit.sh`).

En la fase 1 casi todos los cambios eran altas, así que la reproducción y las
mutaciones controlaban poco; con la historia de la Primera Parte ya hay 35
cambios fechados y 621 mutantes, ninguno aceptado. Lo que más pesa siguen siendo las citas, los modelos de
`LEANacional/Cases` y el control de `tools/parse.py`, que falla si entre el HTML y
las disposiciones se pierde un solo carácter.

Una cita se escribe así; si «treinta y tres mil» no estuviera en el art. 45 ese
día, el archivo no compila:

```lean
cite a45_base : a45 at 20261210 says "uno por cada treinta y tres mil habitantes o fracción que no baje de dieciséis mil quinientos"
```

Y un proyecto de reforma se comprueba contra el texto y contra las 31 pruebas
de `Charter.lean`:

```lean
bill Base161 "Base de 161.000 habitantes por diputado en el art. 45" at 20270101 where
  clause "único" in a45 replace "uno por cada treinta y tres mil habitantes o fracción que no baje de dieciséis mil quinientos" with "uno por cada ciento sesenta y un mil habitantes o fracción que no baje de ochenta mil quinientos"

#lint Base161   -- art. 30: solo una Convención
#test Base161   -- cae base_33000
```

## Correrlo

Hace falta [elan](https://github.com/leanprover/elan) (instala Lean 4.36.0 solo)
y Python 3.

```bash
python tools/fetch.py && python tools/parse.py && python tools/gen_lean.py
python tools/muerto.py
lake build
bash tools/audit.sh
```

## Fases

- **Fase 1**: el texto vigente desde la reforma de 1994. Cada disposición
  nace el 24-ago-1994 (vigencia de la reforma) con la redacción del texto
  oficial de enero de 1995; el párrafo del art. 77, el 10-ene-1995.
- **Fase 2 (en curso, rama `fase2`)**: la historia desde 1853, cotejada en las
  imágenes de los originales. Ya está el piloto: el preámbulo, los arts. 1 a 35 y
  el 14 bis nacen en 1853, 1860 o 1957 y llevan 35 cambios fechados (Códice de
  1860, texto concordado de 1860, reforma de 1866 y la diferencia del art. 34 en
  1994), cotejados en las imágenes de los originales. Método, testigos y hallazgos en `docs/HISTORIA.md`; fuentes en
  `docs/FUENTES_HISTORIA.md`. Falta la Segunda Parte (con la renumeración de 1860
  y de 1994), 1898 y 1957 completos, y la capa 1949-1956.

## Límites

Es un modelo de las palabras. No sabe de fallos de la Corte ni de cómo se
resolvió en la práctica cada caso. Las lecturas no las revisó un abogado. El
texto es el de InfoLEG, no un facsímil del Boletín Oficial: las erratas pueden
ser del sitio. No es una edición oficial ni asesoramiento legal.

## Fuentes y licencia

Código y pruebas: [Apache 2.0](LICENSE); el núcleo (`LEANacional/Kernel`, `LEANacional/Lang`,
`LEANacional/Tests/Mutation.lean`, `tools/audit.sh`) viene de chiLEAN, ver [NOTICE](NOTICE).
Texto constitucional: Ley 24.430, InfoLEG (Ministerio de Justicia de la Nación),
dominio público como texto oficial.
