-- Corte 2026-12-25T16:26:28+00:00. Ejecutar con ec-gold-sql.
SELECT date,value,round(3085000/value,2) AS valor_uf FROM uf_series WHERE date='2017-03-28';
