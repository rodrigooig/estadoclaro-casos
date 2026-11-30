# Juan Andrés Muñoz Saavedra — autoproveedor en campaña 2024

## Pregunta decisiva

¿El reporte electoral definitivo vincula gastos de campaña de Muñoz por una cuantía material con una sociedad para la que había declarado «80» en el campo «Cantidad / Porcentaje» bajo «ACCION» (sin asumir su unidad ni fracción del capital), e identifica solicitudes de reembolso público, de modo que haya una pregunta concreta de auditoría más allá de una coincidencia nominal?

## Identidad y fuentes primarias

- **Identidad:** Juan Andrés Muñoz Saavedra, identificado por nombre completo en InfoProbidad y en el reporte de Servel; el RUT de la sociedad coincide exactamente en ambas fuentes (76.028.531-5 en InfoProbidad; 76028531 y DV 5 en Servel). No es una atribución por homónimo.
- **InfoProbidad, declaración 1253060, presentada 23-07-2024:** registra como candidato a consejero regional 2024 una participación indicada como «80» en la categoría «ACCION» (la fuente denomina el campo «Cantidad / Porcentaje») en INVERSIONES MUNOZ Y SAAVEDRA LTDA, RUT 76.028.531-5. No se interpreta ese número como 80% del capital. La misma DIP registra el giro SII «SERVICIOS DE OTROS ESTABLECIMIENTOS QUE EXPENDEN COMIDAS Y BEBIDAS». Es lo declarado en esa fecha, no una verificación registral independiente de la propiedad.
- **Servel, reporte definitivo 2024:** hoja `INGRESOS Y GASTOS`, tres facturas de la candidatura Juan Andrés Muñoz Saavedra al proveedor con RUT 76028531-5, todas del 24-10-2024: factura 83 por CLP $416.500 (10,97 UF), «IMPRESION ADHESIVOS»; factura 80 por CLP $5.525.170 (145,53 UF), «PUBLICIDAD Y MERCHANDISING»; factura 77 por CLP $952.000 (25,07 UF), «Registro de Vehículos»/arriendo de vehículos. Total: CLP $6.893.670 (181,57 UF).
- Las facturas 80 y 77, CLP $6.477.170 (170,60 UF) combinadas, llevan la etiqueta «Reembolso directo al candidato»; el Auxiliar 107 las consigna como solicitudes. La línea 83 no tiene esa etiqueta. Una solicitud no es prueba de pago efectivo.
- `Resultado Auditoria Cuentas` informa para la cuenta global de la candidatura «Aprueba». Las tres líneas aparecen sin rechazo individual en `INGRESOS Y GASTOS`; la fuente consultada no atribuye una observación individual a estas facturas.
- **Tribunal Electoral Regional del Maule**, proclamación de 11-12-2024: proclama a Muñoz consejero regional de Cauquenes, con mandato desde 06-01-2025. No se presenta la candidatura como autoridad en ejercicio en octubre de 2024 basándose solo en esa proclamación.
- **Mercado Público / oro:** la consulta de `declared_supply_order` por el cuerpo de RUT `76028531` devuelve cero órdenes en este corte. Por tanto no hay en el oro evidencia de ventas estatales de esta sociedad que añada un nexo de compras públicas.

## Consultas reproducibles

- `consultas/juan-andres-munoz-saavedra-autoproveedor-2024-1.sql`: búsqueda propia de semillas entre campañas 2024 cruzadas con sociedades declaradas.
- `consultas/juan-andres-munoz-saavedra-autoproveedor-2024-2.sql`: detalle por línea y coincidencia de RUT.
- Corte obligatorio del oro: `meta.build_date = 2026-11-27T21:06:24+00:00`.

## Explicación legítima más fuerte y límites

La explicación ordinaria más fuerte es que la candidatura contrató materiales de propaganda y arriendo de vehículo, los registró en una cuenta de campaña que Servel aprobó y solicitó reembolsar dos gastos conforme al mecanismo electoral. El reporte no prueba que se haya desembolsado el reembolso, que la sociedad haya cobrado o retenido esos importes, que los servicios no se prestaran ni que exista sobreprecio. El giro de comida/bebida declarado y los conceptos de propaganda y arriendo son distintos; esa diferencia justifica una pregunta documental, no una conclusión sobre la actividad real de la empresa o la elegibilidad del gasto. No se encontró en las primarias revisadas un rechazo u observación específica a estas tres facturas.

## Decisión

**borrador listo; PR al editor, categoría `autocontratacion`.** El hecho es verificable con las primarias y se apoya en la coincidencia exacta por RUT; dos solicitudes de reembolso identificables suman 170,60 UF, una pregunta de interés público en financiamiento electoral. El borrador es neutral, presenta la aprobación global como explicación legítima, no afirma pago ni irregularidad, y propone preguntas acotadas de seguimiento. La evidencia más débil es la falta de comprobación del desembolso efectivo: aun sin ese dato permanece el hecho de las facturas y solicitudes registradas en el reporte definitivo. No se halló un caso publicado duplicado por nombre o sociedad en `estadoclaro-casos/main`.

## Qué cambiaría la evaluación

- Documento primario de Servel que pruebe el importe efectivamente autorizado y pagado por esas facturas.
- Respaldo de factura/contrato o antecedente de auditoría que identifique una prestación no realizada, sobreprecio o una razón concreta de objeción.
- Actualización que rectifique la participación declarada o los datos del proveedor.

## Fuentes

1. InfoProbidad, declaración 1253060 (23-07-2024): https://www.infoprobidad.cl/Declaracion/Declaracion?ID=1253060
2. Servel, reporte definitivo 2024: https://www-doc.servel.cl/2025/08/Reporte_Ingresos_Gastos_Definitivas2024.xlsx
3. Tribunal Electoral Regional del Maule, proclamación 11-12-2024: https://www.tribunalelectoraldelmaule.cl/wp-content/uploads/2025/07/Cauquenes-174-2024-PROCLAMACION-CORES.pdf

## Decisión editorial (2026-11-30): publicado

InfoProbidad 1253060 identifica a Juan Andrés Muñoz Saavedra y la sociedad INVERSIONES MUNOZ Y SAAVEDRA LTDA por RUT 76.028.531-5; el dato «80» está en «Cantidad / Porcentaje» y no se presenta como porcentaje.
El reporte definitivo de Servel registra tres facturas a la candidatura el 24-10-2024 por $416.500, $5.525.170 y $952.000; el total es $6.893.670.
El auxiliar 107 y el reporte principal confirman solicitudes de reembolso directo para las dos últimas facturas ($6.477.170 en total); no prueban desembolso. La auditoría global figura «Aprueba» y no se atribuye observación individual.
El caso separa esos hechos, la aprobación global y los límites; la pregunta de auditoría sobre gastos de campaña a una sociedad declarada es concreta. Publicar en autocontratación con titular neutral.

PR: https://github.com/rodrigooig/estadoclaro-casos/pull/437
