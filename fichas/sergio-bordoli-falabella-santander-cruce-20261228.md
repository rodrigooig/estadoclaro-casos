# Sergio Bordoli: discrepancia de identidad societaria en cruce — descartada

**Pregunta decisiva.** ¿La coincidencia del RUT de Falabella Retail con una declaración de Sergio Rafael Francisco Bordoli Vergara acredita una participación suya en el proveedor y un nexo con decisiones del Gobierno Regional de Atacama?

## Hechos y fuentes

- [InfoProbidad, 11-04-2022](https://www.infoprobidad.cl/Declaracion/BuscarDeclaracion?declaracion=bed2e88b6a446b5ee4a9f2328d3d829b): Bordoli se identifica como consejero regional de Atacama. Bajo «Comunidades, sociedades, empresas» figura «-BANCO SANTANDER» con RUT 77.261.280-K, giro bancario, cantidad/porcentaje 1025408 y calidad de controlador «NO». El campo de cantidad no se interpreta como porcentaje.
- [InfoProbidad, 18-12-2018](https://www.infoprobidad.cl/Declaracion/BuscarDeclaracion?declaracion=dbd22632d27325aa9040c8d950b7978d) también asocia el nombre «-BANCO SANTANDER», giro bancario y ese mismo RUT. La fuente dice «Concejal» y Gobierno Regional de Atacama; se conserva la discrepancia del cargo, sin resolverla por el texto del formulario.
- [Falabella.com, términos de uso](https://www.falabella.com/falabella-cl/page/terminos-condiciones-uso-falabellacom) identifica Falabella Retail S.A. con ese RUT; la misma identidad figura en el [registro de personas jurídicas receptoras de fondos públicos](https://registros19862.gob.cl/institucion/77261280/ficha), cuyo resultado de búsqueda se recuperó pero cuyo cuerpo devolvió error 502. La discrepancia nombre/RUT de la DIP impide decidir cuál era el emisor efectivamente poseído: no se supone cuál campo está equivocado.
- Oro, corte `2026-12-25T16:26:28+00:00`, consultas `consultas/sergio-bordoli-falabella-santander-cruce-20261228-{1,2}.sql`: `declared_supply` agrupa 145 órdenes por $1.047.369.420 y 38.700,47 UF, cero misma institución, bajo el RUT de Falabella y una etiqueta procedente de una declaración anterior. Es un **cruce exploratorio no cotejado orden por orden**, no prueba que el declarante tuviera participación en el proveedor ni recibiera esos montos. `declared_supply_order` no devuelve detalle de esta persona; no se atribuye la lista agregada como órdenes verificadas de una ventana concreta.
- En las órdenes guardadas del proveedor, la búsqueda por comprador «ATACAMA» devolvió tres órdenes de la Delegación Presidencial Regional de Atacama en 2017, comprador distinto del gobierno regional, entre otras más antiguas; no se cotejaron en la fuente primaria ni se afirma que pertenezcan al agregado. La coincidencia geográfica no acredita vínculo funcional.
- Los libros locales definitivos Servel 2024 y 2025 fueron revisados por apellido: las coincidencias observadas son otros nombres; no se atribuye ningún registro de homónimo al declarante.

## Explicación legítima y límites

Una discrepancia de identificación o transcripción en la declaración es una explicación plausible, no demostrada. La DIP de 2022 declara un interés bancario no controlador; el RUT corresponde, según la fuente de la empresa, a otra razón social. La versión de 2017 que el oro nombra Falabella no se reabrió en primaria. No se identificó un acto que vincule al funcionario con una compra; no se revisaron todos los expedientes ni se concluye que no exista.

## Decisión

**Descartada:** la identidad del interés y el vínculo con el proveedor no quedan acreditados por las primarias; no hay nexo funcional o intervención documentados. **Reabrir** con fuente societaria contemporánea o rectificación que identifique inequívocamente el emisor y la participación al momento de una compra, y expediente que documente intervención o nexo funcional concreto.
