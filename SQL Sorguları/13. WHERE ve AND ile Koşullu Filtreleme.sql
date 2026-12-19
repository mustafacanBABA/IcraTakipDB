-- Durumu Acik ve alacagi 50.000 TL'den buyuk dosyalari listeleme
SELECT *
FROM IcraDosya
WHERE Durum = 'Acik' AND ToplamAlacak > 50000;
