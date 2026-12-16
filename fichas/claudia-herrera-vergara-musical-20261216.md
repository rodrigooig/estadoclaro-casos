# Claudia Andrea Herrera Vergara — comercializadora de instrumentos y compras municipales

**Estado:** descartada · 16-12-2026. Oro `meta.build_date = 2026-12-16T04:17:27+00:00`.

## Pregunta decisiva
¿Compraron organismos vinculados funcionalmente a la fiscal o intervino ella en las compras hechas a la sociedad que declaró? ¿O son ventas ordinarias de instrumentos a organismos ajenos?

## Hechos y fuentes primarias
- [InfoProbidad, DIP 1169671 de 28-03-2024](https://www.infoprobidad.cl/Declaracion/Declaracion?ID=1169671): Claudia Andrea Herrera Vergara declaró ser fiscal adjunto del Ministerio Público en Santiago, asunción 13-08-2019, y derecho en HERRERA&HERRERA, RUT 76.365.479-6, giro compraventa de instrumentos musicales, campo cantidad/porcentaje 33 y no controladora. La etiqueta no permite afirmar que 33 sea porcentaje. Es una foto a esa fecha.
- [OC 545598-272-SE24](https://www.mercadopublico.cl/PurchaseOrder/Modules/PO/DetailsPurchaseOrder.aspx?codigoOC=545598-272-SE24): la corporación municipal de Castro la envió el 17-06-2024 a Comercial Herrera & Herrera Ltda., mismo RUT, por insumos musicales; aceptada, $2.561.600 (68,27 UF según oro). La ficha indica causal confianza y seguridad por experiencia.
- [OC 1306450-46-SE24](https://www.mercadopublico.cl/PurchaseOrder/Modules/PO/DetailsPurchaseOrder.aspx?codigoOC=1306450-46-SE24): la corporación municipal de cultura de San Antonio la envió el 10-10-2024 al mismo RUT; aceptada, $480.000 (12,65 UF según oro), trompeta y flete; la ficha indica causal titulares de propiedad intelectual o industrial. No se obtuvo la resolución que fundamente la causal, por lo que no se valida ni contradice.
- Las dos órdenes suman $3.041.600 nominales (80,92 UF sumadas a fechas de envío), no pagos ni utilidad de la declarante. [Consulta reproducible](../consultas/claudia-herrera-vergara-musical-20261216-1.sql). El oro además enlaza tres órdenes de 2017–2018; no se incluyeron en este total.
- Búsqueda de `FISCAL` y `MINISTERIO PUBLICO` en nombres de comprador de `purchase_order` para el RUT, excluyendo registros con `exclusion_reason` no nulo: cero filas con esos nombres. Esto no demuestra ausencia de otras denominaciones ni que `same_institution` NULL sea falso.

## Contraste y decisión
La venta de artículos musicales a entidades municipales para actividades musicales es una explicación comercial legítima y compatible con el giro declarado. Las fichas no identifican intervención de la fiscal en estas decisiones; tampoco se encontró expediente que conecte las compras con sus competencias o una investigación a su cargo. La coincidencia de RUT y fecha no acredita continuidad de propiedad ni intervención individual. No se atribuye infracción ni beneficio personal efectivo. Los estados son de órdenes, no de pagos.

**Descartada:** dos compradores distintos del Ministerio Público, monto acotado y falta de nexo funcional o intervención concreta; las causales consignadas no bastan para concluir irregularidad. Se reabriría con expediente primario que documente intervención, causa fiscal o competencia vinculada, o compra material del Ministerio Público con participación contemporánea. Se cotejó índice por apellido y casos en main por nombre completo y RUT, sin coincidencia.
