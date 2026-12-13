# Roberto Winter: corrección de actividad declarada y órdenes posteriores

## Pregunta decisiva
¿La declaración vigente dice actividad de abogado no remunerada y terminó en 2024 el historial de órdenes del RUT antes declarado?

## Hechos y fuentes
- [DIP 5114105 del 31-03-2026](https://www.infoprobidad.cl/Declaracion/Declaracion?ID=5114105): nombre completo, conservador y archivero en Angol, asunción 31-01-2025; actividad profesional de abogado actual clasificada «Remunerada», entidad reservada. En 2026 declara DPW y no la EIRL.
- [DIP 5005336 del 10-05-2017](https://www.infoprobidad.cl/Declaracion/Declaracion?ID=5005336): notario en Temuco; declara como controlador Roberto M. Winter Perez Asesorías Jurídicas E.I.R.L., RUT 76.256.614-1, y DPW Defensa Penal Ltda., RUT 76.432.361-0. Los campos 100 y 50 son «Cantidad / Porcentaje», no se atribuye porcentaje.
- [OC 1882-41-SE21](https://www.mercadopublico.cl/PurchaseOrder/Modules/PO/DetailsPurchaseOrder.aspx?codigoOC=1882-41-SE21), 03-01-2022, Defensoría, $405.000.000 (13.061,69 UF), recepción conforme, licitación, proveedor mismo RUT como Roberto M. Winter Perez EIRL. La DIP de 2017 no prueba titularidad en 2022.
- [OC 1882-48-SE24](https://www.mercadopublico.cl/PurchaseOrder/Modules/PO/DetailsPurchaseOrder.aspx?codigoOC=1882-48-SE24), 23-12-2024, $587.520.000 (15.301,24 UF), recepción conforme, licitación: el mismo RUT con razón social Winter Asesorías Jurídicas Limitada.
- [OC 1882-12-TD26](https://www.mercadopublico.cl/PurchaseOrder/Modules/PO/DetailsPurchaseOrder.aspx?codigoOC=1882-12-TD26), 01-04-2026, $26.400.000 (662,62 UF), recepción conforme, trato directo por especialización: mismo RUT, razón social Asesorías Jurídicas Carolina Andrea María Sandoval Flores E.I.R.L. No se atribuye la orden a Winter. Oro al 2026-12-12T02:23:16+00:00, consulta reproducible `consultas/roberto-winter-declaracion-actividad-correccion-20261213-1.sql`.

## Explicación legítima y límites
Comprador distinto al Poder Judicial, servicios de defensa pública y licitación en los dos ejemplos históricos. La empresa podría haber cambiado de titular o forma; distintos nombres no prueban fecha ni naturaleza del cambio. Sin documentos de propiedad contemporánea no se atribuyen las órdenes posteriores a la persona ni se concluye infracción. La participación declarada en 2017 no acredita continuidad. La fuente de la frase que se corrige es la DIP, no evidencia independiente de ingresos.

## Decisión
**correccion lista**: corregir la afirmación contraria a la DIP y la afirmación sobre última orden, conservando contexto de compras y explicitando que el mismo RUT no acredita titularidad contemporánea. La versión publicada confunde además el campo combinado cantidad/porcentaje con un porcentaje. La afirmación más débil del texto anterior es la continuidad de la titularidad; la corrección no depende de ella. Destino `casos/negocios_estado/winter-perez-defensoria-penal-publica.md`.

## Decisión editorial (2026-12-13): publicado

Se publica la corrección: la DIP 5114105 registra la actividad profesional de Roberto Maximiliano Winter Pérez como remunerada, no como no remunerada.
La DIP 5005336 registra en 2017 el RUT 76.256.614-1 y la calidad de controlador, sin acreditar continuidad de titularidad.
Mercado Público registra las órdenes 1882-41-SE21 y 1882-48-SE24 por $405.000.000 y $587.520.000, y la 1882-12-TD26 posterior por $26.400.000, con otra razón social para el mismo RUT.
El texto corrige las afirmaciones previas y no atribuye la orden de 2026 ni la titularidad contemporánea a Winter.

PR: https://github.com/rodrigooig/estadoclaro-casos/pull/563
