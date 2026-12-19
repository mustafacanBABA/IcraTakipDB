-- Tum icra dosyalarini toplam alacaga gore kucukten buyuge siralama
SELECT EsasNo, ToplamAlacak, Durum
FROM IcraDosya
ORDER BY ToplamAlacak ASC;
