# José Miguel Sepúlveda García — Banco de Chile / Municipalidad de Zapallar (2017–2018)

## Pregunta decisiva
¿La tenencia accionaria que José Miguel Sepúlveda García declaró en Banco de Chile y las órdenes de cuenta corriente emitidas por la Municipalidad de Zapallar durante el período hacen una relación material y funcionalmente relevante que merezca un caso para el editor?

## Identidad y declaración
- InfoProbidad identifica al declarante como **José Miguel Sepúlveda García**, notario del Poder Judicial, con oficio en Calama. La declaración primaria localizada, de 27-03-2018, consigna cargo «Notario», organismo «Poder Judicial» y asunción 13-06-1987. [InfoProbidad, declaración de 27-03-2018](https://www.infoprobidad.cl/Declaracion/BuscarDeclaracion?declaracion=ca7cbfb74525d1f3356de6fcb1731563).
- En el oro, la declaración 5004522 (05-04-2017) registra Banco de Chile (RUT 97.004.000-5), tipo ACCION, 69.424 acciones y `is_controlling=true`; la declaración 5009388 (20-12-2017) mantiene ese dato. El cruce registra 96 declarantes para esa sociedad. En las declaraciones posteriores observadas, se registran 694 acciones y `is_controlling=false`.
- La fuente primaria de InfoProbidad localizada es la DIP del 27-03-2018, que confirma identidad, cargo y organismo; no permitió corroborar en esta corrida el detalle completo de las DIP 2017 ni esclarecer el cambio 69.424 → 694. No se interpreta como venta, error ni prueba de control económico. La condición accionaria efectiva y su significación no quedan verificadas contra la DIP primaria de 2017.

## Órdenes primarias y causal
Mercado Público permite abrir las fichas por código y valida proveedor, comprador, fechas, objeto, causal y monto:
- [5325-455-SE17](https://www.mercadopublico.cl/PurchaseOrder/Modules/PO/DetailsPurchaseOrder.aspx?codigoOC=5325-455-SE17), 02-11-2017: «Servicio de Cuentas Corrientes Bancarias», Banco de Chile (RUT 97.004.000-5) a la Municipalidad de Zapallar (RUT 69.050.400-6), causal **prórroga de contrato de suministro/servicio o servicios conexos**, $1.
- [5325-399-SE17](https://www.mercadopublico.cl/PurchaseOrder/Modules/PO/DetailsPurchaseOrder.aspx?codigoOC=5325-399-SE17), 08-01-2018: mismo objeto, proveedor y comprador, misma causal, $1.
- [5325-136-SE18](https://www.mercadopublico.cl/PurchaseOrder/Modules/PO/DetailsPurchaseOrder.aspx?codigoOC=5325-136-SE18), 16-04-2018: mismo servicio, proveedor y comprador, misma causal, $1.
- [5325-272-SE18](https://www.mercadopublico.cl/PurchaseOrder/Modules/PO/DetailsPurchaseOrder.aspx?codigoOC=5325-272-SE18), 12-09-2018: prórroga por un mes, misma causal, UF 72 (ficha Mercado Público). El oro refleja CLP $1.954.455 y 71,53 UF.

Las tres órdenes por $1 están descritas como órdenes para formalizar/renovar el servicio; no representan el precio del contrato. La orden material localizada es la prórroga mensual por UF 72. No sumar más órdenes ni montos a partir de la salida agregada sin cotejar anexos: la ficha de la orden 2018-09 remite a adjuntos, pero no se revisó contrato principal ni acto de adjudicación.

## Servel y contraste
La búsqueda por identidad en `campaign` del oro no devolvió filas. No se halló relación electoral pertinente para esta pista; esto no equivale a una búsqueda exhaustiva en registros externos de candidaturas sin cruce.

## Explicación legítima más fuerte
La compra descrita es un servicio bancario ordinario de cuentas corrientes de la Municipalidad de Zapallar al Banco de Chile. La autoridad declarada era notario en Calama, bajo Poder Judicial, no funcionario de la municipalidad compradora; no aparece institución común, una función de compra municipal, una intervención del notario, ni evidencia de un beneficio individual distinto de su participación minoritaria/accionaria en un banco con 96 declarantes en el cruce. Que la tenencia y el contrato coincidan temporalmente no prueba intervención ni beneficio personal. La causal de prórroga por servicios conexos es un dato que exigiría mirar el contrato para evaluar continuidad, pero no convierte por sí sola el servicio bancario en una operación vinculada al notario.

## Decisión: descartada
No supera la pregunta de interés público funcional (Decisión editorial 2): el nexo entre notaría en Calama y contratación bancaria de Zapallar no está documentado, y la tenencia no acredita control del proveedor ni una ventaja personal atribuible. La verificación primaria de la orden acredita una compra municipal de servicio bancario ordinario y una prórroga mensual de 72 UF, más tres órdenes formales de $1; no hay evidencia que la vuelva anómala. No se prepara borrador.

Reabrir solo con documento primario de contratación o competencia que vincule a Sepúlveda con la decisión/gestión de la compra, evidencia de prestación o pago personal, o prueba de un interés accionarial/controlante sustancial vigente y funcionalmente conectado. Para evaluar la continuidad del servicio, revisar los anexos de la OC 5325-272-SE18 y el contrato/acto original de adjudicación. También reabrir el dato patrimonial si se obtiene la DIP primaria 05-04-2017/20-12-2017 y se comprueba una discrepancia material no explicada en la serie.

## Consultas y fuentes
- SQL reproducible: `consultas/jose-miguel-sepulveda-garcia-banco-chile-zapallar-2017-1.sql` (oro de solo lectura, corte indicado arriba).
- Primarias: InfoProbidad (URL arriba) y fichas oficiales de Mercado Público, OCs listadas arriba.
- Servel: tabla `campaign` del oro, búsqueda exacta del nombre; 0 filas.
- Corte del oro: `meta.build_date = 2026-11-27T21:06:24+00:00`.
