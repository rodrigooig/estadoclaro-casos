# Pablo Urrutia, Calefacción Urrutia y compra de Puerto Varas

**Estado: descartada · 29-12-2026**

## Pregunta decisiva
¿El alcalde de Quilaco intervino, por su cargo o de otra manera, en el trato directo de Puerto Varas a una sociedad que declaró, o hay otro nexo funcional verificable que haga del contrato un caso de auditoría sobre su función?

## Hechos y fuentes
- [InfoProbidad, DIP del 30-09-2025](https://www.infoprobidad.cl/Declaracion/BuscarDeclaracion?declaracion=7d8f72c3f070736caf399df0a8211f5e): Pablo Antonio Urrutia Maldonado, alcalde de la Municipalidad de Quilaco, declara un derecho en CALEFACCIÓN URRUTIA LTDA., RUT 76.119.081-4, fecha de adquisición 30-09-2010, campo «Cantidad / Porcentaje» 73 y controlador `false`. El campo combinado no permite afirmar que 73 sea porcentaje; es una foto a la fecha de la DIP.
- [Datos abiertos de ChileCompra, órdenes octubre 2025](https://transparenciachc.blob.core.windows.net/oc-da/2025-10.zip), registro de la OC 2854-1484-TD25: Municipalidad de Puerto Varas, proveedor CALEFACCION URRUTIA, RUT 76.119.081-4, enviada 29-10-2025, aceptada 26-11-2025; monto CLP $13.681.964,31 (345,61 UF aproximadas según el oro al envío). Se describe el suministro y cambio de caldera para el CESFAM de Puerto Varas. La procedencia indicada es «Si sólo existe un proveedor del bien o servicio. (Monto igual o inferior a 1.000 utm.)». Esto es la causal consignada, no prueba por sí sola que se cumplieran sus requisitos. La [ficha individual de la orden](https://www.mercadopublico.cl/PurchaseOrder/Modules/PO/DetailsPurchaseOrder.aspx?codigoOC=2854-1484-TD25) devolvió HTTP 403; se verificó la copia primaria equivalente de datos abiertos, no la resolución de autorización ni el expediente.
- [Oro, corte 2026-12-29T17:06:12+00:00](../consultas/pablo-urrutia-quilaco-calefaccion-puerto-varas-20261229-1.sql): diez órdenes únicas dentro de ventanas declaradas, a Puerto Varas y Rancagua; ninguna al organismo declarado Quilaco. Los estados incluyen enviadas y aceptadas: una orden no demuestra por sí misma pago ni ejecución. La fuente masiva trae centavos y el oro redondea la OC principal a CLP $13.681.964.

## Explicación legítima más fuerte y límites
Una empresa de calefacción anterior al cargo pudo vender servicios a municipios independientes del de su socio. El objeto técnico del CESFAM y la contratación por otro municipio son compatibles con esa explicación, sin demostrarla definitivamente. No se identificó una facultad del alcalde de Quilaco sobre la compra de Puerto Varas, intervención personal, financiación de Quilaco ni una anomalía concreta en la causal declarada. La etiqueta de proveedor único no reemplaza la resolución ni la justificación técnica. La participación y el cargo proceden de una declaración fechada, no de una prueba continua; no se infiere infracción ni inhabilidad.

## Decisión y reapertura
**Descartada:** aunque la DIP y la orden principal están contrastadas con primarias y la compra es material, falta nexo funcional o intervención y no se accedió a la justificación del trato directo. Reabrir con resolución/expediente que acredite intervención personal, competencia o financiación conectada a Quilaco, o una anomalía concreta en la causal, más participación contemporánea.

## Reproducibilidad
`ec-gold-sql consultas/pablo-urrutia-quilaco-calefaccion-puerto-varas-20261229-1.sql`. El CSV primario se leyó de forma secuencial por código de orden, sin sumar líneas de ítems. La OC individual fue inaccesible (403); no se eludió el bloqueo.
