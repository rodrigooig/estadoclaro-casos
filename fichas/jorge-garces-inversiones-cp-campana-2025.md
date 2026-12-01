# Jorge Garcés — gastos electorales a INVERSIONES CP & J-A SPA

## Pregunta decisiva
¿Una candidatura informó gastos a una sociedad cuyo RUT coincide con una sociedad que el candidato había declarado controlar, y qué resolvió Servel sobre esos gastos?

## Identidad y fuentes primarias
- InfoProbidad, declaración ID 1505491, 20-08-2025: nombre completo JORGE LUIS OMAR GARCES ROJAS; cargo consignado “Candidato A Diputado 2025”; sociedad INVERSIONES CP & J-A SPA, RUT 76.214.007-1; campo “Cantidad / Porcentaje” = 90, sin reinterpretarlo como porcentaje; “Tiene Calidad de Controlador” = true; valor corriente/libro declarado CLP $293.019.472. Fuente: https://www.infoprobidad.cl/Declaracion/Declaracion?ID=1505491
- Servel, Reporte definitivo de ingresos y gastos electorales 2025 (publicado en septiembre de 2026), hojas “FORMULARIO 87 Y 88”, “FORMULARIO AUXILIAR 107” y “Resultado Auditoria Cuentas”: seis líneas positivas identifican el RUT 76.214.007-1 y razón social INVERSIONES CP & J-A SPA, con glosas de arriendo de camionetas, y clasificación “Gasto rechazado”; montos CLP $721.934, $721.934, $833.000, $833.000, $1.666.000 y $1.666.000. Suman CLP $6.441.868 (162,48 UF según el oro). Una línea separada por $0 indica “REGISTRO DUPLICADO DE VEHICULOS”; excluida de la suma. La hoja de auditoría marca la cuenta como “Rechaza”. El archivo no aporta causal individual del rechazo ni evidencia de pago efectivo. Fuente: https://www-doc.servel.cl/2026/09/Reporte%20Ingresos%20y%20Gastos%20Electorales%202025%20-%20Definitivas%20Presidenciales%20y%20Parlamentarias.xlsx

## Consultas reproducibles
`consultas/jorge-garces-inversiones-cp-campana-2025-1.sql` une la declaración y la candidatura por `person_id`; el corte declarado del oro es `2026-11-27T21:06:24+00:00`. Resultado comprobado: 6 líneas positivas, CLP $6.441.868 / 162,48 UF, las seis marcadas rechazadas; la cuenta totaliza CLP $36.122.540 de gasto informado y CLP $25.516.041 rechazados.

## Explicación legítima más fuerte
El arriendo de vehículos puede ser un servicio real y ordinario prestado a la campaña. El rechazo puede obedecer a falta de respaldo u otra causa administrativa. El reporte público no especifica la causal de estas facturas. No se acredita pago, restitución, ventaja personal indebida ni continuidad de la participación societaria al momento de cada factura. No se presenta al declarante como autoridad en ejercicio: la fuente lo identifica como candidato.

## Evaluación editorial
Caso nuevo para auditoría de rendición electoral: documento primario de declaración y reporte Servel, coincidencia exacta del RUT, seis líneas y suma verificable, marca de rechazo individual y cuenta rechazada. Interés público: gasto de campaña documentado con sociedad declarada como controlada y fiscalización de una suma de CLP $6.441.868. No se formula conclusión de infracción ni de pago. Las primarias no resuelven el motivo del rechazo; esa incertidumbre queda formulada como pregunta acotada, no como conclusión. No encontré caso publicado duplicado por nombre ni por razón social en `estadoclaro-casos/main`.

## Decisión
`borrador listo`: pasar al editor para decidir si la revisión de gasto de campaña y la auditoría adversa hacen material la pregunta para el público. Reabrir la ficha si una primaria posterior explica la causal, el pago/restitución o cambia la identificación societaria.

## Decisión editorial (2026-12-01): descartada

Descartar por duplicado. En `origin/main` ya está publicado «Jorge Garcés Rojas: Servel registra pagos y gastos rechazados a una sociedad que declaró controlar», con la misma declaración InfoProbidad ID 1505491, el mismo RUT societario 76.214.007-1 y los mismos seis documentos 267–272 por $6.441.868.
Reabrí InfoProbidad y el reporte definitivo de Servel: confirman el control declarado y los seis gastos rechazados; la cifra de 90 corresponde al campo «Cantidad / Porcentaje», no la presento como participación porcentual.
El caso existente añade el pago registrado de $5.413.334 y las órdenes previas de Mercado Público, y explicita que pago y gastos rechazados son registros distintos cuyo posible solapamiento no está establecido.
El PR no aporta un hecho central distinto; publicarlo duplicaría el caso ya disponible. La URL del caso en main es https://github.com/rodrigooig/estadoclaro-casos/blob/main/casos/autocontratacion/jorge-garces-rojas-campana-autoproveedor-2025.md.

PR: https://github.com/rodrigooig/estadoclaro-casos/pull/446
