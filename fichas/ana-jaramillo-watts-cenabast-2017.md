# Ana María Jaramillo Fuenzalida — Watt's y Cenabast en 2017

**Pregunta decisiva:** ¿Las dos órdenes millonarias a una sociedad con interés declarado por la abogada secretaria de comisiones del Senado permiten identificar un vínculo funcional, intervención o beneficio individual que vaya más allá de una participación accionaria y ventas ordinarias de un proveedor masivo?

## Hechos y fuentes

- [InfoProbidad, declaración 37475](https://www.infoprobidad.cl/Declaracion/Declaracion?ID=37475), del 28-03-2017, identifica a Ana María Jaramillo Fuenzalida como abogada secretaria de comisiones del Senado y registra WATTS S.A., RUT 84.356.800-9, título ACCION, «Cantidad / Porcentaje» 2500, valor declarado $3.085.000 (116,56 UF al día de la declaración) y no controladora. No se interpreta el campo combinado como porcentaje. La declaración es una foto de esa fecha, no prueba de titularidad en fechas posteriores.
- [Mercado Público OC 5600-73-SE17](https://www.mercadopublico.cl/PurchaseOrder/Modules/PO/DetailsPurchaseOrder.aspx?codigoOC=5600-73-SE17): Cenabast envió el 27-09-2017 orden aceptada a WATT'S S.A., RUT 84.356.800-9, por $21.494.142.046 (806.490,23 UF según oro), proveniente de licitación pública 5600-16-LR17, para bebida láctea Años Dorados.
- [Mercado Público OC 5600-89-SE17](https://www.mercadopublico.cl/PurchaseOrder/Modules/PO/DetailsPurchaseOrder.aspx?codigoOC=5600-89-SE17): Cenabast envió el 19-12-2017 orden aceptada al mismo RUT por $14.274.651.854 (532.879,24 UF según oro), de licitación pública 5600-19-LR17, leche Purita Fortificada. Son dos órdenes únicas por $35.768.793.900 nominales (1.339.369,47 UF sumando UF de sus fechas); orden aceptada no equivale a pago.
- [BCN, Historia de Ley 21.326](https://www.bcn.cl/historiadelaley/nc/historia-de-la-ley/vista-expandida/7858/) reproduce informe de marzo de 2019 firmado por Jaramillo como abogada secretaria de la Comisión de Transportes y Telecomunicaciones. No prueba qué comisiones cubría en 2017 ni rol en compras de Cenabast.

## Contraste y explicación legítima

Las fichas primarias identifican compras alimentarias de Cenabast a una empresa cuyo giro declarado es industria alimentaria, ambas por licitación pública. Las órdenes no nombran a la declarante ni muestran intervención suya. El oro clasifica la participación como `article_4_stake=false` y no incluye las órdenes en `declared_supply_order`; para no esconder esa exclusión se consultó `purchase_order` directamente por RUT y se acotó la ventana declarativa. La suma no mide beneficio individual ni inversión atribuible al momento de la compra.

## Decisión: descartada

Pese a su tamaño y recurrencia, se trata de un proveedor de gran escala con interés declarado no controlador, un comprador distinto del Senado, y no se acreditaron competencia concreta, intervención o beneficio individual conectados con esas dos compras. Reabrir con expediente primario que identifique intervención en una decisión pertinente o nexo funcional concreto y participación contemporánea. No se infiere irregularidad.

Consultas reproducibles: `consultas/ana-jaramillo-watts-cenabast-2017-1.sql`, `consultas/ana-jaramillo-watts-cenabast-2017-2.sql` y `consultas/ana-jaramillo-watts-cenabast-2017-3.sql`. Corte del oro `2026-12-25T16:26:28+00:00`. Fuentes revisadas: DIP, ambas órdenes y BCN; no se revisaron anexos de adjudicación ni se acredita titularidad posterior a la DIP.
