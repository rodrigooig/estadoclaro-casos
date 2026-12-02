# Pedro Enrique García Muñoz — sociedad declarada y compras del Poder Judicial

**Decisión: descartada.** No hay base para un caso editorial: de 207 órdenes atribuidas a la sociedad en las ventanas que el oro asocia a la declaración, el único registro con `same_institution = true` es una compra ágil aceptada por CLP $22.610 (0,78 UF), para 10 cajas de mascarillas, con tres cotizaciones indicadas. No aparece evidencia de intervención personal. El gran total corresponde a ventas a múltiples compradores, en su mayoría ajenos al Poder Judicial.

## Pregunta decisiva

¿Las ventas de Comercializadora e Importadora Gebrax Ltda. (RUT 76.078.271-8) al Poder Judicial fueron suficientemente materiales o documentan una intervención/beneficio funcional del declarante como para justificar una investigación editorial?

## Hechos verificados

1. InfoProbidad identifica a **Pedro Enrique García Muñoz** en la declaración 5113707 del 30-03-2026, presentada por Poder Judicial. El registro consigna cargo o función «Presidente», asunción 01-01-2025 y actividad laboral «Juez». En la sección de sociedades, declara a **COMERCIALIZADORA E IMPORTADORA GEBRAX LTDA**, RUT **76.078.271-8**, título «OTRO», cantidad 30, adquisición 22-06-2011, valor declarado CLP $3.000.000 y «Tiene Calidad de Controlador: false». El oro incluye la misma sociedad/RUT también en declaraciones previas, con 25 o 30 como cantidad, no porcentaje.
   - Fuente primaria: InfoProbidad, declaración completa 5113707: https://www.infoprobidad.cl/Declaracion/Declaracion?ID=5113707

2. El corte del oro es **2026-11-27T21:06:24+00:00**. El registro agregado de `declared_supply` atribuye a esa persona y RUT 207 órdenes `during`, 173 `after`, una excluida, 34 compradores, una coincidencia institucional, 112 órdenes directas y 43 ágiles; suma CLP $847.697.073 (23.314,43 UF al valor de cada orden en su fecha) en las ventanas atribuidas. Es una medida del volumen de órdenes vinculadas al proveedor y a las ventanas del modelo, **no** un beneficio personal ni un monto del Poder Judicial.
   - Consulta reproducible: `consultas/pedro-garcia-gebrx-20261202-1.sql`.

3. La única orden marcada `same_institution = true` es la **766180-27-AG20**, enviada 02-12-2020 y aceptada, CLP $22.610 (0,78 UF), compra ágil. Mercado Público identifica al comprador como Tribunal de Juicio Oral en lo Penal de Colina, al proveedor como Gebrax, RUT 76.078.271-8, y describe 10 cajas de mascarillas desechables. La página registra tres cotizantes y una invitación a cotizar 766180-29-COT20. Es el mismo RUT declarado; la página no identifica intervención de García Muñoz.
   - Fuente primaria, detalle oficial: http://www.mercadopublico.cl/PurchaseOrder/Modules/PO/DetailsPurchaseOrder.aspx?codigoOC=766180-27-AG20
   - El oro une esta orden a más de una ventana declarativa en sus filas de detalle; para el conteo de órdenes únicas, se cuenta una sola OC.

4. La identidad pública del cargo requiere cautela: InfoProbidad muestra «Presidente» en 2026, mientras la noticia institucional del Poder Judicial del 01-12-2025 informa que Silvana Donoso asumiría la presidencia de la Corte de Apelaciones de Valparaíso durante 2026 y ubica a Pedro García Muñoz como ministro de su segunda sala. Una noticia del Poder Judicial señala que García juró como ministro titular de esa Corte en septiembre de 2025. No usé el rótulo aislado de InfoProbidad para atribuirle presidencia en fechas de compras.
   - Fuente primaria: https://www.pjud.cl/prensa-y-comunicaciones/noticias-del-poder-judicial/137130
   - Fuente primaria: https://www.pjud.cl/prensa-y-comunicaciones/noticias-del-poder-judicial/132585

## Explicación legítima más fuerte y evaluación

Gebrax vende productos a distintos organismos públicos; una compra de mascarillas para un tribunal durante 2020 es compatible con un abastecimiento ordinario. La propia OC dice compra ágil y consigna tres cotizaciones. Además, la sociedad fue declarada como participación no controladora, adquirida en 2011. Que el proveedor tenga ventas por CLP $847,7 millones a 34 compradores no prueba que el declarante decidiera esas compras ni que recibiera un beneficio personal. La única OC identificada con su organismo suma CLP $22.610 y no documenta una intervención suya.

La fuente primaria refuta una lectura de posible materialidad institucional: el monto concreto es de minimis y no hay repetición de compras del mismo órgano en la serie enlazada. Lo débil de una historia sería equiparar el volumen nacional de ventas de la sociedad con beneficio personal del titular de una participación no controladora.

## Decisión y qué la reabriría

**Descartada** por falta de nexo funcional documentado y de materialidad institucional. Reabrir solo ante evidencia primaria que vincule a García Muñoz con la decisión, evaluación, autorización o recepción de la OC; o ante un conjunto nuevo de compras del Poder Judicial con materialidad sustancial, verificado en sus registros oficiales. No inferir conducta indebida de los datos actuales.

## Consultas y límites

- SQL ejecutado sobre `gold.duckdb` únicamente mediante `ec-gold-sql`; sin API pública del oro.
- Se abrió la declaración primaria y el detalle oficial de la única OC del propio organismo. No se revisaron todos los 207 expedientes de compra porque, tras aislar la única coincidencia institucional de cuantía mínima, no alteraban la pregunta de materialidad/nexo funcional.
- No se investigaron campañas electorales: la pista trata de un juez, y el hecho central es contratación pública societaria.
