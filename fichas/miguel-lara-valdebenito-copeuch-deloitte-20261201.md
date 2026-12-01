# Miguel Alejandro Lara Valdebenito: el RUT atribuye compras de Deloitte a una participación declarada en Coopeuch

> **Ficha de investigación; no es una afirmación de conducta irregular.** Estado: **descartada**. Corte del oro: `2026-11-27T21:06:24+00:00`.

## Pregunta y decisión

¿Las órdenes de compra asociadas por EstadoClaro a Miguel Alejandro Lara Valdebenito y a COPEUCH LTDA. corresponden a la entidad que declaró o a otra persona jurídica que usa el mismo RUT consignado en la declaración?

**Decisión: descartada.** La primaria de InfoProbidad reproduce la declaración de 5 acciones en «COPEUCH LTDA» con RUT `80.276.200-3`. La CMF identifica a la Cooperativa de Ahorro y Crédito Coopeuch con RUT `82.878.900-7`; en cambio, la orden de compra Mercado Público 5067-4963-SE16 asigna el RUT `80.276.200-3` a Deloitte Auditores y Consultores Ltda. La llave del oro enlaza las órdenes por ese RUT, pero la evidencia primaria consultada no enlaza la participación declarada en Coopeuch con Deloitte. El cruce que originó la alerta no es evidencia de que Coopeuch vendiera a los compradores registrados.

## Hechos comprobados

- InfoProbidad identifica a Miguel Alejandro Lara Valdebenito como concejal de la Municipalidad de Perquenco, con asunción el 11-01-2021. Su declaración periódica del 22-04-2024 registra cinco acciones en «COPEUCH LTDA», valor declarado CLP $1.645, participación no controladora y fecha de adquisición autodeclarada 15-02-1995.[1]
- La ficha de entidades fiscalizadas de la CMF identifica a la Cooperativa de Ahorro y Crédito Coopeuch con RUT `82.878.900-7`, no `80.276.200-3`.[2]
- Mercado Público identifica en la OC 5067-4963-SE16, enviada el 01-02-2017, al proveedor Deloitte & Touche Auditores Consultores Ltda., RUT `80.276.200-3`. La misma ficha describe el servicio como auditoría de estados financieros de la Universidad de Santiago para los ejercicios 2016–2018 y anota que esa OC se anularía por un problema del sistema y sería reemplazada.[3]
- En el oro, la coincidencia por RUT atribuye 45 órdenes únicas a la persona y a esa participación, entre 12-01-2017 y 12-03-2019, por CLP $1.281.690.853 (47.704,10 UF; sumadas una vez por código de orden). Los 18 compradores son distintos de la Municipalidad de Perquenco (`same_institution=false` en las 45). La tabla `supplier` identifica el RUT 80.276.200 como Deloitte & Touche Auditores Consultores Ltda.; este cruce por sí solo no determina la entidad correcta que Lara quiso declarar.[4]
- El reporte definitivo de Servel para municipales 2024 contiene una cuenta electoral de «MIGUEL LARA VALDEBENITO», Perquenco, candidatura a alcalde, con estado «Aprueba con Observaciones». En los gastos de esa cuenta aparecen compras de combustible y otros conceptos, no se usó la cuenta como prueba de que la participación en Coopeuch estuviera ligada a Deloitte.[5]

## Explicación legítima más fuerte y límites

La explicación más sólida es una identificación societaria errónea o una colisión/mala transcripción del RUT en la declaración: la propia CMF da a Coopeuch un RUT distinto, mientras la ficha de Mercado Público asigna el RUT declarado a Deloitte. No es posible concluir, solo con estas fuentes, si Lara declaró mal el RUT, si el dato se alteró en otra etapa o si hay una circunstancia societaria distinta; tampoco se infiere una relación con Deloitte.

Las órdenes de la muestra preceden a la asunción de Lara como concejal (2021), fueron a otras instituciones y una de las primarias contiene una nota de anulación y reemplazo. No se encontró nexo funcional ni evidencia de intervención. Servel aporta el registro de una candidatura de nombre abreviado; no resuelve la identidad societaria ni la discrepancia de RUT.

**Qué reabriría:** una rectificación o documento primario que establezca el RUT de la entidad que Lara quiso declarar y su titularidad en el período de las órdenes; o evidencia primaria que contradiga la identificación CMF/Mercado Público. No basta repetir el join por el RUT `80.276.200`.

## Consultas y fuentes

Consulta reproducible: [`consultas/miguel-lara-valdebenito-copeuch-deloitte-20261201-1.sql`](../consultas/miguel-lara-valdebenito-copeuch-deloitte-20261201-1.sql). En ella constan el detalle de la DIP, el proveedor, el agregado deduplicado y las 45 órdenes.

1. InfoProbidad, declaración 1227185 (22-04-2024): https://www.infoprobidad.cl/Declaracion/Declaracion?ID=1227185
2. CMF, ficha de Cooperativa de Ahorro y Crédito Coopeuch: https://www.cmfchile.cl/institucional/mercados/entidad.php?auth=&control=svs&grupo=&mercado=B&pestania=1&row=AAAwy2ACTAAABzgAAf&rut=82878900&send=&tipoentidad=BCCOO&vig=VI
3. Mercado Público, OC 5067-4963-SE16: https://www.mercadopublico.cl/PurchaseOrder/Modules/PO/DetailsPurchaseOrder.aspx?codigoOC=5067-4963-SE16
4. EstadoClaro, `meta.build_date=2026-11-27T21:06:24+00:00`; consulta reproducible indicada arriba. Para el uso del RUT en órdenes y su proveedor canónico, tabla `supplier` del oro.
5. Servel, Reporte Ingresos y Gastos Definitivas 2024 (hojas «INGRESOS Y GASTOS» y «Resultado Auditoria Cuentas»): https://www-doc.servel.cl/2025/08/Reporte_Ingresos_Gastos_Definitivas2024.xlsx
