# Naslo Alberto Bravo Pérez — BRAVOS SpA y compras públicas (2025–2026)

## Pregunta decisiva
¿La participación que Naslo Alberto Bravo Pérez declaró en BRAVOS SpA y las ventas de esa sociedad al Estado entre abril de 2025 y noviembre de 2026 plantean una pregunta verificable sobre su función de jefe de Finanzas y Presupuesto del Poder Judicial, o son compras de distintos organismos sin un nexo funcional documentado?

## Identidad y cargo
- InfoProbidad identifica a **NASLO ALBERTO BRAVO PÉREZ** en la declaración 5125222, presentada el 30-09-2026: jefe de Sección Finanzas y Presupuesto del Poder Judicial, asumido el 01-01-2021.[1]
- La entidad societaria se identifica por RUT, no por similitud nominal: **BRAVOS SpA**, RUT **76.958.669-5** (oro: cuerpo 76958669; Mercado Público publica el DV 5).[1][2]

## Hechos comprobados
- La declaración primaria consigna en BRAVOS SpA «ACCION», cantidad 100, valor libro CLP $40.000.000, adquisición 21-12-2018 y «Tiene Calidad de Controlador: false». No presenta un porcentaje de participación; no se interpreta la cantidad 100 como 100%.[1]
- Mercado Público confirma en la OC **1426050-29-SE25**, de 23-12-2025, que BRAVOS SpA, RUT 76.958.669-5, vendió al Instituto Nacional de la Juventud por CLP $16.422.000 en una orden proveniente de licitación pública. La ficha enumera una mesa modular y una cámara fotográfica, entre otros productos.[2]
- Una segunda ficha primaria, la OC **838106-49-AG26** (25-11-2026), identifica al mismo RUT como proveedor de Zona Bienestar «Valdivia» del Ejército; fue aceptada y contiene textiles y ropa de cama.[3]
- Medición del oro al corte `meta.build_date=2026-11-27T21:06:24+00:00`: 116 órdenes atribuibles al proveedor en la ventana de suministro, entre 01-04-2025 y 25-11-2026; CLP **$151.514.421** nominales (**3.797,20 UF** sumando la UF de cada orden), 21 compradores, 65 órdenes Compra Ágil, 12 marcadas de trato directo y cero con `same_institution=true` en el agregado. El campo individual `same_institution=NULL` significa «no se pudo determinar», no «comprador distinto». Consulta reproducible `consultas/naslo-bravo-bravos-spa-poder-judicial-20261129-1.sql`; detalle de órdenes en `-2.sql`.
- La búsqueda de la persona enlazada en `campaign` del oro no devuelve campañas. Es un negativo limitado a ese cruce y corte; no prueba ausencia de cualquier candidatura o actividad electoral. Consulta `consultas/naslo-bravo-bravos-spa-poder-judicial-20261129-3.sql`.

## Explicación legítima más fuerte y límites
Las primarias revisadas describen ventas comerciales de bienes y suministros a distintos compradores —INJUV, una unidad de bienestar del Ejército, y en otras órdenes municipalidades y servicios—, no una compra identificada del Poder Judicial. El primer ejemplo deriva de licitación pública; el segundo es una adquisición aceptada de productos textiles. Que el cargo incluya Finanzas y Presupuesto justifica preguntar por competencia concreta, pero por sí solo no demuestra que Bravo intervenga en las compras, gestione proveedores, reciba un beneficio particular ni tenga atribución sobre los compradores externos. La declaración registra que no se declara controlador; no proporciona porcentaje.

La cifra del oro es la suma de las órdenes únicas que el modelo atribuye a la ventana declarada, no ingreso personal ni monto pagado al funcionario. La capa de órdenes limita el cruce a proveedores presentes en declaraciones y sus reglas temporales; no acredita intervención individual, pagos finales, vínculos societarios adicionales ni ilegalidad. El artículo 4 no se usa como conclusión jurídica.

## Decisión
`descartada`. Aunque identidad por RUT, participación declarada y compras públicas de escala acumulada están verificadas, no hay orden al Poder Judicial identificada (`n_same_institution=0`) ni documento primario que conecte a Bravo con una decisión, evaluación, presupuesto o intervención específica en las compras a los otros 21 organismos. La diversidad de bienes y compradores y las rutas de contratación observadas son compatibles con actividad comercial ordinaria. No se afirma que la oportunidad de conflicto sea imposible; el expediente no sustenta ahora una historia editorial justa y material sobre una autoridad concreta.

Reabrir solo ante una compra del Poder Judicial o entidad relacionada durante su cargo, un expediente/acta que documente su intervención o competencia en la compra, una anomalía de selección acreditada en fuente primaria, o evidencia nueva que cambie la participación societaria declarada. Una fila con `same_institution=NULL` no bastaría por sí sola.

## Consultas reproducibles
- `consultas/naslo-bravo-bravos-spa-poder-judicial-20261129-1.sql`: declaración vigente por nombre + RUT, participación y agregado de órdenes.
- `consultas/naslo-bravo-bravos-spa-poder-judicial-20261129-2.sql`: órdenes únicas, comprador, estado, ruta, importe y `same_institution`.
- `consultas/naslo-bravo-bravos-spa-poder-judicial-20261129-3.sql`: cruce a campañas Servel del oro.

## Sources

[1] https://www.infoprobidad.cl/Declaracion/BuscarDeclaracion?declaracion=ce4e17c9e9d807e0b54f9d518f39a14d — InfoProbidad, declaración completa 5125222.
    > "Cargo o función | Jefe Seccion Finanzas Y Presupuesto"
    > "Asume el cargo: 01-01-2021"
    > "Nombre o Razón Social | bravos spa"
    > "R.U.T. | 76.958.669-5"
    > "Cantidad / Porcentaje | 100"
    > "Valor Corriente en plazo o Valor Libro | 40.000.000"
    > "Tiene Calidad de Controlador | false"
[2] https://www.mercadopublico.cl/PurchaseOrder/Modules/PO/DetailsPurchaseOrder.aspx?codigoOC=1426050-29-SE25 — Mercado Público, OC 1426050-29-SE25.
    > "INSTITUTO NACIONAL DE LA JUVENTUD"
    > "BRAVOS SPA"
    > "R.U.T. | 76.958.669-5"
    > "Proveniente de licitación pública"
[3] https://www.mercadopublico.cl/PurchaseOrder/Modules/PO/DetailsPurchaseOrder.aspx?codigoOC=838106-49-AG26 — Mercado Público, OC 838106-49-AG26.
    > "Zona Bienestar \"Valdivia\" Bienestar Social"
    > "BRAVOS SPA"
    > "R.U.T. | 76.958.669-5"
    > "Estado de la Orden de Compra | Aceptada"
    > "Fecha de Envío | 25-11-2026"
