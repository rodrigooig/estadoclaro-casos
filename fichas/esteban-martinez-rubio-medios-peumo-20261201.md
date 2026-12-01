# Pista: Esteban Gregorio Martínez Rubio y compras a su EIRL en Peumo

## Pregunta decisiva
¿Existe evidencia primaria de que el concejal Esteban Gregorio Martínez Rubio tuviera una relación declarada con el proveedor ESTEBAN GREGORIO MARTINEZ RUBIO MEDIOS EIRL y de que la Municipalidad de Peumo emitiera compras a esa sociedad durante su período?

## Hechos comprobados
- InfoProbidad, declaración 1264172, presentada el 06-01-2025, identifica a Martínez Rubio como concejal de la Municipalidad de Peumo y señala que asumió el 11-01-2021. La declaración consigna la sociedad ESTEBAN GREGORIO MARTINEZ RUBIO MEDIOS EIRL, RUT 76.176.473-K, título ACCION, cantidad 5.000.000 y valor corriente de $5.000.000; el campo de control dice `false`. No reinterpretar cantidad como porcentaje.
- Mercado Público: OC 554734-46-AG21, enviada 10-02-2021, aceptada; a la EIRL por difusión radial de actividades y trabajo municipal en febrero; total CLP $595.000. La orden especifica adquisición igual o inferior a 30 UTM y que debe presentar tres cotizaciones.
- Mercado Público: OC 554734-79-AG21, enviada 02-03-2021, aceptada; misma razón social y servicio de difusión radial para marzo; total CLP $595.000. También especifica adquisición igual o inferior a 30 UTM y tres cotizaciones.
- Consulta reproducible al oro, corte `2026-11-27T21:06:24+00:00`: dos OCs al mismo municipio durante la ventana, CLP $1.190.000 (40,71 UF a la fecha de cada orden). Hay otras tres órdenes después del intervalo atribuido; no se suman a la cifra «durante».

## Fuente primaria
- InfoProbidad: https://www.infoprobidad.cl/Declaracion/Declaracion?ID=1264172
- OC 554734-46-AG21: http://www.mercadopublico.cl/PurchaseOrder/Modules/PO/DetailsPurchaseOrder.aspx?codigoOC=554734-46-AG21
- OC 554734-79-AG21: http://www.mercadopublico.cl/PurchaseOrder/Modules/PO/DetailsPurchaseOrder.aspx?codigoOC=554734-79-AG21

## Explicación legítima buscada y límites
Las dos órdenes describen difusión radial municipal, están bajo 30 UTM y declaran requerir tres cotizaciones; son aceptadas y de monto bajo. La declaración acredita un interés societario del concejal, pero no demuestra participación suya en la contratación, selección de cotizaciones, autorización o recepción. No se encontró en las fuentes consultadas acta, expediente o resolución que le atribuya intervención.

## Decisión: descartada
El cruce nominativo es real y las primarias verifican tanto la sociedad declarada como las compras al municipio mientras ejercía. Aun así, dos compras pequeñas por $1,19 millones en total, bajo un procedimiento de compra ágil con tres cotizaciones indicadas, no bastan por sí solas para un caso de interés público con afirmación individual. No hay expediente que transforme la coincidencia en una pregunta concreta sobre intervención, decisión o beneficio más allá del dato estructural.

Reabrir solo ante expediente/acta/cotizaciones que acrediten intervención de Martínez Rubio, un procedimiento irregular, o compras materiales adicionales durante el cargo.

## SQL
La consulta de agregación al oro ejecutada para esta pista fue:
```sql
SELECT order_code, url, sent_date, status, route, is_direct_award, is_agile,
       tender_code, buyer_name, amount_clp, main_rubro, timing, same_institution
FROM declared_supply_order
WHERE person_id=(SELECT person_id FROM person
                 WHERE full_name='ESTEBAN GREGORIO MARTÍNEZ RUBIO')
  AND same_institution=true
ORDER BY sent_date;
```
