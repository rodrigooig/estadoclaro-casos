-- Oro solo lectura; corte 2026-12-03T02:20:48+00:00.
SELECT * FROM campaign_self_supply WHERE campaign_id = '2ab6c0adf0f742277ef4409a4c3d75d9';
SELECT * FROM campaign_expense WHERE campaign_id = '2ab6c0adf0f742277ef4409a4c3d75d9' ORDER BY document_date;
SELECT * FROM campaign WHERE campaign_id = '2ab6c0adf0f742277ef4409a4c3d75d9';
SELECT * FROM declaration WHERE declaration_id = 'declaracion_baa202435890d17f5683066330d75cfc';
SELECT * FROM company WHERE asset_id = 'accionDerecho_cabcbb42e12404f2550e0446a5b60c84';
SELECT * FROM uf_series WHERE date IN ('2025-11-14', '2025-11-16');
