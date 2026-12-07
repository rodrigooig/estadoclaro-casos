# Miriam Pilar Werner Sánchez — Sotavento y compras públicas

## Pregunta decisiva
¿Hay evidencia de que la abogada asistente de fiscal intervino, por su cargo, en compras a la sociedad que declaró, o de un vínculo funcional concreto con los compradores?

## Hechos y fuentes
- [DIP de 17-03-2025](https://www.infoprobidad.cl/Declaracion/Declaracion?ID=1369152): Miriam Pilar Werner Sánchez declara cargo de abogada asistente de fiscal del Ministerio Público, comuna Ancud, con asunción 04-02-2008. Declara ACCION en Sotavento Limitada, RUT 76.843.469-7, 85 en el campo «Cantidad / Porcentaje», calidad de controlador false; el campo no permite interpretar por sí solo 85 como porcentaje. Valor declarado 30.000.000 sin moneda en el campo de la fuente, no atribuir moneda por el oro.
- [OC 2308-41-SE25](https://www.mercadopublico.cl/PurchaseOrder/Modules/PO/DetailsPurchaseOrder.aspx?codigoOC=2308-41-SE25): Osorno, 29-05-2025, aceptada, $20.302.500 (518,13 UF), licitación pública 2308-48-LE25; desmalezadoras y equipamiento. Proveedor Comercial Sotavento Ltda., mismo RUT 76.843.469-7.
- [OC 2308-54-SE25](https://www.mercadopublico.cl/PurchaseOrder/Modules/PO/DetailsPurchaseOrder.aspx?codigoOC=2308-54-SE25): Osorno, 25-06-2025, aceptada, $17.312.002 (441,03 UF), licitación pública 2308-51-R125; maquinaria para áreas verdes; mismo proveedor por RUT. Las dos órdenes suman $37.614.502 (959,16 UF sumadas por fecha), no prueban pago.
- Oro `meta.build_date=2026-12-04T19:31:03+00:00`: consulta reproducible `consultas/miriam-pilar-werner-sotavento-20261207-1.sql` devuelve 19 códigos únicos no excluidos, $60.350.319 (1.602,85 UF sumadas por fecha), 13 compradores; ninguna marcada misma institución y dos indeterminadas. Es agregado de órdenes, no pago ni titularidad societaria al día de cada operación. En Ancud hay tres órdenes de 2020 por $4.334.077 (150,08 UF), todas asociadas a licitación pública en el oro; la municipalidad no es el Ministerio Público.

## Explicación legítima y límites
Venta ordinaria de maquinaria relacionada con el giro declarado, mediante licitaciones de municipios distintos del empleador. Se consultaron los detalles primarios de las dos órdenes mayores y la declaración, búsqueda web por nombre completo y razón social y comprador; no se halló expediente que acredite intervención individual, nexo con decisiones de compra ni causa concreta. La función de asistente no prueba intervención. La coincidencia territorial entre Ancud y fiscalía no basta. Las dos órdenes con `same_institution` nulo no se convierten en negativas: sus compradores según el oro son otros organismos, pero el puente no determinó equivalencia. No se atribuye conflicto o infracción.

## Decisión
**descartada**: aunque hay un patrón de compras, no se estableció un nexo funcional concreto o intervención individual; contratación a terceros explicable comercialmente. Reabrir con acto oficial o expediente que pruebe su intervención en una compra, una causa concreta relativa al proveedor o un vínculo funcional documentado con el comprador, o compras materiales del propio Ministerio Público verificadas en primarias.
