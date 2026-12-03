# Juan Andrés Muñoz Saavedra — campaña CORE 2024 y gastos a sociedad declarada

**Pregunta decisiva:** ¿El reporte definitivo de Servel registra gastos de campaña por un monto material a una sociedad cuyo RUT y participación Juan Andrés Muñoz Saavedra había declarado, qué dice la auditoría sobre esas líneas y qué límites hay para interpretar el cruce?

## Hechos comprobados

- La declaración InfoProbidad 1253060 identifica a JUAN ANDRES MUÑOZ SAAVEDRA como candidato a consejero regional 2024. Presentada el 23-07-2024, registra participación de tipo «ACCION» en INVERSIONES MUNOZ Y SAAVEDRA LTDA, RUT 76.028.531-5, y el campo literal «Cantidad / Porcentaje» = 80; «Tiene Calidad de Controlador» = false. Se describe como declaró el formulario, sin interpretar 80 como porcentaje ni participación controladora. Fuente primaria: https://www.infoprobidad.cl/Declaracion/Declaracion?ID=1253060.
- El reporte definitivo Servel 2024 (hoja «INGRESOS Y GASTOS») contiene tres líneas de gasto de esa candidatura al RUT 76.028.531-5 el 24-10-2024, por CLP $5.525.170 (publicidad y merchandising), $952.000 (registro de vehículos) y $416.500 (impresión de adhesivos). Total calculado en el oro: CLP $6.893.670, equivalentes a 181,57 UF según la conversión guardada por el oro a la fecha de cada línea. Las dos primeras líneas llevan «Reembolso directo al candidato»; la de $416.500 no trae esa marca. El Formulario Auxiliar 103 incluye la línea de $952.000 como «pagado».
- La cuenta de la candidatura figura «Aprueba» en «Resultado Auditoria Cuentas»; el oro registra CLP $0 de gastos rechazados para la cuenta. El total de reembolso fiscal de la cuenta es CLP $19.490.741. Esas cifras globales no prueban que Servel haya reembolsado las facturas concretas de la sociedad.
- Una declaración InfoProbidad posterior, presentada el 05-03-2025, registra a Muñoz Saavedra como Consejero Regional del Gobierno Regional del Maule y fecha de asunción 06-01-2025; en actividades profesionales vuelve a consignar la sociedad y el mismo RUT. Las tres facturas de campaña son anteriores a esa asunción.
- Consulta de oro reproducible en `consultas/juan-andres-munoz-saavedra-inversiones-campana-2024-1.sql`; `meta.build_date` = `2026-11-27T21:06:24+00:00`. Cruce por RUT de sociedad, no por semejanza de nombres.

## Primarias y límites

- InfoProbidad: declaración de campaña 1253060 (RUT, cantidad y condición de controlador); declaración 1340310 (cargo posterior y fecha de asunción).
- Servel: reporte definitivo de ingresos y gastos electorales 2024, enlace oficial `https://www-doc.servel.cl/2025/08/Reporte_Ingresos_Gastos_Definitivas2024.xlsx`; descargado y consultado con `xlsx2csv -a` en `tmp/servel-2024-munoz/`.
- La auditoría global aprobó la cuenta; no se halló rechazo de estas líneas. Los gastos describen merchandising/impresión y arriendo/registro de vehículo, compatibles con servicios ordinarios de campaña. El formulario no acredita irregularidad, servicio no prestado, sobreprecio ni intervención indebida. La declaración acredita lo que el candidato informó, no un certificado societario ni el pago final de cada reembolso.

## Explicación legítima más fuerte

Las líneas son gastos de campaña reportados por factura a una sociedad declarada por el candidato; las categorías de impresión/merchandising y arriendo de vehículo son ordinarias para una campaña, y el resultado agregado de Servel es «Aprueba». La condición de controlador fue declarada como falsa. La evidencia no establece si el precio fue de mercado ni si la sociedad prestó cada servicio; tampoco hay base para atribuir irregularidad.

## Decisión

**borrador listo** para revisión editorial, categoría existente `autocontratacion`. Hecho nuevo y verificable: tres líneas, CLP $6.893.670 / 181,57 UF, al RUT de una sociedad que el candidato había declarado; dos líneas solicitaron reembolso directo y la cuenta global fue aprobada. Es una pregunta acotada de trazabilidad de gasto y financiamiento de campaña, no una conclusión de conflicto, infracción o beneficio indebido. El borrador distingue el estado global del tratamiento de cada factura y plantea como seguimiento la comprobación del servicio y del reembolso específico.

## Qué reabriría

No corresponde otra investigación para decidir la entrega; para corregir el borrador, serviría un documento de Servel que vincule o excluya expresamente estas facturas del reembolso pagado, o documentación primaria que precise la prestación/valor de los servicios.

## Decisión editorial (2026-12-03): descartada

Decisión: descartar por duplicación de un caso ya publicado.
La declaración 1253060 registra a Juan Andrés Muñoz Saavedra y la sociedad RUT 76.028.531-5, con «80» en «Cantidad / Porcentaje».
El reporte definitivo de Servel registra las mismas tres facturas del 24-10-2024, por $6.893.670 en total, que el caso publicado ya documenta.
El documento existente contiene también las dos marcas de reembolso y la aprobación global: https://github.com/rodrigooig/estadoclaro-casos/blob/main/casos/autocontratacion/juan-andres-munoz-saavedra-autoproveedor-2024.md
No corresponde publicar un segundo caso sobre los mismos hechos; una corrección concreta del existente sería una entrega distinta.

PR: https://github.com/rodrigooig/estadoclaro-casos/pull/466
