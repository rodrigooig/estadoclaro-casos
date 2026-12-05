# Arístides Osvaldo Cárdenas García — residencia sanitaria de Santa Fe

**Estado:** descartada  
**Cierre:** 2026-12-05  
**Oro:** 2026-12-04T19:31:03+00:00.

## Pregunta decisiva
¿Las órdenes sanitarias a la empresa declarada por el concejal de Quinchao demuestran intervención individual o un nexo funcional con su cargo municipal que justifique un caso?

## Hechos y contrastes
- En [InfoProbidad 727266](https://www.infoprobidad.cl/Declaracion/Declaracion?ID=727266), presentada el 16-07-2021, Cárdenas declara ser concejal de Quinchao desde el 28-06-2021 y derechos de Sociedad Santa Fe SpA, RUT 76.192.014-6; el campo «Cantidad / Porcentaje» indica 100, sin precisar unidad, y marca no controlador. También declara actividad remunerada de arriendo de hostal con el mismo RUT. La declaración es una fotografía, no prueba de continuidad.
- [OC 162-461-SE21](https://www.mercadopublico.cl/PurchaseOrder/Modules/PO/DetailsPurchaseOrder.aspx?codigoOC=162-461-SE21), recepción conforme, enviada el 08-09-2021, registra $27.435.450 (914,62 UF al envío) por alojamiento como residencia sanitaria del 08-05 al 30-06-2021. Fue creada el 18-05-2021 según el oro: el período empezó antes de la asunción. Su ficha primaria identifica como compradora la Subsecretaría de Salud Pública, no la Subsecretaría de Redes Asistenciales que indica el campo buyer_name del oro.
- [OC 162-632-SE21](https://www.mercadopublico.cl/PurchaseOrder/Modules/PO/DetailsPurchaseOrder.aspx?codigoOC=162-632-SE21), recepción conforme, enviada el 15-10-2021, registra $47.106.150 (1.560,11 UF al envío) por alojamiento para residencia sanitaria en Castro del 01-07 al 30-09-2021. Ambas fichas consignan emergencia, urgencia o imprevisto y el RUT societario; suman $74.541.600 (2.474,73 UF, suma por fecha). Las órdenes no prueban pagos ni ingresos personales. Los fundamentos de la emergencia en actos anexos no fueron verificados.
- Una tercera [OC 514848-415-AG22](https://www.mercadopublico.cl/PurchaseOrder/Modules/PO/DetailsPurchaseOrder.aspx?codigoOC=514848-415-AG22), de Lautaro, aceptada el 18-05-2022, es por $892.500 (27,47 UF): estadía para alumnos, compra ágil. El oro vincula tres órdenes únicas por $75.434.100 (2.502,20 UF) dentro de las ventanas declarativas, sin compra de Quinchao; esa ventana no acredita permanencia societaria entre declaraciones ni participación en la compra.
- En [DIP 64122](https://www.infoprobidad.cl/Declaracion/Declaracion?ID=64122), en 2017, ya declaraba el mismo RUT y cargo de directivo en Bienes Nacionales; esa fotografía anterior no prueba cargo vigente en 2021. La búsqueda de su nombre completo junto a residencia sanitaria y del RUT no produjo expediente que acredite intervención. En `campaign_self_supply`, el oro no devuelve filas para su `person_id`; no equivale a auditoría Servel completa.

## Explicación legítima más fuerte y límites
Los servicios de hospedaje corresponden al giro declarado; la necesidad sanitaria y la emergencia son la descripción de las órdenes, no una validación independiente de la causal. La primera prestación comenzó antes del cargo municipal y hubo otras cuatro órdenes sanitarias previas a la asunción según `purchase_order`; su contratación puede responder a una relación comercial anterior. Los compradores identificados son otros organismos. No se encontró acto que conecte las compras con atribuciones municipales o decisiones de Cárdenas; no se revisaron todos los anexos ni auditoría de campaña. La coincidencia temporal no prueba irregularidad.

## Decisión
**Descartada:** existe prestación material primaria, pero no vínculo funcional o intervención concretos en los procedimientos de otros organismos. Reabrir si un expediente primario acredita intervención, competencia municipal pertinente, compra por Quinchao o anomalía específica documentada. El dato del comprador divergente se resuelve citando la ficha primaria.

## Reproducibilidad
`ec-gold-sql consultas/aristides-cardenas-santa-fe-residencias-2021-1.sql`. Fuentes consultadas: dos declaraciones de InfoProbidad, tres órdenes de Mercado Público, oro por RUT y fechas, y búsquedas web de nombre y residencia sanitaria y RUT. Cifras de las órdenes son nominales de sus fechas; la UF suma conversiones diarias, no un pago.
