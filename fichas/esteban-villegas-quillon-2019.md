# Esteban Villegas Aguilera: compra municipal de 2019

**Estado:** descartada · 2026-12-23

## Pregunta decisiva
¿La sociedad declarada por el concejal recibió compras de su municipalidad durante el cargo y hay un patrón material o un expediente que convierta la señal en un caso para auditoría?

## Hechos y fuentes
- [InfoProbidad, declaración de 5 de enero de 2017](https://www.infoprobidad.cl/Declaracion/Declaracion?ID=5737): Esteban Bernardo Villegas Aguilera declara ser concejal de Quillón desde el 6 de diciembre de 2016 y declara derechos en Esteban Villegas y Cía. Ltda., RUT 76.081.485-7. El campo «Cantidad / Porcentaje» dice 95 y marca que no es controlador; no se interpreta el campo ambiguo como porcentaje inequívoco.
- [Mercado Público, OC 5041-22-MC19](https://www.mercadopublico.cl/PurchaseOrder/Modules/PO/DetailsPurchaseOrder.aspx?codigoOC=5041-22-MC19): enviada el 1 de marzo de 2019 a proveedor RUT 76.081.485-7, por $111.100 de esa fecha (4,03 UF según oro), para válvulas y otros insumos. El comprador es la Ilustre Municipalidad de Quillón, RUT 69.141.400-0, unidad DOM; la fuente señala adquisición de hasta 10 UTM con tres cotizaciones. El oro la etiqueta como departamento de salud y `same_institution` NULL: la ficha primaria identifica al comprador, y no debe asumirse que NULL significa otro organismo. Enviada no equivale a pagada ni demuestra su participación en la decisión.
- [Mercado Público, OC 555028-15-SE17](http://www.mercadopublico.cl/PurchaseOrder/Modules/PO/DetailsPurchaseOrder.aspx?codigoOC=555028-15-SE17): la Gobernación Provincial de Ñuble, otro organismo, envió al mismo RUT una OC de materiales el 20 de abril de 2017 por $297.250 (11,21 UF), bajo el mismo tipo de compra. No se documentó facultad fiscalizadora del concejal sobre esa gobernación.
- [Municipalidad, compra de febrero de 2015](https://quillon.cl/transparencia_municipal/municipalidad/orden_de_compra/2015/feb/Otras%20compras%20y%20Adquisiciones%20feb%202015.htm): la empresa ya era proveedora municipal antes de la asunción declarada en 2016. Es contexto, no demuestra regularidad ni explica por sí sola la orden posterior.
- Libro definitivo Servel 2024, hojas `INGRESOS Y GASTOS` y `Resultado Auditoria Cuentas`: la búsqueda del nombre completo muestra una rendición aprobada con observaciones; sus líneas de gasto visibles no registran como proveedor ese RUT. El mismo RUT aparece para una candidatura distinta y no se atribuye a Villegas. Búsqueda también en CSV 2025 sin atribuir homónimos.

## Refutación, límites y decisión
La explicación legítima más fuerte es una compra menor de una ferretería que ya vendía al municipio antes de la asunción. La propia orden contempla tres cotizaciones, pero no se verificaron los antecedentes ni su cumplimiento; tampoco hay evidencia de intervención personal. La consulta de todas las OC del RUT en el oro identificó una sola municipal posterior a la asunción declarada, por 4,03 UF; las anteriores son contexto, no patrón posterior. Hay nexo institucional, pero una única orden de baja cuantía, sin expediente o patrón material adicional, no supera el estándar editorial. La orden de la gobernación es externa a la municipalidad. No se afirma legalidad ni irregularidad.

**Reabrir:** órdenes municipales adicionales durante el cargo, expediente primario que documente intervención concreta, o patrón material comprobado. El oro no garantiza cobertura universal; revisar otros registros si surgen.

## Reproducibilidad
`ec-gold-sql consultas/esteban-villegas-quillon-2019-1.sql` · oro `meta.build_date=2026-12-22T16:39:21+00:00`. El listado completo de órdenes por RUT evita depender de la etiqueta de institución y distingue período anterior y posterior. La afiliación declarada es una foto, no prueba de participación ininterrumpida.
