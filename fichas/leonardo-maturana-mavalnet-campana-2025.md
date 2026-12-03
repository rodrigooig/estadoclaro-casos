# Leonardo Javier Maturana Vergara y Mavalnet: gasto de campaña 2025

**Estado: descartada · 2026-12-03.**

## Pregunta decisiva
¿La campaña a diputado pagó a una sociedad que el candidato declaró controlar y existe un monto o antecedente adicional que justifique elevar el caso al editor?

## Hechos y fuentes primarias
- [InfoProbidad, declaración 576547 del 20-08-2025](https://www.infoprobidad.cl/Declaracion/Declaracion?ID=576547): Leonardo Javier Maturana Vergara, candidato a diputado, declaró el 100% de las acciones y el control de MAVALNET SPA, RUT 77.344.715-2, adquiridas el 12-04-2021. Es una foto a la fecha, no prueba independiente de la titularidad posterior.
- [Servel, boletín de candidatos](https://www.servel.cl/wp-content/uploads/2025/09/Boletin-2-Final-Diputados.pdf): figura con nombre completo como candidato del Partido de la Gente por el distrito 12 en 2025.
- [Servel, reporte definitivo de ingresos y gastos 2025, Excel](https://www-doc.servel.cl/2026/09/Reporte%20Ingresos%20y%20Gastos%20Electorales%202025%20-%20Definitivas%20Presidenciales%20y%20Parlamentarias.xlsx), hoja FORMULARIO 87 Y 88: gasto del 14-11-2025, RUT 77.344.715-2, factura afecta 205, $300.000 (7,57 UF al valor de $39.643,59 del 14-11-2025), cuenta arriendo de vehículos para traslado de personal de apoyo, glosa «Registro de Vehículos», reembolso directo al candidato. El auxiliar 103 identifica a Mavalnet Spa y clasifica el tipo de participación como «pagado». El auxiliar 107 registra la factura 205 y glosa «Traslado material publicitario», $300.000, reembolso hacia el mismo candidato. Las glosas describen de modo distinto el destino del traslado; no hay que escoger una como hecho probado.
- La hoja Resultado Auditoria Cuentas dice «Aprueba con observaciones». El gasto rechazado por $80.000 (2,02 UF a la UF del 15-11-2025), factura de honorarios 859, corresponde a otro proveedor y no a la factura 205 de Mavalnet. La hoja clasifica la factura 205 bajo arriendo, no bajo gasto rechazado. La aprobación con observaciones no acredita por sí sola pago efectivo de cada reembolso ni despeja sus detalles.

## Explicación legítima y límites
Un arriendo real para la campaña, facturado y rendido, podría explicar la transacción y la solicitud de reembolso; que el proveedor sea la propia sociedad no prueba por sí solo irregularidad, sobreprecio ni beneficio neto. El libro apunta a una sola línea de $300.000; no contiene la factura original ni la resolución detallada de reembolso de esa línea. La coincidencia es por nombre completo del candidato y RUT y dígito verificador de la sociedad. El gasto se registró después de la declaración, pero esta no demuestra por sí sola que su participación continuara el 14 de noviembre. No se contactó a las partes.

## Decisión
Descartada: una línea por $300.000 (7,57 UF) y una cuenta aprobada con observaciones, sin rechazo específico de esta factura ni evidencia de sobreprecio, patrón o anomalía adicional, no alcanzan la vara de materialidad editorial. La existencia de un reembolso solicitado no prueba por sí sola que el Estado pagara ese importe por esa factura. Reabrir ante documentos primarios que acrediten un patrón o monto material adicional, pago y destino específico, sobreprecio, o una observación o rechazo concreto sobre esta operación.

## Reproducción
- Corte oro: 2026-12-03T02:20:48+00:00. Consulta: `consultas/leonardo-maturana-mavalnet-campana-2025-1.sql`, ejecutada con `ec-gold-sql`.
- XLSX de Servel reutilizado en `tmp/karlezi/servel-2025.xlsx`, hojas convertidas mediante `xlsx2csv`: `FORMULARIO 87 Y 88`, `FORMULARIO AUXILIAR 103`, `FORMULARIO AUXILIAR 107` y `Resultado Auditoria Cuentas`; búsqueda por nombre y RUT. El oro reporta UF de 16-11 igual a la del 14-11.
- Búsqueda por apellido y sociedad en índice y en casos de `origin/main`: solo aparece otra persona de apellido Maturana; sin coincidencia de este candidato o sociedad en casos.
