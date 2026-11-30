# Luis Arturo Squella y ventas de Inversiones Maiten Alto SpA — descarte

## Pregunta decisiva
¿La participación indirecta declarada por Luis Arturo Squella Ovalle en Inversiones Maiten Alto SpA, proveedora estatal, acredita una relación material con decisiones públicas atribuibles a él, que amerite revisión por un/a investigador/a o auditor/a?

## Hechos comprobados y límites

- **Identidad y cargo declarado.** InfoProbidad muestra a LUIS ARTURO SQUELLA OVALLE, organismo Partido Republicano de Chile, como «Miembro Órgano Ejecutivo»; la ficha abierta corresponde a declaración inicial de 17-04-2022 y consigna asunción 15-03-2022. URL: https://www.infoprobidad.cl/Declaracion/BuscarDeclaracion?declaracion=b284e762505d9b378aca8158bb3cabff
- **Pista en el oro (no sustituye fuente primaria).** `declaration.source_id=1413111`, fecha 29-03-2025, registra en `company_nested` una participación declarada de cantidad 30 —sin reinterpretar como porcentaje— en INVERSIONES MAITEN ALTO SPA, dentro de ASESORIAS E INVERSIONES HUINGANAL SPA (cantidad declarada 40, controladora). El `supplier_rut` del cruce es 76.924.136, consistente con el cuerpo del RUT que publica Mercado Público como 76.924.136-1. No se consiguió abrir en esta corrida la declaración primaria específica 1413111; por ello estos campos se tratan como una semilla del oro, no como hecho primario verificado.
- **Órdenes primarias.** Mercado Público publica tres órdenes a INVERSIONES MAITEN ALTO SPA, proveedor «Mercado Mayor», RUT 76.924.136-1, en estados «Recepción Conforme»: 1388961-98-AG25, 02-05-2025, $142.800; 1382-468-AG25, 04-06-2025, $2.082.500; 2273-778-AG25, 19-08-2025, $89.250. Suman CLP $2.314.550 (59,05 UF, valor de UF de cada fecha); son tres compradores distintos. En las dos primeras la ficha indica Compra Ágil/adquisición igual o inferior a 30 UTM; la de Consultorio Miraflores es por 100 andadores plegables. La orden de La Pintana es por un espejo panorámico; la otra, de la asociación municipal, por dos espejos convexos.
- URLs de las tres primarias:
  - https://www.mercadopublico.cl/PurchaseOrder/Modules/PO/DetailsPurchaseOrder.aspx?codigoOC=1388961-98-AG25
  - https://www.mercadopublico.cl/PurchaseOrder/Modules/PO/DetailsPurchaseOrder.aspx?codigoOC=1382-468-AG25
  - https://www.mercadopublico.cl/PurchaseOrder/Modules/PO/DetailsPurchaseOrder.aspx?codigoOC=2273-778-AG25
- **Cargo y tiempo.** El Senado describe a Squella como presidente del Partido Republicano desde febrero de 2023 y senador por Valparaíso para el período 2026–2034. Las órdenes son de 2025, antes de asumir como senador. BCN también registra presidencia partidaria desde 2023. URLs: https://www.senado.cl/senadoras-y-senadores/listado-de-senadoras-y-senadores/arturo-squella-ovalle-sen ; https://www.bcn.cl/historiapolitica/resenas_parlamentarias/wiki/Arturo_Squella_Ovalle
- **Servel.** El oro contiene una cuenta de Squella como candidato a senador 2025, «aprueba con observaciones», elegido, con gasto total CLP $318.514.010 y cero líneas `campaign_self_supply`; esto no acredita la auditoría por factura. Fuente pública de la cuenta reportada en el oro: https://www-doc.servel.cl/2026/09/Reporte%20Ingresos%20y%20Gastos%20Electorales%202025%20-%20Definitivas%20Presidenciales%20y%20Parlamentarias.xlsx
- **Oro.** `company_nested_supply` suma para la pista 3 órdenes dentro del período declarado, 3 compradores, CLP $2.314.550 y cero órdenes al organismo que figura en la declaración; `same_institution` = 0. Corte: `meta.build_date=2026-11-27T21:06:24+00:00`. SQL reproducible: `consultas/luis-arturo-squella-maiten-alto-2025-1.sql`.

## Explicación legítima más fuerte
Las primarias describen ventas ordinarias de bienes de seguridad y equipamiento médico, por montos modestos, a tres compradores no relacionados con el órgano partidario declarado. La compra mayor es una Compra Ágil para 100 andadores. No hay en las fuentes revisadas evidencia de intervención de Squella, beneficio individual, contratación por su organismo, ni relación funcional entre sus tareas partidarias/parlamentarias y esas compras.

## Decisión
**Descartada.** Aun tomando el cruce del oro como una pista correcta, falla la relevancia funcional: participación indirecta de cantidad declarada 30 (sin unidad porcentual inferida), tres compras ordinarias de baja cuantía a compradores distintos y ninguna a su institución. La declaración primaria específica de 2025 no quedó reabierta, pero incluso una confirmación no resolvería la ausencia de nexo funcional o materialidad.

Reabrir únicamente si aparece documentación primaria de intervención, influencia o beneficio personal atribuible a Squella, vínculo de decisión entre su cargo público y alguna compra, contrato material adicional, o evidencia de que la atribución societaria del oro está incompleta o errada de modo que cambie la evaluación.
