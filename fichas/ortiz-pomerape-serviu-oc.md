# Patricia Andrea Ortiz von Nordenflycht — Pomerape y órdenes de SERVIU

- **ID:** `ortiz-pomerape-serviu-oc`
- **Categoría:** compras/relaciones con el Estado; patrimonio y actividades.
- **Estado:** borrador listo; enviado al editor para decisión independiente.
- **Fecha de reevaluación:** 2026-11-30.
- **Corte del oro:** `2026-11-27T21:06:24+00:00`.
- **Pista nueva respecto de la ficha 2026-10-04:** la versión previa anotaba una sola OC SERVIU (CLP $712.415.891). La consulta deduplicada actual encuentra cinco OCs únicas bajo el RUT 96.505.020-5, cuatro del SERVIU regional, CLP $1.604.850.377 en total. Se actualiza la materialidad/recurrencia, no la afirmación de intervención personal.

## Pregunta decisiva

¿Es un hecho de interés público suficientemente material para revisión editorial que una jueza que declaró controlar Pomerape haya mantenido esa relación mientras la empresa recibió cinco órdenes estatales —cuatro del SERVIU Arica—, aunque no haya evidencia de intervención personal?

## Hechos verificados

1. InfoProbidad presenta a Patricia Andrea Ortiz von Nordenflycht como jueza del Poder Judicial en su declaración del 14-07-2020, cargo asumido el 06-10-2014. En la misma fuente declara como controladora a SOCIEDAD INDUSTRIAL Y COMERCIAL POMERAPE S.A., RUT 96.505.020-5; “Cantidad / Porcentaje” es 42.727, valor monetario declarado CLP $1.778.073.643 (61.990,14 UF de 14-07-2020). Se describe el campo tal como fue declarado; 42.727 no se interpreta como porcentaje.
2. InfoProbidad del 16-10-2026 la identifica como relatora del Poder Judicial y conserva la sociedad, RUT, dato de cantidad y condición de controladora.
3. Reabiertas las cinco fichas oficiales de Mercado Público para los códigos `1572-814-SE17`, `761984-22-SE17`, `761984-25-SE18`, `761984-3-SE19` y `761984-24-SE20`: todas identifican al proveedor con RUT 96.505.020-5 y modalidad proveniente de licitación pública. Cuatro son del SERVIU de Arica; una es de JUNJI.
4. Deduplicadas por `order_code`, las cinco órdenes suman CLP $1.604.850.377 / 57.605,72 UF (UF calculada por la fecha de cada orden). SERVIU: cuatro órdenes por CLP $1.578.230.305 / 56.606,03 UF. JUNJI: una por CLP $26.620.072 / 999,69 UF. Estados: dos “Aceptada” (JUNJI 2017 y SERVIU 2020) y tres “Enviada a proveedor”. Ningún total se deriva sumando snapshots repetidos.
5. El oro tiene cinco filas por orden única y ninguna compra al Poder Judicial. Las órdenes de SERVIU se refieren a obras civiles/plazas/espacios públicos en Arica. Consultadas las fichas de las OCs, el campo de demandas ante el Tribunal de Contratación Pública dice que no registran demandas.

## SQL reproducible

- `consultas/ortiz-pomerape-serviu-oc-3.sql`: cinco órdenes únicas, deduplicadas por código, con comprador, estado, monto, UF, causal y licitación.
- `consultas/ortiz-pomerape-serviu-oc-4.sql`: serie de DIP por `person_id` y RUT societario.
- `consultas/ortiz-pomerape-serviu-oc-5.sql`: resumen reproducible y totales por comprador.
- `consultas/ortiz-pomerape-serviu-oc-1.sql` y `-2.sql`: consultas de la evaluación anterior (corte 2026-10-02), conservadas para trazabilidad.

## Explicación legítima más fuerte

Las cinco órdenes observadas se tramitaron por licitación pública. El comprador es SERVIU Arica o JUNJI, no el Poder Judicial. Esto es compatible con contratación pública competitiva de obras y servicios, y no prueba irregularidad ni actuación individual de la declarante.

## Evaluación editorial

- **Identidad y primarias:** sí; declaración oficial y fichas de Mercado Público cruzadas por RUT societario.
- **Hecho central:** sí; cinco códigos únicos, fecha/estado/causal/proveedor/comprador/montos cotejados en primarias.
- **Interés/materialidad:** sí como pregunta acotada para auditoría: participación controladora autodeclarada durante cargo judicial y cuatro órdenes públicas al SERVIU regional, >CLP $1.578 millones. No se afirma competencia judicial sobre SERVIU ni intervención.
- **Justicia:** explicita la contratación por licitación pública, los estados y ausencia de prueba individual; no implica conflicto, ilícito ni beneficio personal.
- **Novedad:** el antecedente de 04-10-2026 solo documentaba una OC; cuatro OCs nuevas en el oro actual cambian recurrencia y materialidad. La fila previa en INDICE.md queda reemplazada por el cierre actual del mismo expediente, sin duplicar la pista.

**Decisión:** `borrador listo`. Se remite al editor, no para publicación automática; las preguntas sobre actas de evaluación/recepción y causas judiciales quedan como límites abiertos para su evaluación. No se encontró evidencia de intervención personal.

## Fuentes primarias

- InfoProbidad, DIP 28-03-2017: https://www.infoprobidad.cl/Declaracion/Declaracion?ID=5002788
- InfoProbidad, DIP 14-07-2020: https://www.infoprobidad.cl/Declaracion/BuscarDeclaracion?declaracion=f755e99eca186a2dfdaa32b290e1ba0f
- InfoProbidad, DIP 16-10-2026: https://www.infoprobidad.cl/Declaracion/Declaracion?ID=5126360
- Mercado Público: OCs 1572-814-SE17; 761984-22-SE17; 761984-25-SE18; 761984-3-SE19; 761984-24-SE20 (en borrador)
- El resumen del oro se cita con corte `2026-11-27T21:06:24+00:00`.

## Límite de revisor

La evaluación anterior halló una OC licitada por CLP $712.415.891 y no documentó nexo funcional individual. La nueva evidencia demuestra cinco órdenes únicas —incluidas otras tres al SERVIU además de la ya conocida—, pero no cambia el hecho de que todas constan como licitaciones públicas ni acredita intervención. La relevancia es la magnitud/reiteración y el cargo; el editor debe decidir si alcanza la vara.

## Decisión editorial (2026-11-30): publicado

InfoProbidad 14-07-2020 identifica a Patricia Andrea Ortiz von Nordenflycht como jueza y registra control de Pomerape S.A., RUT 96.505.020-5; el valor 42.727 se deja como cantidad, no porcentaje.
Reabrí las cinco fichas de Mercado Público: el mismo RUT aparece en cuatro órdenes de SERVIU Arica y una de JUNJI, todas de licitación pública entre 2017 y 2020; cada estado y monto consignado coincide con las fichas.
La suma deduplicada de las cinco órdenes es $1.604.850.377; tres constan «Enviada a proveedor», por lo que no se afirma pago ni ejecución completa.
No hay evidencia revisada de intervención personal, beneficio individual ni competencia judicial sobre los compradores. El patrón y monto son materiales; el texto acota la pregunta y la explicación legítima. Publicar en negocios_estado.

PR: https://github.com/rodrigooig/estadoclaro-casos/pull/444
