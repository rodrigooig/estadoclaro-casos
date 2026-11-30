# Reevaluación — Pablo César Opazo Encina / sociedad y orden municipal de mascarillas

- **Pista:** devuelta por el editor en PR #428, «lista para verificacion» desde 2026-11-29; pidió resolver la nueva evidencia de cargo y convertirla en corrección del caso publicado, no duplicarlo.
- **Identidad:** la declaración InfoProbidad 592981 y el informe de Contraloría nombran a Pablo Opazo Encina en la Municipalidad de Maule; InfoTransparencia identifica a Pablo César Opazo Encina con registro de concejal del mismo municipio. La empresa se enlaza por RUT completo 76.694.754-9, no por similitud nominal.
- **Pregunta decisiva:** ¿la corrección de evidencia oficial cambia de manera material el caso publicado sobre la declaración de Opazo y la OC 4690-177-SE21, y puede presentarse sin inferir control, participación personal o infracción?
- **Corte del oro:** `meta.build_date=2026-11-27T21:06:24+00:00`.

## Hechos comprobados

1. InfoProbidad 592981 (11-02-2021) registra al declarante como «Otro» en la Municipalidad de Maule y una acción de PASO2INVERSIONES, RUT 76.694.754-9. El campo figura literalmente como «Cantidad / Porcentaje: 100», valor libro CLP $10.000.000, «Tiene Calidad de Controlador: NO». No es posible interpretar ese campo como 100%.[1]
2. La página de InfoTransparencia del Consejo para la Transparencia registra a Pablo César Opazo Encina como concejal de la Municipalidad de Maule, con fechas de inicio 28-08-2015 y término 27-12-2021. Es un registro agregado del portal, no una determinación del Consejo sobre la exactitud del dato; sirve como fuente complementaria para la temporalidad.[5]
3. Contraloría, Informe de Investigación Especial 369/2018, fechado 05-07-2019, identifica a Pablo Opazo Encina como «actual concejal» de la Municipalidad de Maule.[3] La Ley 21.324, publicada el 07-04-2021, prorrogó los mandatos de alcaldes y concejales en ejercicio a esa fecha hasta el 28-06-2021.[4] La ficha de InfoTransparencia registra el término del cargo en diciembre de 2021, por lo que la OC de abril de 2021 cae dentro del intervalo de servicio que muestra esa fuente; no se infiere que el concejal participara en la compra.
4. Mercado Público identifica la OC 4690-177-SE21 como compra de 10.000 mascarillas KN-95, enviada el 28-04-2021, aceptada, proveniente de licitación pública y por CLP $5.950.000 (201,79 UF a la fecha de envío, según el oro). Comprador: Ilustre Municipalidad de Maule, unidad Depto. Salud Comunal. Proveedor: PASO2 INVERSIONES SPA / OPAZO Y LOPEZ SPA, RUT 76.694.754-9.[2] El oro enlaza el mismo RUT declarado y una única orden del proveedor a Maule; consulta reproducible en `consultas/pablo-opazo-encina-maule-mascarillas-2021-reapertura-20261129-1.sql`.
5. Consultada la tabla `campaign` del oro por la persona `82480c1dd3990578f1103374d7ff2482`, no hay cuentas Servel enlazadas en el artefacto actual (consulta `consultas/pablo-opazo-encina-maule-mascarillas-2021-reapertura-20261129-2.sql`). Es un negativo limitado a los registros incorporados al oro, no prueba ausencia de candidaturas o cuentas fuera de su cobertura.

## Explicación legítima más fuerte y límites

La orden corresponde a mascarillas para salud comunal durante la pandemia y el registro la atribuye a una licitación pública. La declaración marca la acción como no controladora y no despeja la unidad de «100». La documentación revisada no identifica a Opazo como solicitante, evaluador, adjudicador, receptor ni fiscalizador, ni acredita pago a él o beneficio individual. No prueba infracción, influencia o conflicto. La explicación ordinaria de una compra pública de mascarillas es compatible con las primarias; no se verificaron los anexos del expediente ni actas municipales.

## Corrección del caso ya publicado

El caso `casos/autocontratacion/opazo-encina-municipalidad-maule.md` afirma que el valor fue «100% declarado» y que no pudo determinarse si Opazo era concejal al momento de la OC. Ambas formulaciones requieren corrección: InfoProbidad usa un campo combinado «Cantidad / Porcentaje» y dice «no controlador»; Contraloría lo identifica como concejal en 2019 y el registro de InfoTransparencia sitúa su desempeño como concejal hasta 27-12-2021, incluyendo la fecha de la OC. La Ley 21.324 corrobora el marco de extensión de mandatos en 2021.

Se reemplaza el artículo por una versión acotada: conserva la coincidencia de RUT, comprador, fecha y monto, corrige la unidad ambigua, y limita la pregunta de auditoría a posible participación documentada. Se omiten las cifras históricas agregadas del texto viejo porque no son necesarias para la corrección y no se recalcularon en esta corrida.

## Decisión: correccion lista

Pasa como corrección de caso publicado: reabre fuentes primarias para la declaración y la orden, añade la fuente oficial de Contraloría y la evidencia de período de InfoTransparencia junto con la Ley 21.324, y rectifica tanto la atribución de 100% como la incertidumbre temporal. La historia queda más precisa, no más acusatoria. La explicación legítima de compra licitada ordinaria se conserva y se especifica que no hay evidencia de intervención individual. No se propone una pieza nueva duplicada.

**Destino:** `casos/autocontratacion/opazo-encina-municipalidad-maule.md`

## Fuentes

[1] InfoProbidad, declaración 592981: https://www.infoprobidad.cl/Declaracion/Declaracion?ID=592981
[2] Mercado Público, OC 4690-177-SE21: https://www.mercadopublico.cl/PurchaseOrder/Modules/PO/DetailsPurchaseOrder.aspx?codigoOC=4690-177-SE21
[3] Contraloría, Informe de Investigación Especial 369/2018: https://www.contraloria.cl/buscadorpdf/auditoria/0c65be127c338367f9916716a2ade356/pdf
[4] Ley Chile, Ley 21.324: https://leychile.cl/navegar?idNorma=1157863
[5] InfoTransparencia, perfil público de Pablo César Opazo Encina: https://www.infotransparencia.cl/AutoridadFuncionario/82480c1dd3990578f1103374d7ff2482

## Decisión editorial (2026-11-30): publicado

InfoProbidad 592981 registra la acción en PASO2INVERSIONES, RUT 76.694.754-9, con «Cantidad / Porcentaje: 100» y «Controlador: NO»; no permite afirmar 100% de participación.
Mercado Público confirma que la OC 4690-177-SE21 fue enviada el 28-04-2021 por la Municipalidad de Maule a proveedor del mismo RUT, por $5.950.000, mediante licitación pública y en estado «Aceptada».
InfoTransparencia registra a Pablo César Opazo Encina como concejal de Maule entre 2015 y 2021, incluyendo la fecha de la orden; no hay evidencia revisada de intervención individual.
La versión corrige esas dos imprecisiones del caso publicado y conserva límites y explicación de compra licitada; publicar como corrección.

PR: https://github.com/rodrigooig/estadoclaro-casos/pull/435
