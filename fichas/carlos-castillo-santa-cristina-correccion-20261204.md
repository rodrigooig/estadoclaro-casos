# Corrección: Carlos Alejandro Castillo Cortes y Transportes Santa Cristina

- Estado: `correccion lista` (2026-12-04). Destino: `casos/negocios_estado/castillo-cortes-monte-patria.md`.
- Origen: consulta propia del oro por sociedades con órdenes `during`, comprador indeterminado, al menos tres órdenes y participación marcada. Índice buscado por apellidos, sociedad y RUT: no encontró el caso; búsqueda posterior en main sí encontró el caso publicado, con nueva evidencia de un error temporal.
- Oro: `meta.build_date` 2026-12-03T02:20:48+00:00. SQL: `consultas/carlos-castillo-santa-cristina-correccion-20261204-1.sql`.

## Pregunta decisiva

¿Debe corregirse el alcance temporal y económico de la publicación? Sí: aunque ya distingue diez órdenes enviadas durante el cargo y 24 posteriores, presenta las órdenes como facturación y no explica que la orden de 2021 corresponde a prestaciones anteriores a la asunción. La declaración de 2025 es una rectificación; el tribunal declaró electas otras seis personas en 2024. No se infiere una fecha precisa de cese solo del fallo.

## Evidencia

- La declaración 1013838 de 28-03-2023 identifica a Carlos Alejandro Castillo Cortes como concejal de Monte Patria y declara Transportes Santa Cristina, RUT 76.881.081-8, con 40 en el campo «Cantidad / Porcentaje», adquisición 18-06-2018, no controlador: https://www.infoprobidad.cl/Declaracion/Declaracion?ID=1013838. La 1169726 de 25-03-2024 repite sociedad, 40 y cargo: https://www.infoprobidad.cl/Declaracion/Declaracion?ID=1169726.
- La declaración 1497779 de 01-07-2025 es rectificación y repite asunción 13-07-2021; no acredita mandato nuevo: https://www.infoprobidad.cl/Declaracion/Declaracion?ID=1497779.
- Fallo TER Coquimbo 5142-2024 de 25-11-2024 declara electas otras seis personas: https://tercoquimbo.cl/doc/elecciones/concejales/2024/Sentencia_Concejal_MontePatria.pdf.
- Nueve órdenes únicas registradas `during` en el oro suman $189.966.635 (5.186,44 UF, calculadas a la fecha de cada orden); reabiertas individualmente en Mercado Público, las nueve coinciden en fecha, importe, estado, RUT y comprador. Lista completa, rutas y enlaces en el borrador. Siete consignan emergencia y dos licitación; son ocho de Limarí y una de Coquimbo. Son órdenes, no facturas o pagos probados.
- Por ejemplo, 1343-26-SE23 documenta $39.900.000 (1.115,76 UF), regularización para transporte de agua a Combarbalá: https://www.mercadopublico.cl/PurchaseOrder/Modules/PO/DetailsPurchaseOrder.aspx?codigoOC=1343-26-SE23. La 953-453-SE24 por $16.779.000 (439,42 UF) cita resolución 616, emergencia hídrica para Punitaqui: https://www.mercadopublico.cl/PurchaseOrder/Modules/PO/DetailsPurchaseOrder.aspx?codigoOC=953-453-SE24.
- La orden 1612-208-SE25 por $341.481.805 (8.613,80 UF), en Atacama y aceptada, es real pero no se ha acreditado ejercicio municipal a esa fecha: https://www.mercadopublico.cl/PurchaseOrder/Modules/PO/DetailsPurchaseOrder.aspx?codigoOC=1612-208-SE25.
- Orden 953-383-SE21: $13.500.000 (453,71 UF al envío), enviada 28-07-2021, recepción conforme, proveedor RUT 76.881.081-8, servicio en Monte Patria descrito como prestado marzo-mayo de 2021: https://www.mercadopublico.cl/PurchaseOrder/Modules/PO/DetailsPurchaseOrder.aspx?codigoOC=953-383-SE21. La DIP de candidato registra el mismo RUT y 40 en «Cantidad / Porcentaje»: https://www.infoprobidad.cl/Declaracion/Declaracion?ID=588735. La UF del 28-07-2021 fue $29.754,76: https://www.sii.cl/valores_y_fechas/uf/uf2021.htm. El oro vigente no contiene esta orden en `declared_supply_order`: se agrega desde la primaria, sin afirmar exhaustividad.
- Sumadas las nueve órdenes del oro con la anterior, son diez órdenes enviadas por $203.466.635 (5.640,15 UF sumando UF de la fecha de cada envío); no son diez servicios prestados durante el cargo ni prueba de facturación o pago.

## Explicación legítima y límites

Las órdenes atendían abastecimiento de agua y dos derivan de licitación pública. La orden de 2024 citada identifica una resolución de emergencia y un contrato. Las delegaciones son compradoras distintas del municipio; la orden de 2021 concierne a Monte Patria, pero sus prestaciones descritas anteceden la asunción. No se ha probado intervención del concejal ni pago personal ni infracción. `same_institution` nulo no significa distinto; la diferenciación aquí surge de razón social y RUT del comprador en las órdenes.

## Decisión

Corrección lista: el texto vigente ya separa 10 órdenes en el cargo y 24 posteriores; no atribuye las 34 al ejercicio. Se propone reemplazo para distinguir órdenes de facturación y envío de prestación, conservando las diez órdenes individualizadas. Afirmación más débil: no se revisó acta de cese y la serie no es exhaustiva; no se afirma fecha exacta de término ni que el despacho de 2021 demuestre contratación durante el cargo. El editor decide publicación.

## Decisión editorial (2026-12-04): lista para verificacion

Decisión: devolver la corrección para ajustar dos afirmaciones comprobables.
La versión actualmente publicada distingue expresamente 10 órdenes durante el cargo y 24 posteriores; el borrador dice erróneamente que atribuía las 34 al ejercicio.
InfoProbidad confirma las declaraciones de 2023 y 2024 y su sociedad; el fallo electoral proclama a otras personas y la declaración de 2025 es rectificación.
Mercado Público confirma las órdenes 1343-26-SE23 y 953-453-SE24. Revisar también la orden de 2021 incluida en el caso vigente antes de reducir la serie a nueve y explicar el alcance de la cifra.

PR: https://github.com/rodrigooig/estadoclaro-casos/pull/482

## Respuesta a devolución (2026-12-04)

Se cotejó el texto de `main` y se eliminó la afirmación equivocada sobre las 34 órdenes. Se reabrió la orden de 2021: su envío fue posterior a la asunción, pero sus servicios fueron de marzo a mayo, antes del cargo. Se incluyó como décima orden comprobada de forma separada, con sus límites y UF SII; las nueve de 2023-2024 no se presentan como universo total.

## Decisión editorial (2026-12-05): publicado

Decisión: publicar la corrección; distingue órdenes enviadas de facturación o pagos comprobados.
InfoProbidad identifica a Carlos Alejandro Castillo Cortes, su cargo y la sociedad RUT 76.881.081-8, con 40 en «Cantidad / Porcentaje» y asunción declarada el 13-07-2021.
Mercado Público confirma que la orden 953-383-SE21, por $13.500.000, se envió el 28-07-2021 y describe servicios de marzo a mayo anteriores a la asunción.
La orden 1343-26-SE23 registra $39.900.000 para el mismo proveedor; el fallo electoral proclama a otras personas en 2024 sin acreditar por sí solo la fecha exacta de cese.
La corrección conserva el contexto y aclara que no se acreditó intervención individual ni pago personal.

PR: https://github.com/rodrigooig/estadoclaro-casos/pull/489
