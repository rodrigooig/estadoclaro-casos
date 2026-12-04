# Nora Rosati y Grupo Interdisciplinario Justicia e Infancia — reevaluación

## Pregunta decisiva
¿Se puede documentar un patrón material de órdenes a una sociedad declarada por una jueza y una participación personal relacionada, sin atribuirle decisiones de compra ni montos percibidos que no se acreditan?

## Hechos y fuentes
- InfoProbidad: Nora Angela Rosati Jerez declaró ser jueza y registró Grupo Interdisciplinario Justicia e Infancia Ltda., RUT 76.701.383-3; campo «Cantidad / Porcentaje» = 50, título «OTRO», adquisición 30-08-2023, no controladora. La unidad no está precisada en el campo. Fotos fechadas: [29-03-2024](https://www.infoprobidad.cl/Declaracion/Declaracion?ID=5086945), [31-03-2025](https://www.infoprobidad.cl/Declaracion/Declaracion?ID=5099581), [31-03-2026](https://www.infoprobidad.cl/Declaracion/Declaracion?ID=5114646). No extrapolar cargo o participación de marzo a octubre de 2026 como hecho probado.
- Extracto de constitución CVE 2373841: [copia de Diario Oficial](https://dequienes.cl/diario-oficial/2023/09/07/grupo-interdisciplinario-justicia-e-infancia-limitada-2373841) informa aportes iniciales iguales de $500.000 sobre $1.000.000 y administración conjunta o separada de ambas socias. El [original oficial](https://www.diariooficial.interior.gob.cl/publicaciones/2023/09/07/43647/05/2373841.pdf) respondió 403 a curl y su extracción quedó incompleta; el extracto no prueba vigencia posterior. Por cautela no se infiere 50% de la declaración.
- [La propia empresa](https://justiciaeinfancia.cl/asesoria-externa-implicancias-de-ser-garantes-en-derechos) dice que Rosati participó en una asesoría sobre garantes de derechos a Integra en septiembre de 2024. [OC 593951-335-SE24](https://www.mercadopublico.cl/PurchaseOrder/Modules/PO/DetailsPurchaseOrder.aspx?codigoOC=593951-335-SE24), por $6.000.000 (158,38 UF), aceptada y enviada el 23-09-2024, tiene tema y destinatario coincidentes y el RUT societario. La publicación no especifica OC: coincidencia fuerte, no identidad contractual demostrada; no prueba pago ni intervención en la adjudicación.
- [OC 1477-509-SE24](https://www.mercadopublico.cl/PurchaseOrder/Modules/PO/DetailsPurchaseOrder.aspx?codigoOC=1477-509-SE24), recepción conforme, $35.260.000 (918,95 UF); [318-194-SE24](https://www.mercadopublico.cl/PurchaseOrder/Modules/PO/DetailsPurchaseOrder.aspx?codigoOC=318-194-SE24), recepción conforme, $11.352.000 (296,60 UF). La [licitación 318-3-LP24](https://www.mercadopublico.cl/Procurement/Modules/RFB/DetailsAcquisition.aspx?idlicitacion=318-3-LP24) describe un único curso dividido en cuatro líneas.
- Las 11 órdenes, URLs, fechas, montos, UF y estados están en el borrador. Suma de órdenes nominales $105.852.000, 2.760,40 UF; no prueba pagos ni beneficio de la jueza. Seis notas del portal denominan al proveedor apoderado de UTP, otras usan otra fórmula; no se obtuvo pacto ni reparto, de modo que no se presume ni UTP efectiva ni apropiación íntegra por la sociedad. La orden 593951-515-SE25 es ampliación de 593951-437-SE25, no necesariamente contrato independiente.

## Reproducción
Corte `meta.build_date = 2026-12-03T02:20:48+00:00`. `ec-gold-sql consultas/nora-rosati-justicia-infancia-2024-2026-1.sql` devuelve 11 órdenes, 105852000 y 2760.4 UF. La consulta `-2.sql` lista códigos y estados. `same_institution` NULL significa no se pudo determinar; no transformarlo en falso.

## Explicación legítima y límites
Capacitación especializada obtenida mediante licitaciones públicas, compatible con el objeto y experiencia descritos por el proveedor. Sin oferta, entregables, factura, nómina o pacto de UTP no cabe atribuir una compra a la intervención de Rosati ni probar que percibió ingresos. No se verificó vigencia societaria ni cargo en octubre de 2026, ni se concluye infracción o incompatibilidad. La afirmación más débil es la identificación entre la asesoría narrada y la OC de Integra; el caso sobrevive presentándola como coincidencia no probada.

## Decisión: borrador listo
Patrón material con múltiples órdenes, hecho central y límites cotejados en primarias; la participación relatada por la firma es distinta de mera coincidencia temática. Nuevas comprobaciones para editor: cotejar 11 fichas y unidad, así como la fuente corporativa y los límites de atribución; verificar ofertas, entregables, pagos y eventual UTP. Búsqueda en main por nombre y RUT sin caso publicado. La ficha anterior `nora-rosati-justicia-e-infancia` ya recogía la asesoría, con estado bloqueado; no es un hecho nuevo para ese historial, pero la devolución editorial pide específicamente resolver atribución y reproducción del caso presente.

## Historial editorial
Editor devolvió el PR https://github.com/rodrigooig/estadoclaro-casos/pull/468 el 03-12-2026 para precisar UTP, lista de 11 órdenes, fotos fechadas, unidad y nexo personal. La versión anterior atribuía sin respaldo preciso «50%» y total a la sociedad; quedan corregidos en el borrador.

## Decisión editorial (2026-12-04): publicado

Decisión: publicar el caso, con su alcance y límites expresos.
InfoProbidad confirma que Nora Angela Rosati Jerez declaró la sociedad RUT 76.701.383-3 y 50 en un campo que no distingue unidad de porcentaje.
Mercado Público identifica el mismo RUT en las órdenes revisadas; la de Integra del 23 de septiembre de 2024 registra $6.000.000, no pago personal.
La empresa relata una asesoría a Integra en septiembre con participación de la magistrada, pero no identifica la orden: la relación contractual queda como coincidencia, no como hecho demostrado.

PR: https://github.com/rodrigooig/estadoclaro-casos/pull/477
