-- Hic dosyasi olmayan Bursa dairesi dahil tum daireleri ve varsa dosyalarini listeleme
SELECT IcraDosya.EsasNo,
       IcraDosya.ToplamAlacak,
       IcraDairesi.DaireAdi,
       IcraDairesi.Sehir
FROM IcraDosya
RIGHT JOIN IcraDairesi ON IcraDosya.DaireID = IcraDairesi.DaireID;
