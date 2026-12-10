import LEANacional.Lang.Test
import LEANacional.Const
/-!
# Pruebas de la Constitución Nacional

Cada `test` es una regla que hoy está en el texto (InfoLEG, 10-dic-2026),
comprobada por el núcleo de Lean. `#test MiReforma` vuelve a evaluarlas sobre la
Constitución como la dejaría un proyecto y dice cuáles dejarían de valer. Que
una caiga no es un error: muchas son reglas concretas (edades, plazos, bases)
que un proyecto quiere cambiar a propósito.
-/
namespace Carta

/-! ## Declaraciones, derechos y garantías -/

/-- Forma representativa republicana federal (art. 1). -/
test forma_de_gobierno : a1.speaks now law!"adopta para su gobierno la forma representativa republicana federal"

/-- El Gobierno federal sostiene el culto católico apostólico romano (art. 2). -/
test culto : a2.speaks now law!"sostiene el culto católico apostólico romano"

/-- Igualdad ante la ley e idoneidad para los empleos (art. 16). -/
test igualdad : a16.speaks now law!"Todos sus habitantes son iguales ante la ley, y admisibles en los empleos sin otra condición que la idoneidad"

/-- Juicio previo fundado en ley anterior al hecho del proceso (art. 18). -/
test juicio_previo : a18.speaks now law!"Ningún habitante de la Nación puede ser penado sin juicio previo fundado en ley anterior al hecho del proceso"

/-- La reforma la hace una Convención, con la necesidad declarada por dos tercios (art. 30). -/
test reforma_por_convencion : a30.speaks now law!"dos terceras partes, al menos, de sus miembros" && a30.speaks now law!"no se efectuará sino por una Convención convocada al efecto"

/-- Supremacía de la Constitución, las leyes y los tratados (art. 31). -/
test supremacia : a31.speaks now law!"son la ley suprema de la Nación"

/-- Nulidad de los actos de fuerza contra el orden constitucional (art. 36). -/
test orden_constitucional : a36.speaks now law!"Esta Constitución mantendrá su imperio aun cuando se interrumpiere su observancia por actos de fuerza"

/-- Sufragio universal, igual, secreto y obligatorio (art. 37). -/
test sufragio : a37.speaks now law!"El sufragio es universal, igual, secreto y obligatorio"

/-- Iniciativa popular: hasta el tres por ciento del padrón (art. 39). -/
test iniciativa_tres_por_ciento : a39.speaks now law!"no podrá exigir más del tres por ciento del padrón electoral nacional"

/-- Amparo, hábeas data y hábeas corpus (art. 43). -/
test amparo : a43.speaks now law!"acción expedita y rápida de amparo" && a43.speaks now law!"la acción de hábeas corpus podrá ser interpuesta"

/-! ## Congreso -/

/-- Un diputado cada 33.000 habitantes o fracción no menor de 16.500 (art. 45). -/
test base_33000 : a45.speaks now law!"uno por cada treinta y tres mil habitantes o fracción que no baje de dieciséis mil quinientos"

/-- Diputados: veinticinco años, cuatro de ciudadanía (art. 48). -/
test edad_diputado : a48.speaks now law!"haber cumplido la edad de veinticinco años"

/-- Diputados por cuatro años, la Cámara se renueva por mitad (art. 50). -/
test diputados_cuatro_anos : a50.speaks now law!"Los diputados durarán en su representación por cuatro años"

/-- Juicio político: dos tercios de los presentes (art. 53). -/
test juicio_politico : a53.speaks now law!"por la mayoría de dos terceras partes de sus miembros presentes"

/-- Tres senadores por distrito, dos para la mayoría y uno para la primera minoría (art. 54). -/
test senado_tres : a54.speaks now law!"tres senadores por cada provincia y tres por la ciudad de Buenos Aires" && a54.speaks now law!"correspondiendo dos bancas al partido político que obtenga el mayor número de votos"

/-- Senadores: seis años, renovación por tercios cada dos (art. 56). -/
test senadores_seis_anos : a56.speaks now law!"Los senadores duran seis años en el ejercicio de su mandato"

/-- Leyes electorales por mayoría absoluta del total (art. 77, segunda parte). -/
test ley_electoral : a77.speaks now law!"régimen electoral y de partidos políticos deberán ser aprobados por mayoría absoluta del total de los miembros"

/-- Se excluye la sanción tácita o ficta (art. 82). -/
test sin_sancion_ficta : a82.speaks now law!"se excluye, en todos los casos, la sanción tácita o ficta"

/-- Defensor del Pueblo por cinco años (art. 86). -/
test defensor_cinco_anos : a86.speaks now law!"Durará en su cargo cinco años"

/-! ## Poder Ejecutivo -/

/-- Cuatro años y una sola reelección consecutiva (art. 90). -/
test mandato_y_reeleccion : a90.speaks now law!"duran en sus funciones el término de cuatro años y podrán ser reelegidos o sucederse recíprocamente por un solo período consecutivo"

/-- Elección directa en doble vuelta, distrito único (art. 94). -/
test eleccion_directa : a94.speaks now law!"serán elegidos directamente por el Pueblo, en doble vuelta" && a94.speaks now law!"distrito único"

/-- Gana en primera vuelta con más del 45 %, o 40 % y diez puntos de ventaja (arts. 97 y 98). -/
test umbral_45_40 : a97.speaks now law!"más del cuarenta y cinco por ciento" && a98.speaks now law!"el cuarenta por ciento por lo menos" && a98.speaks now law!"una diferencia mayor de diez puntos porcentuales"

/-- Decretos de necesidad y urgencia, nunca en materia penal, tributaria, electoral o de partidos (art. 99 inc. 3). -/
test dnu_materias : a99.speaks now law!"no se trate de normas que regulen materia penal, tributaria, electoral o de régimen de los partidos políticos"

/-- Los jueces necesitan un nuevo acuerdo a los setenta y cinco años (art. 99 inc. 4). -/
test jueces_75 : a99.speaks now law!"una vez que cumplan la edad de setenta y cinco años"

/-! ## Poder Judicial y provincias -/

/-- Inamovilidad de los jueces mientras dure su buena conducta (art. 110). -/
test inamovilidad : a110.speaks now law!"conservarán sus empleos mientras dure su buena conducta"

/-- Consejo de la Magistratura (art. 114). -/
test consejo_magistratura : a114.speaks now law!"tendrá a su cargo la selección de los magistrados y la administración del Poder Judicial"

/-- Juicios criminales por jurados (art. 118). -/
test jurados : a118.speaks now law!"Todos los juicios criminales ordinarios"

/-- Las provincias conservan todo el poder no delegado (art. 121). -/
test poder_no_delegado : a121.speaks now law!"Las provincias conservan todo el poder no delegado por esta Constitución al Gobierno federal"

/-- Dominio originario de los recursos naturales (art. 124). -/
test recursos_naturales : a124.speaks now law!"Corresponde a las provincias el dominio originario de los recursos naturales"

/-- Autonomía de la ciudad de Buenos Aires (art. 129). -/
test autonomia_caba : a129.speaks now law!"La ciudad de Buenos Aires tendrá un régimen de Gobierno autónomo"

/-- Malvinas (disposición transitoria primera). -/
test malvinas : t1.speaks now law!"ratifica su legítima e imprescriptible soberanía sobre las islas Malvinas"

end Carta
