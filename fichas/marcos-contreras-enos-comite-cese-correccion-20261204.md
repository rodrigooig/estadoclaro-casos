# Marcos Contreras Enos — corrección del término del comité

## Pregunta decisiva
¿El período de cinco órdenes descrito en el caso publicado coincide con el ejercicio del Comité Técnico de Admisibilidad? ¿Cuáles sobreviven temporalmente y hay nexo funcional o intervención individual?

## Hechos y fuentes
- [InfoProbidad, 05-04-2023](https://www.infoprobidad.cl/Declaracion/BuscarDeclaracion?declaracion=4a57ac87edc544834312dcd0ea9b0309): Marcos Contreras Enos; asunción 06-03-2023; actividad remunerada en Asesorías Bascuñán, Barra, Awad, Contreras y Schürmann Ltda., RUT 76.155.653-3; derecho cantidad/porcentaje 20, no controlador. No asumir porcentaje.
- [Proceso Constitucional, fuente oficial](https://www.procesoconstitucional.cl/solicitud-de-informacion-publica/): el Comité Técnico se disolvió de pleno derecho el 07-11-2023. La ventana del oro para DIP 1054852 termina 05-04-2024 por `validity`, no porque la fuente pruebe ejercicio; las tres órdenes desde el 30-11-2023 son posteriores al cese del órgano.
- [OC 515568-273-SE23](https://www.mercadopublico.cl/PurchaseOrder/Modules/PO/DetailsPurchaseOrder.aspx?codigoOC=515568-273-SE23): 10-04-2023, CODEDUC, asesoría penal, 60 UF, aceptada, contratación de consultorías por facultades especiales.
- [OC 515568-284-SE23](https://www.mercadopublico.cl/PurchaseOrder/Modules/PO/DetailsPurchaseOrder.aspx?codigoOC=515568-284-SE23): 12-04-2023, mismo comprador, 720 UF, para 12 meses de 2023 con pago mensual. Actualmente recepción conforme; oro registra aceptada. Pueden superponerse las dos órdenes, no sumar como pago.
- [OC 2580-666-SE23](https://www.mercadopublico.cl/PurchaseOrder/Modules/PO/DetailsPurchaseOrder.aspx?codigoOC=2580-666-SE23): 30-11-2023, Superintendencia de Pensiones, recepción conforme, $60.000.000 (1.640,96 UF según oro), después del fin del órgano. [Oficio de Superintendencia](https://www.camara.cl/verdoc.aspx?prmID=147957&prmTIPO=OFICIO_FISCALIZACION_RESPUESTA) informa asesoría sobre productos voluntarios contratada mediante resolución 2375 del 29-11-2023.

## Explicación legítima y límites
La sociedad prestaba asesoría jurídica especializada a un organismo municipal distinto del proceso constitucional, y Contreras declaró su actividad privada remunerada. No consta intervención individual ni función del comité sobre las compras; no se infiere irregularidad. `same_institution` NULL significa no determinado por el puente, no que sea el mismo organismo. No hay prueba de pago efectivo ni de que las órdenes de CODEDUC no se superpongan.

## Decisión
**correccion lista**: la fecha oficial modifica materialmente el marco temporal de [caso publicado](https://github.com/rodrigooig/estadoclaro-casos/blob/main/casos/proximidad_temporal/contreras-enos-comite-admisibilidad-compras-publicas.md), que dejaba abierta esa fecha y exhibía cinco órdenes sin aclarar que tres eran posteriores a la disolución. Se conserva lo sostenido y separa el hecho posterior; sin atribuir porcentaje ni sumar órdenes en UF. Cifra más débil: equivalencias CLP calculadas por el oro para órdenes expresadas en UF, mostradas como referencia, no monto contractual en pesos. Fuente central reabierta: InfoProbidad, órdenes y término institucional. Reabrir materialmente ante expediente/facturas o evidencia de intervención personal.

Consulta reproducible: `consultas/marcos-contreras-enos-comite-cese-correccion-20261204-1.sql`; oro `meta.build_date` 2026-12-03T02:20:48+00:00.

## Decisión editorial (2026-12-04): publicado

Decisión: publicar la corrección temporal y conservar los límites de atribución.
InfoProbidad identifica a Marcos Contreras Enos, el comité y la sociedad por RUT 76.155.653-3; registra 20 en «Cantidad / Porcentaje».
El Proceso Constitucional informa la disolución del comité el 7 de noviembre de 2023; la orden de Pensiones por $60.000.000 es posterior.
Mercado Público registra las dos órdenes de CODEDUC de abril en 60 y 720 UF; podrían superponerse y no prueban intervención ni pago personal.

PR: https://github.com/rodrigooig/estadoclaro-casos/pull/484
