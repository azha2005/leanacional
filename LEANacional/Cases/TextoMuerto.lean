import LEANacional.Const
import LEANacional.Kernel.Search
/-!
# Texto vigente que ya se cumplió o venció

Generado por `tools/muerto.py` + a mano. Dos clases, leídas una por una (lectura, no teorema):
* trece disposiciones transitorias vencidas (de diecisiete);
* frases de artículos permanentes que regulan cosas de 1853-1860.

Lean prueba que cada frase está en el texto vigente y cuántos bytes suman.
-/

namespace Carta.Cases.TextoMuerto

def vencidas : List Article := [t3, t4, t5, t8, t9, t10, t11, t12, t13, t14, t15, t16, t17]

/-- (artículo, frase cumplida). -/
def tramos : List (Article × Text) := [
  (a15, law!"los pocos que hoy existen quedan libres desde la jura de esta Constitución; y una ley especial reglará las indemnizaciones a que dé lugar esta declaración"),
  (a31, law!", salvo para la provincia de Buenos Aires, los tratados ratificados después del Pacto de 11 de noviembre de 1859"),
  (a46, law!"Artículo 46.- Los diputados para la primera Legislatura se nombrarán en la proporción siguiente: por la provincia de Buenos Aires doce: por la de Córdoba seis: por la de Catamarca tres: por la de Corrientes cuatro: por la de Entre Ríos dos: por la de Jujuy dos: por la de Mendoza tres: por la de La Rioja dos: por la de Salta tres: por la de Santiago cuatro: por la de San Juan dos: por la de Santa Fe dos: por la de San Luis dos: y por la de Tucumán tres."),
  (a47, law!"Para la segunda Legislatura deberá realizarse el censo general, y arreglarse a él el número de diputados"),
  (a49, law!"Por esta vez las Legislaturas de las provincias reglarán los medios de hacer efectiva la elección directa de los diputados de la Nación"),
  (a50, law!"; a cuyo efecto los nombrados para la primera Legislatura, luego que se reúnan, sortearán los que deban salir en el primer período"),
  (a112, law!"En la primera instalación de la Corte Suprema, los individuos nombrados prestarán juramento en manos del Presidente de la Nación, de desempeñar sus obligaciones, administrando justicia bien y legalmente, y en conformidad a lo que prescribe la Constitución.")]

def largo (a : Article) : Nat := (a.today.getD Text.empty).len
def sumar (xs : List Nat) : Nat := xs.foldl (· + ·) 0

/-- Cada frase está, tal cual, en el texto vigente. -/
theorem tramos_estan : tramos.all (fun (a, q) => a.speaks 20261210 q) = true := by decide +kernel

theorem trece_de_diecisiete : vencidas.length = 13 ∧ transitorias.length = 17 := by decide +kernel

theorem bytes_totales : sumar (constitution.map largo) = 79367 := by decide +kernel

theorem bytes_vencidas : sumar (vencidas.map largo) = 6304 := by decide +kernel

theorem bytes_tramos : sumar (tramos.map (fun (_, q) => q.len)) = 1372 := by decide +kernel

/-- 7676 de 79367 bytes: menos de un décimo del texto (en palabras, 1244 de 12396, 10,0 %). -/
theorem menos_de_un_decimo : 10 * (sumar (vencidas.map largo) + sumar (tramos.map (fun (_, q) => q.len))) < sumar (constitution.map largo) := by decide +kernel

end Carta.Cases.TextoMuerto
