# José Francisco Ricaurte Mendoza — órdenes de salud del Hospital de Castro

- **ID:** `jose-francisco-ricaurte-chiloe-oc-urgencias-2022`
- **Categoría:** compras/relaciones con el Estado; patrimonio e intereses
- **Estado:** descartada
- **Corrida:** `20261129T100945Z`
- **Corte del oro:** `meta.build_date = 2026-11-27T21:06:24+00:00`
- **Selección:** consulta propia en `declared_supply_order`, filtrando coincidencia de sociedad declarada con comprador, misma institución y nexo `article_4_stake`; nombre comprobado contra INDICE.md antes de profundizar.

## Pregunta decisiva

¿Hay evidencia primaria de que José Francisco Ricaurte Mendoza ejercía una función pertinente en el Hospital/Servicio de Salud Chiloé cuando su sociedad recibió órdenes de compra de ese mismo comprador en 2022, y de una pregunta concreta de auditoría que no se resuelva por la prestación ordinaria de servicios médicos a pacientes?

## Hechos verificados

1. La declaración InfoProbidad 643373 es una actualización periódica presentada el 19-03-2021. Identifica a José Francisco Ricaurte Mendoza como médico cirujano del Servicio de Salud Chiloé; consigna fecha de asunción 24-03-2020. Declara un derecho en RICAURTE Y RICAURTE LIMITADA, RUT 76.243.202-1, «Cantidad / Porcentaje: 75», adquisición 25-09-2012, giro «SERVICIOS MEDICOS» y «Tiene Calidad de Controlador: NO». Es un dato declarado, no una verificación registral de titularidad actual.
2. InfoProbidad muestra tres declaraciones de esa persona para el mismo organismo (05-03-2019, 29-04-2020 y 19-03-2021); la ficha 643373 es la última que aparece en la página consultada.
3. El oro arroja cinco OCs del Hospital de Castro al RUT exacto de la sociedad, entre el 27-04 y 28-10-2022, todas con la glosa de procedimiento de emergencia/urgencia: 1514-1530-SE22, 1514-1761-SE22, 1514-2336-SE22, 1514-3173-SE22 y 1514-3995-SE22. Suman CLP $5.263.480 (157,31 UF según el oro al envío). Dos constan «Recepción Conforme», por CLP $1.725.000 (53,45 UF); tres están «Enviada a proveedor», por CLP $3.538.480 (103,86 UF). La fuente primaria de Mercado Público identifica en las fichas el proveedor como sociedad de servicios Ricaurte y Ricaurte Ltda., RUT 76.243.202-1, y los servicios como prestaciones quirúrgicas/endoscópicas para pacientes identificados parcialmente.
4. Las cinco fechas caen después del 19-03-2022, cierre de la ventana que el oro asigna a la declaración 643373 (`closed_by = validity`). La métrica las clasifica `after_1y`, no `during`. Esto significa «el oro no puede atribuirlas a la ventana acreditada por esa declaración»; no prueba por sí mismo que la persona hubiera cesado en el empleo.
5. El Ministerio de Salud informó el 24-02-2022 que la directora del Hospital de Castro era Lorena Mora y el subdirector médico Julio Morales. Esa fuente no determina si Ricaurte continuó como médico funcionario, qué cargo ejercía en las fechas de las OCs ni si intervino en ellas.

## Explicación legítima más fuerte y límites

Las fichas describen cirugía/endoscopía y procedimientos de pacientes, prestados por un proveedor de servicios médicos; una justificación legítima plausible es la adquisición de atención médica específica ante urgencias/necesidades de pacientes. El modo de compra visible se etiqueta «Emergencia, urgencia o imprevisto», pero las fichas consultadas no muestran la resolución ni su fundamento. En algunas órdenes el detalle atribuye el procedimiento a médicos distintos de Ricaurte. No se acredita pago en las tres que siguen «Enviada a proveedor».

La coincidencia institucional y el 75% declarado justifican el cribado, pero la declaración más reciente antecede a las compras por más de un año y las fuentes primarias revisadas no fijan la continuidad de su función clínica/administrativa ni intervención, selección, autorización o prestación personal. El monto agregado no subsana esa carencia temporal; tampoco basta para afirmar una irregularidad.

## Decisión

**Descartada.** No pasa el umbral para un documento que afirme una coincidencia funcional durante el ejercicio: el oro sitúa todas las OCs fuera de la ventana acreditada y no se encontró fuente primaria que demuestre que Ricaurte seguía ejerciendo una función pertinente en las fechas de compra o que intervino. Lo comprobado sigue siendo una pista verificable, no una conclusión de conflicto o infracción.

**Reabrir** con una resolución/nombramiento o registro oficial que documente su empleo y funciones en el Hospital/Servicio de Salud durante abril–octubre de 2022, o con expediente primario de cualquiera de las OCs que acredite una intervención, autorización, selección o prestación personal atribuible a él. También reabrir si se localiza una declaración vigente que cubra esas fechas.

## Consulta reproducible

`consultas/jose-francisco-ricaurte-chiloe-oc-urgencias-2022-1.sql` devuelve las cinco filas; los campos de fecha/ventana distinguen `after_1y` de `during`.

## Fuentes

1. InfoProbidad, declaración completa ID 643373 (persona, organismo, fecha, 75%, RUT y controlador): https://www.infoprobidad.cl/Declaracion/Declaracion?ID=643373
2. Mercado Público, OC 1514-1530-SE22, CLP $600.000, recepción conforme, 27-04-2022, cirugía adulto: http://www.mercadopublico.cl/PurchaseOrder/Modules/PO/DetailsPurchaseOrder.aspx?codigoOC=1514-1530-SE22
3. Mercado Público, OC 1514-1761-SE22, CLP $1.125.000, recepción conforme, 09-05-2022, cirugía adulto: http://www.mercadopublico.cl/PurchaseOrder/Modules/PO/DetailsPurchaseOrder.aspx?codigoOC=1514-1761-SE22
4. Mercado Público, OC 1514-2336-SE22, CLP $338.480, enviada a proveedor, 15-06-2022: http://www.mercadopublico.cl/PurchaseOrder/Modules/PO/DetailsPurchaseOrder.aspx?codigoOC=1514-2336-SE22
5. Mercado Público, OC 1514-3173-SE22, CLP $1.600.000, enviada a proveedor, 31-08-2022: http://www.mercadopublico.cl/PurchaseOrder/Modules/PO/DetailsPurchaseOrder.aspx?codigoOC=1514-3173-SE22
6. Mercado Público, OC 1514-3995-SE22, CLP $1.600.000, enviada a proveedor, 28-10-2022: http://www.mercadopublico.cl/PurchaseOrder/Modules/PO/DetailsPurchaseOrder.aspx?codigoOC=1514-3995-SE22
7. Ministerio de Salud, nota del 24-02-2022 sobre visita al Hospital de Castro: https://www.minsal.cl/subsecretario-de-redes-asistenciales-realizo-visita-a-unidad-de-pacientes-criticos-del-hospital-de-castro/
8. InfoProbidad, declaración y listado de otras declaraciones del organismo: mismo URL [1].
