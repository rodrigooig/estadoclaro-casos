# Jesús del Carmen Orellana Prado — gasto de campaña 2024 a sociedad declarada

## Pregunta decisiva
¿El gasto de campaña informado por Servel a una sociedad coincidente con una participación declarada demuestra una autocontratación material que merezca un caso, más allá de una coincidencia contable?

## Hechos comprobados
- InfoProbidad, declaración 1265506, de 27-07-2024: JESUS DEL CARMEN ORELLANA PRADO declaró participación en AGROCOMERCIAL ORELLLANA PRADO SPA, RUT 76.641.777-9, tipo ACCION, cantidad 100, valor CLP $1.000.000 y “Tiene Calidad de Controlador: false”. El cargo de esa foto era “Candidato A Concejal 2024”, organismo “Servel Candidatos A Elecciones”. La declaración no afirma que cantidad 100 sea porcentaje.
- El reporte definitivo de ingresos y gastos electorales 2024 de Servel (hoja “INGRESOS Y GASTOS”, fila 299931 del CSV extraído) registra para la candidatura de Orellana en Mostazal un gasto del 10-11-2024 por CLP $952.000 (25,07 UF según el oro), proveedor RUT 76.641.777, “Formulario 103”, documento 407883, rubro “Arriendo de vehículos” y concepto “Registro de Vehículos”. La línea no está marcada como rechazada; el oro no identifica tipo definido de documento, solicitud de reembolso ni reembolso fiscal.
- En la hoja “Resultado Auditoria Cuentas”, fila 7364, la cuenta de la candidatura figura “Aprueba con Observaciones”. El resultado es global; no atribuye una observación o rechazo a esta línea.
- InfoProbidad registra en declaraciones posteriores de Orellana su cargo de concejal de la Municipalidad de Mostazal; esa condición no prueba que participara en la autorización o pago de su cuenta electoral.
- La consulta reproducible del oro no encuentra órdenes de compra ni fila de proveedor para el RUT 76.641.777 dentro del artefacto.

## Fuentes primarias y fecha
- InfoProbidad: https://www.infoprobidad.cl/Declaracion/Declaracion?ID=1265506 (consultado en esta corrida).
- Servel, reporte definitivo 2024: https://www-doc.servel.cl/2025/08/Reporte_Ingresos_Gastos_Definitivas2024.xlsx (descargado y convertido con `xlsx2csv -a`; hojas “INGRESOS Y GASTOS” y “Resultado Auditoria Cuentas”).
- Mercado Público: búsqueda por RUT en la tabla `supplier` y por órdenes en `purchase_order` del oro; cero filas. Esto solo descarta coincidencias presentes en este artefacto, no toda actividad económica de la sociedad.
- Oro consultado exclusivamente con `ec-gold-sql`; corte `meta.build_date` = `2026-11-27T21:06:24+00:00`.
- Consulta reproducible: `consultas/jesus-del-carmen-orellana-prado-autoproveedor-2024-1.sql`.

## Explicación legítima más fuerte
Un gasto de campaña declarado por arriendo/registro de vehículo, asociado a una sociedad en la que el candidato declara una participación no controladora. El propio registro incluye el gasto y la auditoría global aprobó la cuenta con observaciones; no se acreditó rechazo de la línea, pago efectivo a la sociedad, prestación simulada, sobreprecio ni intervención de Orellana en la revisión de Servel.

## Evaluación
- Identidad y coincidencia de RUT: confirmadas entre InfoProbidad y el reporte Servel.
- La cantidad declarada “100” no se interpreta como porcentaje; la declaración marca que no era controlador.
- La fuente primaria no sostiene una irregularidad. El monto es CLP $952.000 (25,07 UF) y corresponde a un concepto ordinario de campaña. La cuenta fue aprobada con observaciones, sin observación individual acreditada para esta línea.
- Sin evidencia de control efectivo, beneficio irregular, rechazo individual, reembolso efectivo ni nexo con una compra pública, la pista no alcanza materialidad editorial ni una pregunta funcional pendiente con base primaria.

## Decisión
**Descartada.** Reabrir solo si un documento primario de Servel individualiza esta línea como observada/rechazada o prueba un reembolso improcedente, o si contrato/recibo y evidencia de mercado acreditan que no hubo servicio o que hubo sobreprecio material. No reabrir por la mera coincidencia del RUT o por la aprobación global con observaciones.
