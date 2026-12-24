# Diego Alejandro Zierath Silva — Premier Ingeniería y compra UFRO

**Estado:** descartada · 24-12-2026

## Pregunta decisiva
¿La orden universitaria a una sociedad declarada por un administrativo de mantenimiento de la CAPJ revela una contratación ligada a su función o un patrón material que merezca auditoría adicional?

## Hechos y fuentes
- [InfoProbidad, declaración 5112088 del 26-03-2026](https://www.infoprobidad.cl/Declaracion/Declaracion?ID=5112088): Diego Alejandro Zierath Silva declara cargo de administrativo de mantenimiento en la Corporación Administrativa del Poder Judicial, asunción 09-08-2017, y acciones de Premier Ingeniería SpA, RUT 77.928.519-7; el campo «Cantidad / Porcentaje» dice 100 y «Tiene Calidad de Controlador» dice false. No se interpreta 100 como porcentaje. Una declaración es una foto, no prueba continua de tenencia ni ejercicio.
- [Orden 5586-1708-AG26 de Mercado Público](https://www.mercadopublico.cl/PurchaseOrder/Modules/PO/DetailsPurchaseOrder.aspx?codigoOC=5586-1708-AG26): Universidad de La Frontera, comprador distinto de la CAPJ, envió el 10-06-2026 a ese mismo RUT una orden **aceptada**, por luces de emergencia, $487.305 CLP (11,95 UF según oro en fecha de envío). Proviene de invitación a compra ágil 5586-1275-COT26. Aceptación no acredita pago.
- Oro `meta.build_date` 2026-12-22T16:39:21+00:00: `purchase_order` tiene una sola orden para el cuerpo de RUT 77928519, sin exclusión; no es un universo independiente de las órdenes de proveedores declarados. No figura campaña vinculada a ese `person_id`; búsqueda literal ZIERATH y RUT en libros CSV Servel 2024 y 2025 no arrojó resultados. Un negativo solo cubre estas fuentes y grafías.

## Explicación legítima y límites
La adquisición mediante compra ágil de luces por una universidad distinta de la CAPJ es compatible con una venta comercial ordinaria: la DIP describe giro de ingeniería y construcción; la orden describe el objeto y procedimiento. No acredita selección indebida ni prueba de contratación regular en todos sus extremos. No se encontró documento que vincule al funcionario con la compra ni una competencia suya sobre el proceso; la proximidad temática con mantenimiento no demuestra intervención. No se reconstruyó su trayectoria laboral ni comprobó propiedad exactamente el día de la orden.

## Decisión
Descartada: una orden aislada de bajo monto, otro comprador, sin nexo funcional ni intervención documentada, no supera el umbral de interés editorial. Reabrir con compra material de la CAPJ y prueba de titularidad contemporánea, un expediente que demuestre intervención o nexo funcional concreto, o un patrón material nuevo.

## Reproducibilidad
`consultas/diego-zierath-premier-ufro-20261224-1.sql` identifica órdenes y foto de declaración. Se buscó apellido y sociedad en `INDICE.md` antes de elegir; no hubo coincidencias. También se consultó `campaign` y CSV locales de Servel 2024/2025.
