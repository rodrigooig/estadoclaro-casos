# Evelyn Mora Gallegos — Coffe Break SR y municipios compradores

**Estado: descartada.** Investigación 2026-12-11. Oro con corte 2026-12-08T21:18:57+00:00.

## Pregunta decisiva
¿Las compras municipales a una sociedad declarada por la concejala de Padre Las Casas tienen vínculo concreto con su función o su intervención en la contratación, más allá de que ocurran en la misma región?

## Hechos y contraste
- [InfoProbidad, declaración 1268220 del 29-07-2024](https://www.infoprobidad.cl/Declaracion/Declaracion?ID=1268220) registra a EVELYN VIRGINIA MORA GALLEGOS como concejal de Padre Las Casas, fecha de asunción 28-06-2021. Declara derecho en COFFE BREAK SR LIMITADA, RUT 76.494.088-1, campo «Cantidad / Porcentaje» 10, no controladora, adquirido el 29-06-2023. El campo no permite por sí solo interpretar el 10 como porcentaje. La declaración es una foto, no prueba permanencia de la titularidad.
- El oro (consulta adjunta, por orden primaria y ventana `during`) identifica nueve órdenes a Pucón y Freire desde el 05-08 al 03-12-2024, $45.930.107 nominales (1.212,10 UF sumadas a la fecha de cada orden). Cuatro de Freire suman $16.261.265 (429,82 UF) y cinco de Pucón $29.668.842 (782,28 UF). Las nueve figuran aceptadas y procedentes de licitación pública. El conjunto es una señal del oro, no se cotejaron individualmente las nueve fuentes primarias. `during` expresa la ventana que la declaración acredita, no prueba continua del cargo ni de tenencia.
- [Orden 2388-413-SE24](https://www.mercadopublico.cl/PurchaseOrder/Modules/PO/DetailsPurchaseOrder.aspx?codigoOC=2388-413-SE24): Pucón, 03-12-2024, aceptada, $7.325.640 (191,34 UF en el oro), raciones escolares; licitación 2387-62-LP24. [Orden 3935-304-SE24](https://www.mercadopublico.cl/PurchaseOrder/Modules/PO/DetailsPurchaseOrder.aspx?codigoOC=3935-304-SE24): Freire, 02-10-2024, aceptada, $4.235.941 (111,71 UF), alimentación internado; licitación 3935-4-LQ23. Ambas fichas indican proveedor Coffe Break SR Ltda., RUT 76.494.088-1, y razón social Alimenta Limitada. El RUT coincide con la DIP, pero la distinta razón social merece cautela; no se revisó acto societario que explique el cambio.
- La consulta de `purchase_order` por ese RUT y comprador cuyo nombre contiene PADRE y CASAS no devolvió filas. No demuestra ausencia fuera de la cobertura del oro o de variantes del nombre.
- [Registro Subdere AMZOMA](https://registroasociaciones.subdere.gov.cl/amzoma) la lista como directora y relaciona Padre Las Casas y Temuco; no documenta competencia sobre las compras de Freire o Pucón ni vigencia específica al momento de las órdenes. Las búsquedas por nombre, sociedad y municipios no aportaron un acto de intervención.

## Explicación legítima y límites
La sociedad podía prestar alimentación a otros municipios mediante licitaciones públicas; las dos órdenes examinadas describen raciones, congruentes con el giro alimentario declarado. No hay documento que acredite que Mora evaluó, adjudicó o ejecutó esas compras. Tampoco se comprobó su participación exacta y continuada, el cese o permanencia precisa al 03-12-2024, ni que todas las órdenes estén pagadas. La suma de órdenes no es ingreso personal ni prueba de pago. No se inspeccionó íntegramente cada expediente.

## Decisión
Descartada: las compras examinadas son de organismos distintos, de licitación pública y sin nexo funcional concreto ni intervención individual acreditada; la materialidad agregada del oro por sí sola no basta. Reabrir ante expediente primario de intervención o competencia concreta en esas licitaciones, compra material de Padre Las Casas con nexo funcional, o acto que acredite un beneficio no ordinario. La coincidencia de RUT y la diferencia de razón social deben cotejarse con registro societario coetáneo antes de una atribución más fuerte.

## Reproducción
`ec-gold-sql consultas/evelyn-mora-coffe-break-pucon-freire-202412-1.sql`. Comprobación adicional: `SELECT buyer_name,count(*) FROM purchase_order WHERE supplier_rut='76494088' AND upper(buyer_name) LIKE '%PADRE%CASAS%' GROUP BY buyer_name` (cero filas). Semilla: `declared_supply` con al menos dos órdenes, dos compradores y monto durante entre $20 y $50 millones, excluyendo ampliamente difundidas; se revisó apellido en índice antes de elegir.
