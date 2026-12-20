# Evelyn Mora y Coffe Break: Pucón y Freire

**Estado: descartada.** Fecha: 2026-12-20.

## Pregunta decisiva
¿Las órdenes a la sociedad declarada por Evelyn Virginia Mora Gallegos tienen una conexión funcional documentada con su cargo municipal en Padre Las Casas, o una anomalía concreta que justifique remitirlas al editor?

## Hechos
- [InfoProbidad, DIP del 29-07-2024](https://www.infoprobidad.cl/Declaracion/BuscarDeclaracion?declaracion=e4b2fdeb6d1ba6c62a23ee7e6a3c38a1) identifica a Mora como concejal de Padre Las Casas, con asunción declarada el 28-06-2021. Declara derechos en Coffe Break SR Limitada, RUT 76.494.088-1, adquiridos el 29-06-2023, cantidad/porcentaje 10 y sin calidad de controladora. El campo mixto no permite convertir 10 inequívocamente a porcentaje. El [acta municipal del 04-06-2024](https://padrelascasas.cl/transparencia_activa_plc/Otros%20Antecedentes/Actas%20de%20Concejo%20Municipal/actas_sesiones/ACTA%20SESION%20ORDINARIA%20N106%20DEL%2004.06.24.pdf) confirma su asistencia como concejala.
- En el oro con corte `meta.build_date = 2026-12-18T15:44:50+00:00`, la consulta adjunta enlaza nueve órdenes únicas aceptadas de Pucón y Freire, enviadas entre 05-08 y 03-12-2024: $45.930.107, suma de UF de cada fecha 1.212,10. Las nueve aparecen provenientes de licitación pública. Son montos de órdenes, no prueba de pagos; una DIP es una foto, no prueba ininterrumpida de titularidad.
- Se cotejaron dos fuentes primarias, no las nueve: [OC 2388-223-SE24](https://www.mercadopublico.cl/PurchaseOrder/Modules/PO/DetailsPurchaseOrder.aspx?codigoOC=2388-223-SE24), Pucón, 05-08-2024, aceptada, $5.860.512 (155,98 UF), raciones escolares, licitación 2387-62-LP24; y [OC 3935-209-SE24](https://www.mercadopublico.cl/PurchaseOrder/Modules/PO/DetailsPurchaseOrder.aspx?codigoOC=3935-209-SE24), Freire, 12-08-2024, aceptada, $4.057.898 (107,94 UF), alimentación de internado, licitación 3935-4-LQ23. Ambas muestran proveedor Coffe Break SR Ltda., razón social Alimenta Limitada y el mismo RUT de la DIP.
- Consulta independiente de `purchase_order` para ese RUT y nombre de comprador que contenga `PADRE LAS CASAS`: cero filas en el oro. No demuestra inexistencia universal de compras ni cubre nombres alternativos.

## Explicación legítima y límites
Las dos órdenes revisadas compran alimentación a una empresa cuyo giro declarado es alimentación; proceden de licitaciones públicas de otros municipios. Es compatible con una actividad comercial ordinaria. La licitación pública no prueba por sí sola regularidad. No se halló acto que vincule a Mora con la decisión de Pucón o Freire, ni financiamiento de Padre Las Casas; no se revisaron todos los expedientes ni todos los contratos de su municipio. No se infiere que hubiera intervención ni que estuviera prohibido contratar.

## Decisión
Descartada: no se acreditó nexo funcional ni anomalía concreta y los compradores no son el organismo del cargo. La suma solo está verificada en el oro y dos órdenes se cotejaron en la primaria, insuficiente para sostener el patrón completo como hecho editorial. Reabrir con expediente primario que acredite intervención, financiamiento o coordinación vinculada al cargo, o una compra material del propio municipio con titularidad contemporánea.

## Reproducción
`ec-gold-sql consultas/evelyn-mora-coffe-break-pucon-freire-20261220-1.sql`. Para buscar el comprador propio: `SELECT order_code,sent_date,buyer_name,amount_clp,amount_uf,status,route FROM purchase_order WHERE supplier_rut='76494088' AND buyer_name ILIKE '%PADRE LAS CASAS%' ORDER BY sent_date;`.
