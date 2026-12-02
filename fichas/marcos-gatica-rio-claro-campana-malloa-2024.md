# Marcos José Gatica Emparanza — gasto electoral a sociedad declarada y ventas a otra municipalidad

- ID: `marcos-gatica-rio-claro-campana-malloa-2024`
- Estado: descartada
- Pregunta decisiva: ¿el gasto de campaña a RÍO CLARO Y COMPAÑÍA LIMITADA, donde Gatica declaró «22,5» en «Cantidad / Porcentaje» (sin unidad expresada), junto con compras públicas de esa radio, documenta un nexo funcional con su posterior cargo de concejal de Rengo?

## Hechos comprobados

- InfoProbidad identifica a Marcos José Gatica Emparanza como candidato a concejal 2024 por Rengo y registra «Cantidad / Porcentaje: 22,5» bajo «ACCION» en RÍO CLARO Y COMPAÑÍA LIMITADA, RUT 79.795.080-7; no reinterpretamos el campo como porcentaje y el mismo registro dice «Tiene Calidad de Controlador: false». Declaración de 29-07-2024, fuente primaria: https://www.infoprobidad.cl/Declaracion/Declaracion?ID=1267036.
- El reporte definitivo Servel 2024 registra el 10-09-2024 una factura 3636 de RIO CLARO Y CIA LTDA (RUT 79.795.080-7) a la campaña de Gatica, por CLP $738.990 (19,46 UF), bajo «Propaganda en radioemisoras», con modalidad «Reembolso directo al candidato». El formulario auxiliar 107 expresa «Reembolso hacia el mismo candidato». La auditoría de la cuenta de la candidatura figura «Aprueba». La modalidad de reembolso describe el registro/solicitud y no demuestra por sí sola que Servel lo haya pagado. Fuente primaria Servel: https://www-doc.servel.cl/2025/08/Reporte_Ingresos_Gastos_Definitivas2024.xlsx; conversión UF según el oro.
- El municipio de Rengo informó que Gatica tomó posesión como concejal del período 2024–2028 el 06-12-2024: https://municipalidadrengo.cl/actualidad/enrique-del-barrio-asume-como-nuevo-alcalde-de-rengo.
- Mercado Público registra dos órdenes de 2024 al mismo RUT, ambas de la Municipalidad de Malloa, no de Rengo: 3634-70-SE24 (14-02-2024, CLP $238.000, 6,48 UF, «Contr. publicidad radial proyecto actividades cult») y 3634-426-AG24 (10-09-2024, CLP $297.500, 7,86 UF, «Publicidad radial proyecto cultura 8% FNDR»). Las fichas identifican comprador, proveedor, RUT y servicio. Fuentes primarias:
  - https://www.mercadopublico.cl/PurchaseOrder/Modules/PO/DetailsPurchaseOrder.aspx?codigoOC=3634-70-SE24
  - https://www.mercadopublico.cl/PurchaseOrder/Modules/PO/DetailsPurchaseOrder.aspx?codigoOC=3634-426-AG24
- El oro (corte `meta.build_date = 2026-11-27T21:06:24+00:00`) enlaza la factura electoral, la sociedad y los dos datos de OC. En la tabla `purchase_order`, con `supplier_rut = '79795080'`, no aparecen órdenes desde el inicio del período municipal, 06-12-2024, hasta el corte. Esto es un negativo limitado al universo y al corte del oro.

## Explicación legítima más fuerte

La publicidad radial es la actividad comercial declarada de la sociedad y coincide con el servicio descrito tanto en la factura electoral como en las órdenes de Malloa. En la DIP, el campo «Cantidad / Porcentaje» registra 22,5 en «ACCION», sin especificar unidad, y la marca como no controladora; no afirmamos un porcentaje. Las dos compras municipales comprobadas son de Malloa, no del municipio donde fue electo; son anteriores a la asunción del 06-12-2024. Servel aprobó la cuenta globalmente y ninguna de estas fuentes acredita pago efectivo del reembolso, intervención de Gatica en compras públicas ni anomalía en las adquisiciones de Malloa.

## Decisión

**Descartada.** La coincidencia societaria y el gasto de campaña son reales y se comprobaron en primarias, pero la cifra de campaña es acotada (19,46 UF), la cuenta fue aprobada, las órdenes estatales comprobadas son de otra municipalidad y anteriores a la asunción; no se halló compra a Rengo después de asumir ni evidencia de intervención. Falla el umbral de interés público/nexo funcional necesario para un caso editorial; no se afirma conflicto ni conducta irregular.

Reabrir solo ante una observación específica de Servel o comprobante que cambie la lectura del gasto/reembolso, una contratación de Rengo a ese RUT durante su período, o documento primario que pruebe intervención personal o un beneficio funcional distinto.

## Consultas reproducibles

- `consultas/marcos-gatica-rio-claro-campana-malloa-2024-1.sql`
- Registro de las dos OCs y los montos de compra en sus fichas originales de Mercado Público, arriba.
- El Servel se descargó del XLSX definitivo oficial y se convirtió por hojas con `xlsx2csv -a`; los extractos pertinentes están bajo `tmp/runs/20261202T024230Z/candidato-gatica/`.
