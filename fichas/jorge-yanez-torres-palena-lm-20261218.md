# Jorge Yañez Torres: actividad en Palena y sociedad proveedora

**Estado:** borrador listo. **Pregunta decisiva:** ¿el vínculo profesional declarado por el concejal con Palena se solapó con decisiones o ejecución de compras municipales a la sociedad que declaró controlar?

## Hechos y fuentes

- [InfoProbidad 1474337, 03-04-2025](https://www.infoprobidad.cl/Declaracion/Declaracion?ID=1474337): identifica al concejal de Hualaihué, sociedad Servicios Asesorías L&M Limitada RUT 77.560.166-3, calidad controlador, campo cantidad/porcentaje 90 sin unidad; actividad remunerada con RUT 69.231.300-3 desde 2019.
- [InfoProbidad 1586264, 09-12-2025](https://www.infoprobidad.cl/Declaracion/Declaracion?ID=1586264): rectificación registra actividad profesional remunerada para Municipalidad Palena, RUT 69.231.300-3, inicio 01-01-2025 y la misma sociedad. Es declaración fechada; no acredita contrato específico ni continuidad.
- [OC 2930-40-AG25](https://www.mercadopublico.cl/PurchaseOrder/Modules/PO/DetailsPurchaseOrder.aspx?codigoOC=2930-40-AG25): Palena, DAEM, 21-04-2025, aceptada, capacitación finanzas, $2.020.000 (51,77 UF), adquisición hasta 30 UTM y solicitud de tres cotizaciones.
- [OC 2930-218-AG25](https://www.mercadopublico.cl/PurchaseOrder/Modules/PO/DetailsPurchaseOrder.aspx?codigoOC=2930-218-AG25): Palena, DAEM, 10-12-2025, aceptada, capacitación SMC, $2.000.000 (50,44 UF), invitación compra ágil. Total nominal $4.020.000 (102,21 UF, suma de UF de fecha); no demuestra pago.
- [SINIM Palena](https://datos.sinim.gov.cl/impresion_ficha_comunal.php?municipio=10404) confirma RUT comprador. Las fuentes no aclaran competencias o modalidad del vínculo personal; rectificación no acredita continuidad personal ni societaria en los días siguientes.

## Consultas y cobertura

Oro corte 2026-12-16T04:17:27+00:00. `consultas/jorge-yanez-torres-palena-lm-20261218-1.sql` enumera siete códigos de Palena desde 2022, dos en 2025 citados y cotejados; `-2.sql` presenta las tres fotos societarias. `declared_supply_order` rotula la OC de diciembre `after_1y` por ventana de rectificación: no se convierte en prueba de cese ni de vigencia; se reporta por fuente primaria y fotografía del día previo. No extrapolar participación anterior a 2025. `same_institution` mide Hualaihué, no la actividad declarada en Palena.

## Explicación legítima, límites y decisión

Firma de asesorías ofrece capacitación ordinaria a través de compra ágil, posiblemente con tarea personal separada. No se documentan empleo de planta, competencias, selección, pago, prestación ni ilegalidad. La afirmación más débil es vigencia de actividad y tenencia exactamente el 10-12: la fotografía es del día anterior, no prueba continuidad. Sin presuponerla queda historia de una declaración y dos órdenes identificadas; el nexo es pregunta verificable, no atribución de actuación. Interés por una actividad remunerada declarada con el mismo comprador, no solo proximidad de cargo y venta; pasa a editor. Para resolver: contrato personal, ofertas, evaluación, adjudicación, ejecución, recepciones y abstenciones.

Sin coincidencias de Yañez ni del RUT en INDICE.md y búsqueda en casos de `origin/main`; triage local. No se verificaron otros vínculos Servel. No hubo contacto externo.

## Decisión editorial (2026-12-18): descartada

Decisión: descartar por falta de nexo funcional documentado y de un patrón de contratación material para la vara aplicable a este cargo.
InfoProbidad identifica a Jorge Martin Alejandro Yañez Torres como concejal de Hualaihué y registra control declarado de la sociedad 77.560.166-3 y actividad profesional remunerada en Palena, sin detallar sus funciones: https://www.infoprobidad.cl/Declaracion/Declaracion?ID=1474337 y https://www.infoprobidad.cl/Declaracion/Declaracion?ID=1586264.
Mercado Público confirma dos órdenes aceptadas del DAEM de Palena a esa sociedad: $2.020.000 el 21-04-2025 y $2.000.000 el 10-12-2025, sin acreditar pagos ni intervención personal: https://www.mercadopublico.cl/PurchaseOrder/Modules/PO/DetailsPurchaseOrder.aspx?codigoOC=2930-40-AG25 y https://www.mercadopublico.cl/PurchaseOrder/Modules/PO/DetailsPurchaseOrder.aspx?codigoOC=2930-218-AG25.
Las declaraciones no acreditan que la actividad en Palena comprendiera funciones en compras o en los servicios contratados; el cargo electivo corresponde a otra comuna. La coincidencia de comprador, por sí sola y por este monto, no supera la pregunta de interés público.
Se reabriría con documentos que acrediten funciones relacionadas con estas compras, intervención en ellas o un patrón adicional material; no se afirma irregularidad.

PR: https://github.com/rodrigooig/estadoclaro-casos/pull/602
