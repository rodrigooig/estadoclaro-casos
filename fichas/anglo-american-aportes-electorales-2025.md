# Anglo American: aportes electorales 2025

- Estado: **abierta**. Investigación a demanda, 20-12-2026.
- Pregunta: ¿existen aportes de Anglo American o aportes personales identificables de personas vinculadas, en las últimas elecciones chilenas?

## Hallazgos y alcance

Servel señala que se prohíben aportes de personas jurídicas a campañas: https://servel.cl/campanas-electorales/financiamiento-de-campana . Esa prohibición no prueba ausencia de aportes indirectos.

Se descargaron y examinaron las columnas «Nombre aportante» de los libros oficiales [primera vuelta y parlamentarias, corte 28-11-2025](https://repodocgastoelectoral.blob.core.windows.net/public/Presidencial_Parlamentaria_2025/Definitivas/Reporte_Aportes_DEFINITIVAS_2025.xlsx), [segunda vuelta, corte 19-12-2025](https://repodocgastoelectoral.blob.core.windows.net/public/Presidencial_Parlamentaria_2025/segunda_votacion/Reporte_Aportes_segunda_votacion_presidencial.xlsx), y [precandidaturas y primarias, cortes 22-08 y 04-07-2025](https://repodocgastoelectoral.blob.core.windows.net/public/Presidencial_Parlamentaria_2025/Primarias/Reporte_Aportes_PRIMARIAS_2025.xlsx). Los dos primeros están vinculados por el [portal oficial](https://www.servel.cl/campanas-electorales-elecciones-presidencial-y-parlamentarias/). La búsqueda normalizó mayúsculas y tildes y exigió todos los términos de cada par nombre-apellido; no busca todos los trabajadores ni variantes de nombres.

No se halló «Anglo American» en la columna de aportante. Tampoco se hallaron coincidencias atribuibles de Patricio Hidalgo, Carlos Espinoza, Claudia Garrido, Benjamín Martinich, Felipe Rau, Juan Schaeffer, Juan Somavía o María Vallenilla. En segunda vuelta aparece Carlos Enrique Sánchez Espinoza: solo coincidencia de términos, sin base para identificarlo con Carlos Espinoza de Anglo American. Los libros incluyen aportes menores sin publicidad con nombre «-»; no permiten revisar esas identidades.

La empresa identificó los roles de [Hidalgo, Espinoza y Rau](https://chile.angloamerican.com/es-es/medios/noticias/pr-2025/2025-06-27) y de [Garrido y Martinich](https://chile.angloamerican.com/es-es/medios/noticias/pr-2025/2025-04-03). El [reporte empresarial de 2025, p. 2](https://chile.angloamerican.com/~/media/Files/A/Anglo-American-Group-v9/Chile/medios/3er-reporte-consejo-de-sostenibilidad-y-cuenta-publica-biodiversidad.pdf) identifica a Schaeffer, Somavía y Vallenilla. Un eventual aporte personal no equivale por sí mismo a aporte empresarial ni acredita influencia o infracción.

Consulta independiente al gold con build_date 2026-12-18T15:44:50+00:00: `select election_key, contributor_name, account_label, document_date, amount_clp from campaign_income where upper(contributor_name) like '%ANGLO%AMERICAN%'` devolvió cero filas; universo 2024 y 2025, sin identificar aportes no públicos y sujeto a cobertura del gold.

Como pista histórica independiente, [CIPER, 14-05-2025](https://ciperchile.cl/2025/05/14/procultura-fondos-que-el-fiscal-cooper-sostiene-que-se-habrian-desviado-a-la-campana-de-boric-no-eran-recursos-publicos) documentó aportes de Anglo American a proyectos culturales de Procultura y señaló que en la carpeta investigativa examinada no había rastro de que el dinero asociado llegase a la candidatura de 2021; no es evidencia de aporte electoral y no corresponde atribuirlo como tal.

## Hipótesis y pendientes

Hipótesis no acreditada: aportes indirectos mediante terceros u otras entidades. Falta identificar de forma completa representantes, directivos y accionistas durante 2025 y confirmar identidad plena de cualquier coincidencia; cotejar rendiciones finales y eventuales informes o resoluciones de fiscalización, así como fuentes de origen de fondos o intervención corporativa. En caso de investigar 2024, revisar libros originales y sus cortes. Nunca convertir un vínculo laboral en origen empresarial del dinero.
