-- Dairesi olmayan dosya dahil tum dosyalari ve varsa daire bilgilerini listeleme
SELECT IcraDosya.EsasNo,
       IcraDosya.ToplamAlacak,
       IcraDosya.Durum,
       IcraDairesi.DaireAdi,
       IcraDairesi.Sehir
FROM IcraDosya
LEFT JOIN IcraDairesi ON IcraDosya.DaireID = IcraDairesi.DaireID;
