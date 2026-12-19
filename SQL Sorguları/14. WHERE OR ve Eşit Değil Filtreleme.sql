-- Alacagi 100.000 TL'den kucuk veya Hacizde olup Kapali olmayan dosyalari listeleme
SELECT EsasNo, ToplamAlacak, Durum
FROM IcraDosya
WHERE (ToplamAlacak < 100000 OR Durum = 'Hacizde')
  AND Durum != 'Kapali';
