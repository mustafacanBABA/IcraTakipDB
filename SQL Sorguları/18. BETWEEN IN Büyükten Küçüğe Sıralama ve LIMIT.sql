-- 50.000-200.000 TL arasi Acik veya Hacizde dosyalardan en yuksek ilk 3 kaydi getirme
SELECT EsasNo, ToplamAlacak, Durum
FROM IcraDosya
WHERE (ToplamAlacak BETWEEN 50000 AND 200000)
  AND Durum IN ('Acik', 'Hacizde')
ORDER BY ToplamAlacak DESC
LIMIT 3;
