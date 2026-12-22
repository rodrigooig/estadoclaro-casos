# Ernesto Alfredo Miranda Córdova y Distribuidora Miranda Andretta: compras hospitalarias 2017

**Estado: descartada · 2026-12-22.**

## Pregunta decisiva
¿Existe un vínculo documentado entre la función notarial de Miranda Córdova y las decisiones de compra del Hospital Guillermo Grant Benavente a la distribuidora declarada, o una anomalía concreta en su selección?

## Hechos comprobados
- [InfoProbidad 5003404](https://www.infoprobidad.cl/Declaracion/Declaracion?ID=5003404), fechada 29-03-2017, identifica a Ernesto Alfredo Miranda Cordova como notario de Cabrero, con asunción declarada el 22-07-2010. Declara en Distribuidora Ernesto Miranda Andretta y Compañía Limitada, RUT 78.994.890-9, «2» en el campo combinado cantidad/porcentaje, sin calidad de controlador; no se presume que el campo sea porcentaje.
- [OC 4375-644-SE17](https://www.mercadopublico.cl/PurchaseOrder/Modules/PO/DetailsPurchaseOrder.aspx?codigoOC=4375-644-SE17), enviada 13-04-2017 y aceptada, identifica el mismo RUT proveedor: el hospital compró bandejas y pocillos por CLP $119.266.560 (4.500,39 UF), procedente de licitación pública 4375-17-LQ17.
- [OC 4375-531-SE17](https://www.mercadopublico.cl/PurchaseOrder/Modules/PO/DetailsPurchaseOrder.aspx?codigoOC=4375-531-SE17), enviada 10-04-2017 y aceptada, mismo proveedor y comprador: pocillos por CLP $12.252.240 (462,51 UF), bajo causal «Prórroga de un contrato de suministro o servicio o contratación de servicios conexos». La ficha no demuestra pago ni explica por sí sola la justificación específica de la prórroga.
- Suma de esas dos órdenes: CLP $131.518.800 (4.962,90 UF, suma de UF de cada fecha), no beneficio personal ni pago comprobado. El oro registra 115 órdenes elegibles por $191.063.915 (7.175,56 UF) entre 29-03-2017 y 22-01-2019, sin cotejo primario exhaustivo; no se presenta ese agregado como compra efectivamente pagada.
- InfoProbidad [5028267](https://www.infoprobidad.cl/Declaracion/Declaracion?ID=5028267) repite el campo «2» y no controlador en 2019. Una [reproducción de extracto del Diario Oficial de 11-12-2019](https://www.portalchile.org/diario-oficial/2019/12/11/distribuidora-ernesto-miranda-andretta-y-compania-limitada-78-994-890-9-1695321) informa cesión de dos porciones de 1% el 30-11-2019 y otro administrador; no es necesaria para probar las órdenes ni una fuente oficial reabierta. No extrapolar la participación después de la cesión.

## Explicación legítima y límites
La venta de insumos hospitalarios a una entidad distinta de la función notarial, mediante una licitación y una prórroga que la ficha identifica como tal, es compatible con actividad comercial ordinaria. No se ha acreditado intervención del notario, intervención de su notaría, competencia funcional sobre la compra o anomalía concreta. Que el RUT coincida y que las órdenes fueran aceptadas no demuestra pago, ganancia individual, irregularidad ni conflicto jurídico. Las fuentes revisadas no prueban que esas conexiones no existan en documentos no revisados; no se revisaron anexos de la prórroga.

## Decisión y reapertura
Descartada: aunque hay materialidad y dos primarias coincidentes, no existe un nexo funcional concreto ni una anomalía documentada; el patrón por sí solo no supera el umbral para este cargo. Reabrir con expediente que acredite intervención del funcionario o vínculo funcional con la compra, o resolución de prórroga y antecedente oficial que demuestre una contradicción material de la causal. Comprobar también vigencia de la participación en la fecha pertinente.

## Reproducibilidad
Consulta: `consultas/ernesto-miranda-cordova-distribuidora-hospital-2017-1.sql`, `ec-gold-sql` solamente; corte `meta.build_date` 2026-12-18T15:44:50+00:00. La tabla detallada `declared_supply_order` no devuelve filas para esta pareja; la consulta de órdenes utiliza `purchase_order` por RUT, con fechas y exclusión explícitas. Datos originales sujetos a las limitaciones de cobertura del oro.
