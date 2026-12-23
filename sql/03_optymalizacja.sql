CREATE INDEX IF NOT EXISTS idx_zam_data_kwota
ON zamowienia(data_zam, kwota) WHERE kwota > 400;

CREATE INDEX IF NOT EXISTS idx_zam_klient
ON zamowienia(klient_id);

CREATE INDEX IF NOT EXISTS idx_klienci_miasto
ON klienci(miasto);

ANALYZE klienci;
ANALYZE zamowienia;

EXPLAIN ANALYZE
SELECT id, klient_id, kwota, data_zam
FROM zamowienia
WHERE data_zam >= '2025-01-01'
AND data_zam < '2026-01-01'
AND kwota > 400;

EXPLAIN ANALYZE
SELECT k.email, COUNT(z.id) AS ile_zamowien
FROM klienci k
LEFT JOIN zamowienia z ON z.klient_id = k.id
WHERE k.miasto = 'Rzeszów'
GROUP BY k.id, k.email;
