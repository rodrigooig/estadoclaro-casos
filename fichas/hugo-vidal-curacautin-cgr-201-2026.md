# Hugo Edmundo Vidal Merino — revisión del Informe CGR N° 201/2026 de Curacautín

## Pregunta decisiva

¿El Informe Final de Investigación Especial N° 201/2026 y los datos primarios de patrimonio, Mercado Público y Servel permiten atribuir a Hugo Edmundo Vidal Merino un nexo personal, familiar o de intervención con las contrataciones observadas en Curacautín?

## Hechos verificados

- La Contraloría Regional de La Araucanía, en el Informe Final de Investigación Especial N° 201 (10-07-2026), concluyó que al menos 14 proveedores relacionados por parentesco hasta segundo grado con funcionarios municipales contrataron con Curacautín durante 2024–2025 mediante 78 órdenes, por CLP $758.742.525 (18.576,24 UF según la UF del 10-07-2026). Señaló que ello contravenía el art. 35 quáter de la Ley 19.886 y que el municipio había iniciado un procedimiento disciplinario. La conclusión es municipal y plural; no identifica a Hugo Vidal como decisor, pariente, proveedor ni interviniente.
- El informe también menciona, por separado, a una persona a honorarios que contrató con el municipio mediante una empresa propia; la extracción legible del informe deja vacíos los campos de identificación de proveedor y persona. En el anexo 1, los códigos de las 78 OCs aparecen sin RUT ni razón social en el texto extraíble; el anexo 2 solo expone su encabezado. La OC del caso a honorarios indicada en el cuerpo es 4117-95-SE24, pero el gold y la página individual de Mercado Público no permitieron recuperar su proveedor: consulta web directa al detalle devolvió HTTP 403. No eludí esa restricción.
- InfoProbidad, declaración 1865600 de Hugo Edmundo Vidal Merino, registra al alcalde de Curacautín, fecha 30-09-2026, asunción 06-12-2024 y “No tiene información declarada” en la sección de sociedades. Es una foto declarada en esa fecha; no descarta vínculos de familiares ni acredita quiénes son los proveedores del informe.
- Servel, reporte definitivo de elecciones municipales 2024, registra en la cuenta de Hugo Vidal una factura de Audiosom SpA (RUT 76.478.186-4), factura 595 del 23-10-2024, por CLP $5.000.000 (131,69 UF según el oro para esa fecha), concepto “Servicio cierre de campaña”, categoría servicios prestados para la campaña, con reembolso directo al candidato. La línea no está marcada rechazada y la auditoría global dice “Aprueba”. El oro no la clasifica como `campaign_self_supply`; la DIP de 30-09-2026 tampoco declara esa sociedad.
- El registro agregado `supplier` del oro muestra para el RUT 76.478.186 58 órdenes históricas del Estado y última fecha 29-11-2024, pero no conserva el detalle de órdenes para ese RUT porque no aparece como sociedad declarada. No se pudo determinar si Audiosom está entre los 14 proveedores del informe ni si tuvo la OC 4117-95-SE24.
- El SQL reproducible confirma la declaración, la cuenta Servel, la relación de gastos, el registro agregado de proveedor y que el oro no tiene detalle de la OC individualizada por la CGR. El artefacto tiene corte `2026-11-27T21:06:24+00:00`.

## Explicación legítima más fuerte

La compra de producción de un cierre de campaña a una productora de eventos es un gasto electoral ordinario; Servel registra la cuenta como aprobada y la línea no como rechazada. La declaración patrimonial disponible de Vidal no registra sociedades. La evidencia no conecta Audiosom con los proveedores familiares auditados ni acredita parentesco, propiedad, intervención o beneficio personal del alcalde. El hallazgo de Contraloría concierne a otros funcionarios/proveedores no identificados en el texto extraíble, no a una imputación individual contra Vidal.

## Decisión

**descartada.** El informe de Contraloría acredita un hallazgo municipal material y una contratación específica de una persona no identificada, pero la fuente primaria accesible no permite saber si el proveedor corresponde a Audiosom ni vincular los hechos con Hugo Vidal. La declaración del alcalde y su rendición Servel no aportan ese nexo. Atribuirle los hechos por ser alcalde de la comuna sería una inferencia no sustentada.

## Qué reabriría la pista

- Una copia oficial legible del anexo CGR o del expediente de la OC 4117-95-SE24 que identifique RUT/razón social y la relación familiar o laboral relevante.
- Un acto o informe oficial del procedimiento disciplinario que individualice al funcionario, proveedor y participación de Hugo Vidal.
- Una fuente primaria que establezca que Audiosom o su titular era pariente del alcalde o uno de los proveedores auditados durante las fechas pertinentes.

## Fuentes primarias y reproducción

- Contraloría, Informe Final de Investigación Especial N° 201/2026 (PDF): https://www.contraloria.cl/SicaProd/SICAv3-BIFAPortalCGR/servletfichainformegoogle?docIdcm=3a46ec17bc1e43d349e71a0431819e1e&pdf=1
- Ficha del informe CGR: https://www.contraloria.cl/buscadorpdf/auditoria/3a46ec17bc1e43d349e71a0431819e1e/html
- InfoProbidad, declaración 1865600: https://www.infoprobidad.cl/Declaracion/Declaracion?ID=1865600
- Servel, reporte definitivo municipal 2024 (hoja `INGRESOS Y GASTOS`, hoja `FORMULARIO AUXILIAR 107`, y hoja `Resultado Auditoria Cuentas`): https://www-doc.servel.cl/2025/08/Reporte_Ingresos_Gastos_Definitivas2024.xlsx
- Mercado Público, detalle de la OC 4117-95-SE24: https://www.mercadopublico.cl/PurchaseOrder/Modules/PO/DetailsPurchaseOrder.aspx?codigoOC=4117-95-SE24 (consulta directa, HTTP 403; no se eludió el bloqueo).
- Oro consultado solo con `ec-gold-sql`; consulta reproducible: `consultas/hugo-vidal-curacautin-cgr-201-2026-1.sql`.
