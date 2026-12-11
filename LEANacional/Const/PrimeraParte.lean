import LEANacional.Kernel.Syntax
import LEANacional.Kernel.History
/-!
# Primera parte: Preámbulo, declaraciones, derechos y garantías (arts. 1-43)

Generado por `tools/gen_lean.py` desde `data/vigente.json` (Ley 24.430, InfoLEG).
-/

namespace Carta

def preambulo : Article where
  id := "P"
  title := "Preámbulo"
  chapter := "PrimeraParte"
  adopted := none
  edits := [
    ⟨.convencion 1853, "", 18530501, .create law!"Nos los representantes del pueblo de la Confederación Argentina, reunidos en Congreso General Constituyente por voluntad y elección de las provincias que la componen, en cumplimiento de pactos preexistentes, con el objeto de constituir la unión nacional, afianzar la justicia, consolidar la paz interior, proveer a la defensa común, promover el bienestar general, y asegurar los beneficios de la libertad, para nosotros, para nuestra posteridad, y para todos los hombres del mundo que quieran habitar en el suelo argentino: invocando la protección de Dios, fuente de toda razón y justicia: ordenamos, decretamos y establecemos esta Constitución, para la Confederación Argentina."⟩,
    ⟨.convencion 1860, "texto concordado", 18600925, .splice 40 law!"Confederación" law!"Nación"⟩,
    ⟨.convencion 1860, "texto concordado", 18600925, .splice 654 law!"Confederación" law!"Nación"⟩]
  today := some law!"Nos los representantes del pueblo de la Nación Argentina, reunidos en Congreso General Constituyente por voluntad y elección de las provincias que la componen, en cumplimiento de pactos preexistentes, con el objeto de constituir la unión nacional, afianzar la justicia, consolidar la paz interior, proveer a la defensa común, promover el bienestar general, y asegurar los beneficios de la libertad, para nosotros, para nuestra posteridad, y para todos los hombres del mundo que quieran habitar en el suelo argentino: invocando la protección de Dios, fuente de toda razón y justicia: ordenamos, decretamos y establecemos esta Constitución, para la Nación Argentina."

def a1 : Article where
  id := "1"
  title := "Artículo 1"
  chapter := "PrimeraParte"
  adopted := none
  edits := [
    ⟨.convencion 1853, "", 18530501, .create law!"Artículo 1º.- La Nación Argentina adopta para su gobierno la forma representativa republicana federal, según la establece la presente Constitución."⟩]
  today := some law!"Artículo 1º.- La Nación Argentina adopta para su gobierno la forma representativa republicana federal, según la establece la presente Constitución."

def a2 : Article where
  id := "2"
  title := "Artículo 2"
  chapter := "PrimeraParte"
  adopted := none
  edits := [
    ⟨.convencion 1853, "", 18530501, .create law!"Artículo 2º.- El Gobierno federal sostiene el culto católico apostólico romano."⟩]
  today := some law!"Artículo 2º.- El Gobierno federal sostiene el culto católico apostólico romano."

def a3 : Article where
  id := "3"
  title := "Artículo 3"
  chapter := "PrimeraParte"
  adopted := none
  edits := [
    ⟨.convencion 1853, "", 18530501, .create law!"Artículo 3º.- Las autoridades que ejercen el Gobierno federal, residen en la ciudad de Buenos Aires, que se declara Capital de la Confederación por una ley especial."⟩,
    ⟨.convencion 1860, "reforma 1ª", 18600923, .splice 86 law!"de Buenos Aires, que se declara Capital de la Confederación por una ley especial." law!"que se declare Capital de la República por una ley especial del Congreso, previa cesión hecha por una o más legislaturas provinciales, del territorio que haya de federalizarse."⟩]
  today := some law!"Artículo 3º.- Las autoridades que ejercen el Gobierno federal, residen en la ciudad que se declare Capital de la República por una ley especial del Congreso, previa cesión hecha por una o más legislaturas provinciales, del territorio que haya de federalizarse."

def a4 : Article where
  id := "4"
  title := "Artículo 4"
  chapter := "PrimeraParte"
  adopted := none
  edits := [
    ⟨.convencion 1853, "", 18530501, .create law!"Artículo 4º.- El Gobierno federal provee a los gastos de la Nación con los fondos del Tesoro nacional formado del producto de derechos de importación y exportación de las Aduanas; del de la venta o locación de tierras de propiedad nacional, de la renta de Correos, de las demás contribuciones que equitativa y proporcionalmente a la población imponga el Congreso General, y de los empréstitos y operaciones de crédito que decrete el mismo Congreso para urgencias de la Nación, o para empresas de utilidad nacional."⟩,
    ⟨.convencion 1860, "reforma 2ª", 18600923, .splice 168 law!" de las Aduanas;" law!", hasta 1866, con arreglo a lo estatuido en el inciso 1º del artículo 64,"⟩,
    ⟨.convencion 1860, "numeración", 18600925, .splice 240 law!"64" law!"67"⟩,
    ⟨.convencion 1860, "texto concordado (el Códice dice «hasta 1866»)", 18600925, .splice 176 law!"1866" law!"mil ochocientos sesenta y seis"⟩,
    ⟨.convencion 1866, "primero", 18660912, .splice 168 law!", hasta mil ochocientos sesenta y seis, con arreglo a lo estatuido en el inciso 1º del artículo 67," law!","⟩]
  today := some law!"Artículo 4º.- El Gobierno federal provee a los gastos de la Nación con los fondos del Tesoro nacional formado del producto de derechos de importación y exportación, del de la venta o locación de tierras de propiedad nacional, de la renta de Correos, de las demás contribuciones que equitativa y proporcionalmente a la población imponga el Congreso General, y de los empréstitos y operaciones de crédito que decrete el mismo Congreso para urgencias de la Nación, o para empresas de utilidad nacional."

def a5 : Article where
  id := "5"
  title := "Artículo 5"
  chapter := "PrimeraParte"
  adopted := none
  edits := [
    ⟨.convencion 1853, "", 18530501, .create law!"Artículo 5º.- Cada provincia confederada dictará para sí una Constitución bajo el sistema representativo republicano, de acuerdo con los principios, declaraciones y garantías de la Constitución Nacional; y que asegure su administración de justicia, su régimen municipal, y la educación primaria gratuita. Las constituciones provinciales serán revisadas por el Congreso antes de su promulgación. Bajo de estas condiciones el Gobierno federal, garante a cada provincia el goce y ejercicio de sus instituciones."⟩,
    ⟨.convencion 1860, "reforma 3ª", 18600923, .splice 304 law!" gratuita. Las constituciones provinciales serán revisadas por el Congreso antes de su promulgación." law!"."⟩,
    ⟨.convencion 1860, "texto concordado", 18600925, .splice 30 law!" confederada" law!""⟩]
  today := some law!"Artículo 5º.- Cada provincia dictará para sí una Constitución bajo el sistema representativo republicano, de acuerdo con los principios, declaraciones y garantías de la Constitución Nacional; y que asegure su administración de justicia, su régimen municipal, y la educación primaria. Bajo de estas condiciones el Gobierno federal, garante a cada provincia el goce y ejercicio de sus instituciones."

def a6 : Article where
  id := "6"
  title := "Artículo 6"
  chapter := "PrimeraParte"
  adopted := none
  edits := [
    ⟨.convencion 1853, "", 18530501, .create law!"Artículo 6º.- El Gobierno federal interviene con requisición de las Legislaturas o gobernadores provinciales, o sin ella, en el territorio de cualquiera de las provincias, al solo efecto de restablecer el orden público perturbado por la sedición, o de atender a la seguridad nacional amenazada por un ataque o peligro exterior."⟩,
    ⟨.convencion 1860, "reforma 4ª", 18600923, .splice 47 law!"con requisición de las Legislaturas o gobernadores provinciales, o sin ella, en el territorio de cualquiera de las provincias, al solo efecto de restablecer el orden público perturbado por la sedición, o de atender a la seguridad nacional amenazada por un ataque o peligro exterior." law!"en el territorio de las provincias para garantir la forma republicana de gobierno, o repeler invasiones exteriores, y a requisición de sus autoridades constituidas para sostenerlas o restablecerlas, si hubiesen sido depuestas por la sedición, o por invasión de otra provincia."⟩]
  today := some law!"Artículo 6º.- El Gobierno federal interviene en el territorio de las provincias para garantir la forma republicana de gobierno, o repeler invasiones exteriores, y a requisición de sus autoridades constituidas para sostenerlas o restablecerlas, si hubiesen sido depuestas por la sedición, o por invasión de otra provincia."

def a7 : Article where
  id := "7"
  title := "Artículo 7"
  chapter := "PrimeraParte"
  adopted := none
  edits := [
    ⟨.convencion 1853, "", 18530501, .create law!"Artículo 7º.- Los actos públicos y procedimientos judiciales de una provincia gozan de entera fe en las demás; y el Congreso puede por leyes generales determinar cuál será la forma probatoria de estos actos y procedimientos, y los efectos legales que producirán."⟩]
  today := some law!"Artículo 7º.- Los actos públicos y procedimientos judiciales de una provincia gozan de entera fe en las demás; y el Congreso puede por leyes generales determinar cuál será la forma probatoria de estos actos y procedimientos, y los efectos legales que producirán."

def a8 : Article where
  id := "8"
  title := "Artículo 8"
  chapter := "PrimeraParte"
  adopted := none
  edits := [
    ⟨.convencion 1853, "", 18530501, .create law!"Artículo 8º.- Los ciudadanos de cada provincia gozan de todos los derechos, privilegios e inmunidades inherentes al título de ciudadano en las demás. La extradición de los criminales es de obligación recíproca entre todas las provincias confederadas."⟩,
    ⟨.convencion 1860, "texto concordado", 18600925, .splice 243 law!" confederadas" law!""⟩]
  today := some law!"Artículo 8º.- Los ciudadanos de cada provincia gozan de todos los derechos, privilegios e inmunidades inherentes al título de ciudadano en las demás. La extradición de los criminales es de obligación recíproca entre todas las provincias."

def a9 : Article where
  id := "9"
  title := "Artículo 9"
  chapter := "PrimeraParte"
  adopted := none
  edits := [
    ⟨.convencion 1853, "", 18530501, .create law!"Artículo 9º.- En todo el territorio de la Confederación no habrá más aduanas que las nacionales, en las cuales regirán las tarifas que sancione el Congreso."⟩,
    ⟨.convencion 1860, "texto concordado", 18600925, .splice 44 law!"Confederación" law!"Nación"⟩]
  today := some law!"Artículo 9º.- En todo el territorio de la Nación no habrá más aduanas que las nacionales, en las cuales regirán las tarifas que sancione el Congreso."

def a10 : Article where
  id := "10"
  title := "Artículo 10"
  chapter := "PrimeraParte"
  adopted := none
  edits := [
    ⟨.convencion 1853, "", 18530501, .create law!"Artículo 10.- En el interior de la República es libre de derechos la circulación de los efectos de producción o fabricación nacional, así como la de los géneros y mercancías de todas clases, despachadas en las aduanas exteriores."⟩]
  today := some law!"Artículo 10.- En el interior de la República es libre de derechos la circulación de los efectos de producción o fabricación nacional, así como la de los géneros y mercancías de todas clases, despachadas en las aduanas exteriores."

def a11 : Article where
  id := "11"
  title := "Artículo 11"
  chapter := "PrimeraParte"
  adopted := none
  edits := [
    ⟨.convencion 1853, "", 18530501, .create law!"Artículo 11.- Los artículos de producción o fabricación nacional o extranjera, así como los ganados de toda especie, que pasen por territorio de una provincia a otra, serán libres de los derechos llamados de tránsito, siéndolo también los carruajes, buques o bestias en que se transporten; y ningún otro derecho podrá imponérseles en adelante, cualquiera que sea su denominación, por el hecho de transitar el territorio."⟩]
  today := some law!"Artículo 11.- Los artículos de producción o fabricación nacional o extranjera, así como los ganados de toda especie, que pasen por territorio de una provincia a otra, serán libres de los derechos llamados de tránsito, siéndolo también los carruajes, buques o bestias en que se transporten; y ningún otro derecho podrá imponérseles en adelante, cualquiera que sea su denominación, por el hecho de transitar el territorio."

def a12 : Article where
  id := "12"
  title := "Artículo 12"
  chapter := "PrimeraParte"
  adopted := none
  edits := [
    ⟨.convencion 1853, "", 18530501, .create law!"Artículo 12.- Los buques destinados de una provincia a otra, no serán obligados a entrar, anclar y pagar derechos por causa de tránsito."⟩,
    ⟨.convencion 1860, "reforma 5ª", 18600923, .splice 138 law!"." law!", sin que en ningún caso puedan concederse preferencias a un puerto respecto de otro, por medio de leyes o reglamentos de comercio."⟩]
  today := some law!"Artículo 12.- Los buques destinados de una provincia a otra, no serán obligados a entrar, anclar y pagar derechos por causa de tránsito, sin que en ningún caso puedan concederse preferencias a un puerto respecto de otro, por medio de leyes o reglamentos de comercio."

def a13 : Article where
  id := "13"
  title := "Artículo 13"
  chapter := "PrimeraParte"
  adopted := none
  edits := [
    ⟨.convencion 1853, "", 18530501, .create law!"Artículo 13.- Podrán admitirse nuevas provincias en la Confederación; pero no podrá erigirse una provincia en el territorio de otra u otras, ni de varias formarse una sola, sin el consentimiento de la Legislatura de las provincias interesadas y del Congreso."⟩,
    ⟨.convencion 1860, "texto concordado", 18600925, .splice 57 law!"Confederación" law!"Nación"⟩]
  today := some law!"Artículo 13.- Podrán admitirse nuevas provincias en la Nación; pero no podrá erigirse una provincia en el territorio de otra u otras, ni de varias formarse una sola, sin el consentimiento de la Legislatura de las provincias interesadas y del Congreso."

def a14 : Article where
  id := "14"
  title := "Artículo 14"
  chapter := "PrimeraParte"
  adopted := none
  edits := [
    ⟨.convencion 1853, "", 18530501, .create law!"Artículo 14.- Todos los habitantes de la Confederación gozan de los siguientes derechos conforme a las leyes que reglamenten su ejercicio; a saber: de trabajar y ejercer toda industria lícita; de navegar y comerciar; de peticionar a las autoridades; de entrar, permanecer, transitar y salir del territorio argentino; de publicar sus ideas por la prensa sin censura previa; de usar y disponer de su propiedad; de asociarse con fines útiles; de profesar libremente su culto; de enseñar y aprender."⟩,
    ⟨.convencion 1860, "texto concordado", 18600925, .splice 42 law!"Confederación" law!"Nación"⟩]
  today := some law!"Artículo 14.- Todos los habitantes de la Nación gozan de los siguientes derechos conforme a las leyes que reglamenten su ejercicio; a saber: de trabajar y ejercer toda industria lícita; de navegar y comerciar; de peticionar a las autoridades; de entrar, permanecer, transitar y salir del territorio argentino; de publicar sus ideas por la prensa sin censura previa; de usar y disponer de su propiedad; de asociarse con fines útiles; de profesar libremente su culto; de enseñar y aprender."

def a14bis : Article where
  id := "14bis"
  title := "Artículo 14 bis"
  chapter := "PrimeraParte"
  adopted := none
  edits := [
    ⟨.convencion 1957, "artículo nuevo a continuación del 14", 19571024, .create law!"Artículo 14 bis.- El trabajo en sus diversas formas gozará de la protección de las leyes, las que asegurarán al trabajador: condiciones dignas y equitativas de labor, jornada limitada; descanso y vacaciones pagados; retribución justa; salario mínimo vital móvil; igual remuneración por igual tarea; participación en las ganancias de las empresas, con control de la producción y colaboración en la dirección; protección contra el despido arbitrario; estabilidad del empleado público; organización sindical libre y democrática, reconocida por la simple inscripción en un registro especial.\nQueda garantizado a los gremios: concertar convenios colectivos de trabajo; recurrir a la conciliación y al arbitraje; el derecho de huelga. Los representantes gremiales gozarán de las garantías necesarias para el cumplimiento de su gestión sindical y las relacionadas con la estabilidad de su empleo.\nEl Estado otorgará los beneficios de la seguridad social, que tendrá carácter de integral e irrenunciable. En especial, la ley establecerá: el seguro social obligatorio, que estará a cargo de entidades nacionales o provinciales con autonomía financiera y económica, administradas por los interesados con participación del Estado, sin que pueda existir superposición de aportes; jubilaciones y pensiones móviles; la protección integral de la familia; la defensa del bien de familia; la compensación económica familiar y el acceso a una vivienda digna."⟩]
  today := some law!"Artículo 14 bis.- El trabajo en sus diversas formas gozará de la protección de las leyes, las que asegurarán al trabajador: condiciones dignas y equitativas de labor, jornada limitada; descanso y vacaciones pagados; retribución justa; salario mínimo vital móvil; igual remuneración por igual tarea; participación en las ganancias de las empresas, con control de la producción y colaboración en la dirección; protección contra el despido arbitrario; estabilidad del empleado público; organización sindical libre y democrática, reconocida por la simple inscripción en un registro especial.\nQueda garantizado a los gremios: concertar convenios colectivos de trabajo; recurrir a la conciliación y al arbitraje; el derecho de huelga. Los representantes gremiales gozarán de las garantías necesarias para el cumplimiento de su gestión sindical y las relacionadas con la estabilidad de su empleo.\nEl Estado otorgará los beneficios de la seguridad social, que tendrá carácter de integral e irrenunciable. En especial, la ley establecerá: el seguro social obligatorio, que estará a cargo de entidades nacionales o provinciales con autonomía financiera y económica, administradas por los interesados con participación del Estado, sin que pueda existir superposición de aportes; jubilaciones y pensiones móviles; la protección integral de la familia; la defensa del bien de familia; la compensación económica familiar y el acceso a una vivienda digna."

def a15 : Article where
  id := "15"
  title := "Artículo 15"
  chapter := "PrimeraParte"
  adopted := none
  edits := [
    ⟨.convencion 1853, "", 18530501, .create law!"Artículo 15.- En la Confederación Argentina no hay esclavos: los pocos que hoy existen quedan libres desde la jura de esta Constitución; y una ley especial reglará las indemnizaciones a que dé lugar esta declaración. Todo contrato de compra y venta de personas es un crimen de que serán responsables los que lo celebrasen, y el escribano o funcionario que lo autorice."⟩,
    ⟨.convencion 1860, "reforma 6ª", 18600923, .splice 374 law!"." law!". Y los esclavos que de cualquier modo se introduzcan quedan libres por el solo hecho de pisar el territorio de la República."⟩,
    ⟨.convencion 1860, "texto concordado", 18600925, .splice 21 law!"Confederación" law!"Nación"⟩]
  today := some law!"Artículo 15.- En la Nación Argentina no hay esclavos: los pocos que hoy existen quedan libres desde la jura de esta Constitución; y una ley especial reglará las indemnizaciones a que dé lugar esta declaración. Todo contrato de compra y venta de personas es un crimen de que serán responsables los que lo celebrasen, y el escribano o funcionario que lo autorice. Y los esclavos que de cualquier modo se introduzcan quedan libres por el solo hecho de pisar el territorio de la República."

def a16 : Article where
  id := "16"
  title := "Artículo 16"
  chapter := "PrimeraParte"
  adopted := none
  edits := [
    ⟨.convencion 1853, "", 18530501, .create law!"Artículo 16.- La Confederación Argentina no admite prerrogativas de sangre, ni de nacimiento: no hay en ella fueros personales ni títulos de nobleza. Todos sus habitantes son iguales ante la ley, y admisibles en los empleos sin otra consideración que la idoneidad. La igualdad es la base del impuesto y de las cargas públicas."⟩,
    ⟨.convencion 1860, "texto concordado (ninguna reforma del Códice toca el art. 16)", 18600925, .splice 236 law!"consideración" law!"condición"⟩,
    ⟨.convencion 1860, "texto concordado", 18600925, .splice 18 law!"Confederación" law!"Nación"⟩]
  today := some law!"Artículo 16.- La Nación Argentina no admite prerrogativas de sangre, ni de nacimiento: no hay en ella fueros personales ni títulos de nobleza. Todos sus habitantes son iguales ante la ley, y admisibles en los empleos sin otra condición que la idoneidad. La igualdad es la base del impuesto y de las cargas públicas."

def a17 : Article where
  id := "17"
  title := "Artículo 17"
  chapter := "PrimeraParte"
  adopted := none
  edits := [
    ⟨.convencion 1853, "", 18530501, .create law!"Artículo 17.- La propiedad es inviolable, y ningún habitante de la Confederación puede ser privado de ella, sino en virtud de sentencia fundada en ley. La expropiación por causa de utilidad pública, debe ser calificada por ley y previamente indemnizada. Sólo el Congreso impone las contribuciones que se expresan en el Artículo 4º. Ningún servicio personal es exigible, sino en virtud de ley o de sentencia fundada en ley. Todo autor o inventor es propietario exclusivo de su obra, invento o descubrimiento, por el término que le acuerde la ley. La confiscación de bienes queda borrada para siempre del Código Penal argentino. Ningún cuerpo armado puede hacer requisiciones, ni exigir auxilios de ninguna especie."⟩,
    ⟨.convencion 1860, "texto concordado", 18600925, .splice 69 law!"Confederación" law!"Nación"⟩]
  today := some law!"Artículo 17.- La propiedad es inviolable, y ningún habitante de la Nación puede ser privado de ella, sino en virtud de sentencia fundada en ley. La expropiación por causa de utilidad pública, debe ser calificada por ley y previamente indemnizada. Sólo el Congreso impone las contribuciones que se expresan en el Artículo 4º. Ningún servicio personal es exigible, sino en virtud de ley o de sentencia fundada en ley. Todo autor o inventor es propietario exclusivo de su obra, invento o descubrimiento, por el término que le acuerde la ley. La confiscación de bienes queda borrada para siempre del Código Penal argentino. Ningún cuerpo armado puede hacer requisiciones, ni exigir auxilios de ninguna especie."

def a18 : Article where
  id := "18"
  title := "Artículo 18"
  chapter := "PrimeraParte"
  adopted := none
  edits := [
    ⟨.convencion 1853, "", 18530501, .create law!"Artículo 18.- Ningún habitante de la Confederación puede ser penado sin juicio previo fundado en ley anterior al hecho del proceso, ni juzgado por comisiones especiales, o sacado de los jueces designados por la ley antes del hecho de la causa. Nadie puede ser obligado a declarar contra sí mismo; ni arrestado sino en virtud de orden escrita de autoridad competente. Es inviolable la defensa en juicio de la persona y de los derechos. El domicilio es inviolable, como también la correspondencia epistolar y los papeles privados; y una ley determinará en qué casos y con qué justificativos podrá procederse a su allanamiento y ocupación. Quedan abolidas para siempre la pena de muerte por causas políticas, toda especie de tormento, los azotes y las ejecuciones a lanza o cuchillo. Las cárceles de la Confederación serán sanas y limpias, para seguridad y no para castigo de los reos detenidos en ellas, y toda medida que a pretexto de precaución conduzca a mortificarlos más allá de lo que aquélla exija, hará responsable al juez que la autorice."⟩,
    ⟨.convencion 1860, "reforma 7ª", 18600923, .splice 741 law!", los azotes y las ejecuciones a lanza o cuchillo." law!" y los azotes."⟩,
    ⟨.convencion 1860, "texto concordado (concordancia tras la reforma 7ª; el Códice no lo menciona)", 18600925, .splice 654 law!"abolidas" law!"abolidos"⟩,
    ⟨.convencion 1860, "texto concordado", 18600925, .splice 39 law!"Confederación" law!"Nación"⟩,
    ⟨.convencion 1860, "texto concordado", 18600925, .splice 769 law!"Confederación" law!"Nación"⟩]
  today := some law!"Artículo 18.- Ningún habitante de la Nación puede ser penado sin juicio previo fundado en ley anterior al hecho del proceso, ni juzgado por comisiones especiales, o sacado de los jueces designados por la ley antes del hecho de la causa. Nadie puede ser obligado a declarar contra sí mismo; ni arrestado sino en virtud de orden escrita de autoridad competente. Es inviolable la defensa en juicio de la persona y de los derechos. El domicilio es inviolable, como también la correspondencia epistolar y los papeles privados; y una ley determinará en qué casos y con qué justificativos podrá procederse a su allanamiento y ocupación. Quedan abolidos para siempre la pena de muerte por causas políticas, toda especie de tormento y los azotes. Las cárceles de la Nación serán sanas y limpias, para seguridad y no para castigo de los reos detenidos en ellas, y toda medida que a pretexto de precaución conduzca a mortificarlos más allá de lo que aquélla exija, hará responsable al juez que la autorice."

def a19 : Article where
  id := "19"
  title := "Artículo 19"
  chapter := "PrimeraParte"
  adopted := none
  edits := [
    ⟨.convencion 1853, "", 18530501, .create law!"Artículo 19.- Las acciones privadas de los hombres que de ningún modo ofendan al orden y a la moral pública, ni perjudiquen a un tercero, están sólo reservadas a Dios, y exentas de la autoridad de los magistrados. Ningún habitante de la Confederación será obligado a hacer lo que no manda la ley, ni privado de lo que ella no prohíbe."⟩,
    ⟨.convencion 1860, "texto concordado", 18600925, .splice 243 law!"Confederación" law!"Nación"⟩]
  today := some law!"Artículo 19.- Las acciones privadas de los hombres que de ningún modo ofendan al orden y a la moral pública, ni perjudiquen a un tercero, están sólo reservadas a Dios, y exentas de la autoridad de los magistrados. Ningún habitante de la Nación será obligado a hacer lo que no manda la ley, ni privado de lo que ella no prohíbe."

def a20 : Article where
  id := "20"
  title := "Artículo 20"
  chapter := "PrimeraParte"
  adopted := none
  edits := [
    ⟨.convencion 1853, "", 18530501, .create law!"Artículo 20.- Los extranjeros gozan en el territorio de la Confederación de todos los derechos civiles del ciudadano; pueden ejercer su industria, comercio y profesión; poseer bienes raíces, comprarlos y enajenarlos; navegar los ríos y costas; ejercer libremente su culto; testar y casarse conforme a las leyes. No están obligados a admitir la ciudadanía, ni a pagar contribuciones forzosas extraordinarias. Obtienen nacionalización residiendo dos años continuos en la Confederación; pero la autoridad puede acortar este término a favor del que lo solicite, alegando y probando servicios a la República."⟩,
    ⟨.convencion 1860, "texto concordado", 18600925, .splice 60 law!"Confederación" law!"Nación"⟩,
    ⟨.convencion 1860, "texto concordado", 18600925, .splice 471 law!"Confederación" law!"Nación"⟩]
  today := some law!"Artículo 20.- Los extranjeros gozan en el territorio de la Nación de todos los derechos civiles del ciudadano; pueden ejercer su industria, comercio y profesión; poseer bienes raíces, comprarlos y enajenarlos; navegar los ríos y costas; ejercer libremente su culto; testar y casarse conforme a las leyes. No están obligados a admitir la ciudadanía, ni a pagar contribuciones forzosas extraordinarias. Obtienen nacionalización residiendo dos años continuos en la Nación; pero la autoridad puede acortar este término a favor del que lo solicite, alegando y probando servicios a la República."

def a21 : Article where
  id := "21"
  title := "Artículo 21"
  chapter := "PrimeraParte"
  adopted := none
  edits := [
    ⟨.convencion 1853, "", 18530501, .create law!"Artículo 21.- Todo ciudadano argentino está obligado a armarse en defensa de la patria y de esta Constitución, conforme a las leyes que al efecto dicte el Congreso y a los decretos del Ejecutivo nacional. Los ciudadanos por naturalización son libres de prestar o no este servicio por el término de diez años contados desde el día en que obtengan su carta de ciudadanía."⟩]
  today := some law!"Artículo 21.- Todo ciudadano argentino está obligado a armarse en defensa de la patria y de esta Constitución, conforme a las leyes que al efecto dicte el Congreso y a los decretos del Ejecutivo nacional. Los ciudadanos por naturalización son libres de prestar o no este servicio por el término de diez años contados desde el día en que obtengan su carta de ciudadanía."

def a22 : Article where
  id := "22"
  title := "Artículo 22"
  chapter := "PrimeraParte"
  adopted := none
  edits := [
    ⟨.convencion 1853, "", 18530501, .create law!"Artículo 22.- El pueblo no delibera ni gobierna, sino por medio de sus representantes y autoridades creadas por esta Constitución. Toda fuerza armada o reunión de personas que se atribuya los derechos del pueblo y peticione a nombre de éste, comete delito de sedición."⟩]
  today := some law!"Artículo 22.- El pueblo no delibera ni gobierna, sino por medio de sus representantes y autoridades creadas por esta Constitución. Toda fuerza armada o reunión de personas que se atribuya los derechos del pueblo y peticione a nombre de éste, comete delito de sedición."

def a23 : Article where
  id := "23"
  title := "Artículo 23"
  chapter := "PrimeraParte"
  adopted := none
  edits := [
    ⟨.convencion 1853, "", 18530501, .create law!"Artículo 23.- En caso de conmoción interior o de ataque exterior que pongan en peligro el ejercicio de esta Constitución y de las autoridades creadas por ella, se declarará en estado de sitio la provincia o territorio en donde exista la perturbación del orden, quedando suspensas allí las garantías constitucionales. Pero durante esta suspensión no podrá el presidente de la República condenar por sí ni aplicar penas. Su poder se limitará en tal caso respecto de las personas, a arrestarlas o trasladarlas de un punto a otro de la Confederación, si ellas no prefiriesen salir fuera del territorio argentino."⟩,
    ⟨.convencion 1860, "texto concordado", 18600925, .splice 544 law!"Confederación" law!"Nación"⟩]
  today := some law!"Artículo 23.- En caso de conmoción interior o de ataque exterior que pongan en peligro el ejercicio de esta Constitución y de las autoridades creadas por ella, se declarará en estado de sitio la provincia o territorio en donde exista la perturbación del orden, quedando suspensas allí las garantías constitucionales. Pero durante esta suspensión no podrá el presidente de la República condenar por sí ni aplicar penas. Su poder se limitará en tal caso respecto de las personas, a arrestarlas o trasladarlas de un punto a otro de la Nación, si ellas no prefiriesen salir fuera del territorio argentino."

def a24 : Article where
  id := "24"
  title := "Artículo 24"
  chapter := "PrimeraParte"
  adopted := none
  edits := [
    ⟨.convencion 1853, "", 18530501, .create law!"Artículo 24.- El Congreso promoverá la reforma de la actual legislación en todos sus ramos, y el establecimiento del juicio por jurados."⟩]
  today := some law!"Artículo 24.- El Congreso promoverá la reforma de la actual legislación en todos sus ramos, y el establecimiento del juicio por jurados."

def a25 : Article where
  id := "25"
  title := "Artículo 25"
  chapter := "PrimeraParte"
  adopted := none
  edits := [
    ⟨.convencion 1853, "", 18530501, .create law!"Artículo 25.- El Gobierno federal fomentará la inmigración europea; y no podrá restringir, limitar ni gravar con impuesto alguno la entrada en el territorio argentino de los extranjeros que traigan por objeto labrar la tierra, mejorar las industrias, e introducir y enseñar las ciencias y las artes."⟩]
  today := some law!"Artículo 25.- El Gobierno federal fomentará la inmigración europea; y no podrá restringir, limitar ni gravar con impuesto alguno la entrada en el territorio argentino de los extranjeros que traigan por objeto labrar la tierra, mejorar las industrias, e introducir y enseñar las ciencias y las artes."

def a26 : Article where
  id := "26"
  title := "Artículo 26"
  chapter := "PrimeraParte"
  adopted := none
  edits := [
    ⟨.convencion 1853, "", 18530501, .create law!"Artículo 26.- La navegación de los ríos interiores de la Confederación es libre para todas las banderas, con sujeción únicamente a los reglamentos que dicte la autoridad nacional."⟩,
    ⟨.convencion 1860, "texto concordado", 18600925, .splice 60 law!"Confederación" law!"Nación"⟩]
  today := some law!"Artículo 26.- La navegación de los ríos interiores de la Nación es libre para todas las banderas, con sujeción únicamente a los reglamentos que dicte la autoridad nacional."

def a27 : Article where
  id := "27"
  title := "Artículo 27"
  chapter := "PrimeraParte"
  adopted := none
  edits := [
    ⟨.convencion 1853, "", 18530501, .create law!"Artículo 27.- El Gobierno federal está obligado a afianzar sus relaciones de paz y comercio con las potencias extranjeras por medio de tratados que estén en conformidad con los principios de derecho público establecidos en esta Constitución."⟩]
  today := some law!"Artículo 27.- El Gobierno federal está obligado a afianzar sus relaciones de paz y comercio con las potencias extranjeras por medio de tratados que estén en conformidad con los principios de derecho público establecidos en esta Constitución."

def a28 : Article where
  id := "28"
  title := "Artículo 28"
  chapter := "PrimeraParte"
  adopted := none
  edits := [
    ⟨.convencion 1853, "", 18530501, .create law!"Artículo 28.- Los principios, garantías y derechos reconocidos en los anteriores artículos, no podrán ser alterados por las leyes que reglamenten su ejercicio."⟩]
  today := some law!"Artículo 28.- Los principios, garantías y derechos reconocidos en los anteriores artículos, no podrán ser alterados por las leyes que reglamenten su ejercicio."

def a29 : Article where
  id := "29"
  title := "Artículo 29"
  chapter := "PrimeraParte"
  adopted := none
  edits := [
    ⟨.convencion 1853, "", 18530501, .create law!"Artículo 29.- El Congreso no puede conceder al Ejecutivo nacional, ni las Legislaturas provinciales a los gobernadores de provincia, facultades extraordinarias, ni la suma del poder público, ni otorgarles sumisiones o supremacías por las que la vida, el honor o las fortunas de los argentinos queden a merced de gobiernos o persona alguna. Actos de esta naturaleza llevan consigo una nulidad insanable, y sujetarán a los que los formulen, consientan o firmen, a la responsabilidad y pena de los infames traidores a la patria."⟩]
  today := some law!"Artículo 29.- El Congreso no puede conceder al Ejecutivo nacional, ni las Legislaturas provinciales a los gobernadores de provincia, facultades extraordinarias, ni la suma del poder público, ni otorgarles sumisiones o supremacías por las que la vida, el honor o las fortunas de los argentinos queden a merced de gobiernos o persona alguna. Actos de esta naturaleza llevan consigo una nulidad insanable, y sujetarán a los que los formulen, consientan o firmen, a la responsabilidad y pena de los infames traidores a la patria."

def a30 : Article where
  id := "30"
  title := "Artículo 30"
  chapter := "PrimeraParte"
  adopted := none
  edits := [
    ⟨.convencion 1853, "", 18530501, .create law!"Artículo 30.- La Constitución puede reformarse en el todo o en cualquiera de sus partes, pasados diez años desde el día en que la juren los Pueblos. La necesidad de reforma debe ser declarada por el Congreso con el voto de dos terceras partes, al menos, de sus miembros; pero no se efectuará sino por una Convención convocada al efecto."⟩,
    ⟨.convencion 1860, "reforma 8ª", 18600923, .splice 89 law!", pasados diez años desde el día en que la juren los Pueblos." law!"."⟩]
  today := some law!"Artículo 30.- La Constitución puede reformarse en el todo o en cualquiera de sus partes. La necesidad de reforma debe ser declarada por el Congreso con el voto de dos terceras partes, al menos, de sus miembros; pero no se efectuará sino por una Convención convocada al efecto."

def a31 : Article where
  id := "31"
  title := "Artículo 31"
  chapter := "PrimeraParte"
  adopted := none
  edits := [
    ⟨.convencion 1853, "", 18530501, .create law!"Artículo 31.- Esta Constitución, las leyes de la Confederación que en su consecuencia se dicten por el Congreso y los tratados con las potencias extranjeras son la ley suprema de la Nación; y las autoridades de cada provincia están obligadas a conformarse a ellas, no obstante cualquiera disposición en contrario que contengan las leyes o constituciones provinciales."⟩,
    ⟨.convencion 1860, "reforma 9ª", 18600923, .splice 372 law!"." law!", salvo para la provincia de Buenos Aires, los tratados ratificados después del Pacto de 11 de noviembre de 1859."⟩,
    ⟨.convencion 1860, "texto concordado", 18600925, .splice 263 law!"ellas" law!"ella"⟩,
    ⟨.convencion 1860, "texto concordado", 18600925, .splice 51 law!"Confederación" law!"Nación"⟩]
  today := some law!"Artículo 31.- Esta Constitución, las leyes de la Nación que en su consecuencia se dicten por el Congreso y los tratados con las potencias extranjeras son la ley suprema de la Nación; y las autoridades de cada provincia están obligadas a conformarse a ella, no obstante cualquiera disposición en contrario que contengan las leyes o constituciones provinciales, salvo para la provincia de Buenos Aires, los tratados ratificados después del Pacto de 11 de noviembre de 1859."

def a32 : Article where
  id := "32"
  title := "Artículo 32"
  chapter := "PrimeraParte"
  adopted := none
  edits := [
    ⟨.convencion 1860, "reforma 10ª", 18600923, .create law!"Artículo 32.- El Congreso federal no dictará leyes que restrinjan la libertad de imprenta o establezcan sobre ella la jurisdicción federal."⟩]
  today := some law!"Artículo 32.- El Congreso federal no dictará leyes que restrinjan la libertad de imprenta o establezcan sobre ella la jurisdicción federal."

def a33 : Article where
  id := "33"
  title := "Artículo 33"
  chapter := "PrimeraParte"
  adopted := none
  edits := [
    ⟨.convencion 1860, "reforma 10ª", 18600923, .create law!"Artículo 33.- Las declaraciones, derechos y garantías que enumera la Constitución no serán entendidas como negación de otros derechos y garantías no enumerados; pero que nacen del principio de la soberanía del pueblo y de la forma republicana de gobierno."⟩,
    ⟨.convencion 1860, "texto concordado", 18600925, .splice 95 law!"entendidas" law!"entendidos"⟩]
  today := some law!"Artículo 33.- Las declaraciones, derechos y garantías que enumera la Constitución no serán entendidos como negación de otros derechos y garantías no enumerados; pero que nacen del principio de la soberanía del pueblo y de la forma republicana de gobierno."

def a34 : Article where
  id := "34"
  title := "Artículo 34"
  chapter := "PrimeraParte"
  adopted := none
  edits := [
    ⟨.convencion 1860, "reforma 10ª", 18600923, .create law!"Artículo 34.- Los jueces de las cortes federales no podrán serlo al mismo tiempo de los tribunales de provincia, ni el servicio federal, tanto en lo civil como en lo militar da residencia en la provincia en que se ejerza, y que no sea la del domicilio habitual del empleado, entendiéndose esto para los efectos de optar a empleos en la provincia en que accidentalmente se encuentre."⟩,
    ⟨.print, "sin norma que lo explique: el art. 34 no estaba habilitado (Ley 24.309, art. 7)", 19940823, .splice 375 law!"encuentre" law!"encuentren"⟩]
  today := some law!"Artículo 34.- Los jueces de las cortes federales no podrán serlo al mismo tiempo de los tribunales de provincia, ni el servicio federal, tanto en lo civil como en lo militar da residencia en la provincia en que se ejerza, y que no sea la del domicilio habitual del empleado, entendiéndose esto para los efectos de optar a empleos en la provincia en que accidentalmente se encuentren."

def a35 : Article where
  id := "35"
  title := "Artículo 35"
  chapter := "PrimeraParte"
  adopted := none
  edits := [
    ⟨.convencion 1860, "reforma 10ª", 18600923, .create law!"Artículo 35.- Las denominaciones adoptadas sucesivamente desde 1810 hasta el presente, a saber: Provincias Unidas del Río de la Plata, República Argentina, Confederación Argentina, serán en adelante nombres oficiales indistintamente para la designación del Gobierno y territorio de las provincias, empleándose las palabras \"Nación Argentina\" en la formación y sanción de las leyes."⟩]
  today := some law!"Artículo 35.- Las denominaciones adoptadas sucesivamente desde 1810 hasta el presente, a saber: Provincias Unidas del Río de la Plata, República Argentina, Confederación Argentina, serán en adelante nombres oficiales indistintamente para la designación del Gobierno y territorio de las provincias, empleándose las palabras \"Nación Argentina\" en la formación y sanción de las leyes."

def a36 : Article where
  id := "36"
  title := "Artículo 36"
  chapter := "PrimeraParte"
  adopted := none
  edits := [
    ⟨.convencion 1994, "", 19940824, .create law!"Artículo 36.- Esta Constitución mantendrá su imperio aun cuando se interrumpiere su observancia por actos de fuerza contra el orden institucional y el sistema democrático. Estos actos serán insanablemente nulos.\nSus autores serán pasibles de la sanción prevista en el Artículo 29, inhabilitados a perpetuidad para ocupar cargos públicos y excluidos de los beneficios del indulto y la conmutación de penas.\nTendrán las mismas sanciones quienes, como consecuencia de estos actos, usurparen funciones previstas para las autoridades de esta Constitución o las de las provincias, los que responderán civil y penalmente de sus actos. Las acciones respectivas serán imprescriptibles.\nTodos los ciudadanos tienen el derecho de resistencia contra quienes ejecutaren los actos de fuerza enunciados en este artículo.\nAtentará asimismo contra el sistema democrático quien incurriere en grave delito doloso contra el Estado que conlleve enriquecimiento, quedando inhabilitado por el tiempo que las leyes determinen para ocupar cargos o empleos públicos.\nEl Congreso sancionará una ley sobre ética pública para el ejercicio de la función."⟩]
  today := some law!"Artículo 36.- Esta Constitución mantendrá su imperio aun cuando se interrumpiere su observancia por actos de fuerza contra el orden institucional y el sistema democrático. Estos actos serán insanablemente nulos.\nSus autores serán pasibles de la sanción prevista en el Artículo 29, inhabilitados a perpetuidad para ocupar cargos públicos y excluidos de los beneficios del indulto y la conmutación de penas.\nTendrán las mismas sanciones quienes, como consecuencia de estos actos, usurparen funciones previstas para las autoridades de esta Constitución o las de las provincias, los que responderán civil y penalmente de sus actos. Las acciones respectivas serán imprescriptibles.\nTodos los ciudadanos tienen el derecho de resistencia contra quienes ejecutaren los actos de fuerza enunciados en este artículo.\nAtentará asimismo contra el sistema democrático quien incurriere en grave delito doloso contra el Estado que conlleve enriquecimiento, quedando inhabilitado por el tiempo que las leyes determinen para ocupar cargos o empleos públicos.\nEl Congreso sancionará una ley sobre ética pública para el ejercicio de la función."

def a37 : Article where
  id := "37"
  title := "Artículo 37"
  chapter := "PrimeraParte"
  adopted := none
  edits := [
    ⟨.convencion 1994, "", 19940824, .create law!"Artículo 37.- Esta Constitución garantiza el pleno ejercicio de los derechos políticos, con arreglo al principio de la soberanía popular y de las leyes que se dicten en consecuencia. El sufragio es universal, igual, secreto y obligatorio.\nLa igualdad real de oportunidades entre varones y mujeres para el acceso a cargos electivos y partidarios se garantizará por acciones positivas en la regulación de los partidos políticos y en el régimen electoral."⟩]
  today := some law!"Artículo 37.- Esta Constitución garantiza el pleno ejercicio de los derechos políticos, con arreglo al principio de la soberanía popular y de las leyes que se dicten en consecuencia. El sufragio es universal, igual, secreto y obligatorio.\nLa igualdad real de oportunidades entre varones y mujeres para el acceso a cargos electivos y partidarios se garantizará por acciones positivas en la regulación de los partidos políticos y en el régimen electoral."

def a38 : Article where
  id := "38"
  title := "Artículo 38"
  chapter := "PrimeraParte"
  adopted := none
  edits := [
    ⟨.convencion 1994, "", 19940824, .create law!"Artículo 38.- Los partidos políticos son instituciones fundamentales del sistema democrático.\nSu creación y el ejercicio de sus actividades son libres dentro del respeto a esta Constitución, la que garantiza su organización y funcionamiento democráticos, la representación de las minorías, la competencia para la postulación de candidatos a cargos públicos electivos, el acceso a la información pública y la difusión de sus ideas.\nEl Estado contribuye al sostenimiento económico de sus actividades y de la capacitación de sus dirigentes.\nLos partidos políticos deberán dar publicidad del origen y destino de sus fondos y patrimonio."⟩]
  today := some law!"Artículo 38.- Los partidos políticos son instituciones fundamentales del sistema democrático.\nSu creación y el ejercicio de sus actividades son libres dentro del respeto a esta Constitución, la que garantiza su organización y funcionamiento democráticos, la representación de las minorías, la competencia para la postulación de candidatos a cargos públicos electivos, el acceso a la información pública y la difusión de sus ideas.\nEl Estado contribuye al sostenimiento económico de sus actividades y de la capacitación de sus dirigentes.\nLos partidos políticos deberán dar publicidad del origen y destino de sus fondos y patrimonio."

def a39 : Article where
  id := "39"
  title := "Artículo 39"
  chapter := "PrimeraParte"
  adopted := none
  edits := [
    ⟨.convencion 1994, "", 19940824, .create law!"Artículo 39.- Los ciudadanos tienen el derecho de iniciativa para presentar proyectos de ley en la Cámara de Diputados. El Congreso deberá darles expreso tratamiento dentro del término de doce meses.\nEl Congreso, con el voto de la mayoría absoluta de la totalidad de los miembros de cada Cámara, sancionará una ley reglamentaria que no podrá exigir más del tres por ciento del padrón electoral nacional, dentro del cual deberá contemplar una adecuada distribución territorial para suscribir la iniciativa.\nNo serán objeto de iniciativa popular los proyectos referidos a reforma constitucional, tratados internacionales, tributos, presupuesto y materia penal."⟩]
  today := some law!"Artículo 39.- Los ciudadanos tienen el derecho de iniciativa para presentar proyectos de ley en la Cámara de Diputados. El Congreso deberá darles expreso tratamiento dentro del término de doce meses.\nEl Congreso, con el voto de la mayoría absoluta de la totalidad de los miembros de cada Cámara, sancionará una ley reglamentaria que no podrá exigir más del tres por ciento del padrón electoral nacional, dentro del cual deberá contemplar una adecuada distribución territorial para suscribir la iniciativa.\nNo serán objeto de iniciativa popular los proyectos referidos a reforma constitucional, tratados internacionales, tributos, presupuesto y materia penal."

def a40 : Article where
  id := "40"
  title := "Artículo 40"
  chapter := "PrimeraParte"
  adopted := none
  edits := [
    ⟨.convencion 1994, "", 19940824, .create law!"Artículo 40.- El Congreso, a iniciativa de la Cámara de Diputados, podrá someter a consulta popular un proyecto de ley. La ley de convocatoria no podrá ser vetada. El voto afirmativo del proyecto por el pueblo de la Nación lo convertirá en ley y su promulgación será automática.\nEl Congreso o el presidente de la Nación, dentro de sus respectivas competencias, podrán convocar a consulta popular no vinculante. En este caso el voto no será obligatorio.\nEl Congreso, con el voto de la mayoría absoluta de la totalidad de los miembros de cada Cámara, reglamentará las materias, procedimientos y oportunidad de la consulta popular."⟩]
  today := some law!"Artículo 40.- El Congreso, a iniciativa de la Cámara de Diputados, podrá someter a consulta popular un proyecto de ley. La ley de convocatoria no podrá ser vetada. El voto afirmativo del proyecto por el pueblo de la Nación lo convertirá en ley y su promulgación será automática.\nEl Congreso o el presidente de la Nación, dentro de sus respectivas competencias, podrán convocar a consulta popular no vinculante. En este caso el voto no será obligatorio.\nEl Congreso, con el voto de la mayoría absoluta de la totalidad de los miembros de cada Cámara, reglamentará las materias, procedimientos y oportunidad de la consulta popular."

def a41 : Article where
  id := "41"
  title := "Artículo 41"
  chapter := "PrimeraParte"
  adopted := none
  edits := [
    ⟨.convencion 1994, "", 19940824, .create law!"Artículo 41.- Todos los habitantes gozan del derecho a un ambiente sano, equilibrado, apto para el desarrollo humano y para que las actividades productivas satisfagan las necesidades presentes sin comprometer las de las generaciones futuras; y tienen el deber de preservarlo. El daño ambiental generará prioritariamente la obligación de recomponer, según lo establezca la ley.\nLas autoridades proveerán a la protección de este derecho, a la utilización racional de los recursos naturales, a la preservación del patrimonio natural y cultural y de la diversidad biológica, y a la información y educación ambientales.\nCorresponde a la Nación dictar las normas que contengan los presupuestos mínimos de protección, y a las provincias, las necesarias para complementarlas, sin que aquéllas alteren las jurisdicciones locales.\nSe prohíbe el ingreso al territorio nacional de residuos actual o potencialmente peligrosos, y de los radiactivos."⟩]
  today := some law!"Artículo 41.- Todos los habitantes gozan del derecho a un ambiente sano, equilibrado, apto para el desarrollo humano y para que las actividades productivas satisfagan las necesidades presentes sin comprometer las de las generaciones futuras; y tienen el deber de preservarlo. El daño ambiental generará prioritariamente la obligación de recomponer, según lo establezca la ley.\nLas autoridades proveerán a la protección de este derecho, a la utilización racional de los recursos naturales, a la preservación del patrimonio natural y cultural y de la diversidad biológica, y a la información y educación ambientales.\nCorresponde a la Nación dictar las normas que contengan los presupuestos mínimos de protección, y a las provincias, las necesarias para complementarlas, sin que aquéllas alteren las jurisdicciones locales.\nSe prohíbe el ingreso al territorio nacional de residuos actual o potencialmente peligrosos, y de los radiactivos."

def a42 : Article where
  id := "42"
  title := "Artículo 42"
  chapter := "PrimeraParte"
  adopted := none
  edits := [
    ⟨.convencion 1994, "", 19940824, .create law!"Artículo 42.- Los consumidores y usuarios de bienes y servicios tienen derecho, en la relación de consumo, a la protección de su salud, seguridad e intereses económicos; a una información adecuada y veraz; a la libertad de elección, y a condiciones de trato equitativo y digno.\nLas autoridades proveerán a la protección de esos derechos, a la educación para el consumo, a la defensa de la competencia contra toda forma de distorsión de los mercados, al control de los monopolios naturales y legales, al de la calidad y eficiencia de los servicios públicos, y a la constitución de asociaciones de consumidores y de usuarios.\nLa legislación establecerá procedimientos eficaces para la prevención y solución de conflictos, y los marcos regulatorios de los servicios públicos de competencia nacional, previendo la necesaria participación de las asociaciones de consumidores y usuarios y de las provincias interesadas, en los organismos de control."⟩]
  today := some law!"Artículo 42.- Los consumidores y usuarios de bienes y servicios tienen derecho, en la relación de consumo, a la protección de su salud, seguridad e intereses económicos; a una información adecuada y veraz; a la libertad de elección, y a condiciones de trato equitativo y digno.\nLas autoridades proveerán a la protección de esos derechos, a la educación para el consumo, a la defensa de la competencia contra toda forma de distorsión de los mercados, al control de los monopolios naturales y legales, al de la calidad y eficiencia de los servicios públicos, y a la constitución de asociaciones de consumidores y de usuarios.\nLa legislación establecerá procedimientos eficaces para la prevención y solución de conflictos, y los marcos regulatorios de los servicios públicos de competencia nacional, previendo la necesaria participación de las asociaciones de consumidores y usuarios y de las provincias interesadas, en los organismos de control."

def a43 : Article where
  id := "43"
  title := "Artículo 43"
  chapter := "PrimeraParte"
  adopted := none
  edits := [
    ⟨.convencion 1994, "", 19940824, .create law!"Artículo 43.- Toda persona puede interponer acción expedita y rápida de amparo, siempre que no exista otro medio judicial más idóneo, contra todo acto u omisión de autoridades públicas o de particulares, que en forma actual o inminente lesione, restrinja, altere o amenace, con arbitrariedad o ilegalidad manifiesta, derechos y garantías reconocidos por esta Constitución, un tratado o una ley. En el caso, el juez podrá declarar la inconstitucionalidad de la norma en que se funde el acto u omisión lesiva.\nPodrán interponer esta acción contra cualquier forma de discriminación y en lo relativo a los derechos que protegen al ambiente, a la competencia, al usuario y al consumidor, así como a los derechos de incidencia colectiva en general, el afectado, el defensor del pueblo y las asociaciones que propendan a esos fines, registradas conforme a la ley, la que determinará los requisitos y formas de su organización.\nToda persona podrá interponer esta acción para tomar conocimiento de los datos a ella referidos y de su finalidad, que consten en registros o bancos de datos públicos, o los privados destinados a proveer informes, y en caso de falsedad o discriminación, para exigir la supresión, rectificación, confidencialidad o actualización de aquéllos. No podrá afectarse el secreto de las fuentes de información periodística.\nCuando el derecho lesionado, restringido, alterado o amenazado fuera la libertad física, o en caso de agravamiento ilegítimo en la forma o condiciones de detención, o en el de desaparición forzada de personas, la acción de hábeas corpus podrá ser interpuesta por el afectado o por cualquiera en su favor y el juez resolverá de inmediato, aun durante la vigencia del estado de sitio."⟩]
  today := some law!"Artículo 43.- Toda persona puede interponer acción expedita y rápida de amparo, siempre que no exista otro medio judicial más idóneo, contra todo acto u omisión de autoridades públicas o de particulares, que en forma actual o inminente lesione, restrinja, altere o amenace, con arbitrariedad o ilegalidad manifiesta, derechos y garantías reconocidos por esta Constitución, un tratado o una ley. En el caso, el juez podrá declarar la inconstitucionalidad de la norma en que se funde el acto u omisión lesiva.\nPodrán interponer esta acción contra cualquier forma de discriminación y en lo relativo a los derechos que protegen al ambiente, a la competencia, al usuario y al consumidor, así como a los derechos de incidencia colectiva en general, el afectado, el defensor del pueblo y las asociaciones que propendan a esos fines, registradas conforme a la ley, la que determinará los requisitos y formas de su organización.\nToda persona podrá interponer esta acción para tomar conocimiento de los datos a ella referidos y de su finalidad, que consten en registros o bancos de datos públicos, o los privados destinados a proveer informes, y en caso de falsedad o discriminación, para exigir la supresión, rectificación, confidencialidad o actualización de aquéllos. No podrá afectarse el secreto de las fuentes de información periodística.\nCuando el derecho lesionado, restringido, alterado o amenazado fuera la libertad física, o en caso de agravamiento ilegítimo en la forma o condiciones de detención, o en el de desaparición forzada de personas, la acción de hábeas corpus podrá ser interpuesta por el afectado o por cualquiera en su favor y el juez resolverá de inmediato, aun durante la vigencia del estado de sitio."

def primeraParte : List Article := [preambulo, a1, a2, a3, a4, a5, a6, a7, a8, a9, a10, a11, a12, a13, a14, a14bis, a15, a16, a17, a18, a19, a20, a21, a22, a23, a24, a25, a26, a27, a28, a29, a30, a31, a32, a33, a34, a35, a36, a37, a38, a39, a40, a41, a42, a43]

theorem primeraParte_ok : primeraParte.all Article.ok = true := by decide +kernel
theorem primeraParte_accounted : primeraParte.all Article.accounted = true := by decide +kernel

end Carta
