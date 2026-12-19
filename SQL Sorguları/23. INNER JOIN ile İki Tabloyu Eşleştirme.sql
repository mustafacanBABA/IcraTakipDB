-- Yalnizca bir icra dairesine bagli dosyalari daire bilgileriyle birlestirme
SELECT IcraDosya.EsasNo,
       IcraDosya.ToplamAlacak,
       IcraDosya.Durum,
       IcraDairesi.DaireAdi,
       IcraDairesi.Sehir
FROM IcraDosya
INNER JOIN IcraDairesi ON IcraDosya.DaireID = IcraDairesi.DaireID;
