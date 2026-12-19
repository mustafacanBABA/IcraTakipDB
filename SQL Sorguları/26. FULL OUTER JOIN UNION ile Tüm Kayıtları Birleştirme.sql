-- Hem dairesiz dosyayi hem dosyasiz daireyi tek tabloda birlestirme
SELECT IcraDosya.EsasNo, IcraDosya.ToplamAlacak, IcraDairesi.DaireAdi, IcraDairesi.Sehir
FROM IcraDosya
LEFT JOIN IcraDairesi ON IcraDosya.DaireID = IcraDairesi.DaireID
UNION
SELECT IcraDosya.EsasNo, IcraDosya.ToplamAlacak, IcraDairesi.DaireAdi, IcraDairesi.Sehir
FROM IcraDosya
RIGHT JOIN IcraDairesi ON IcraDosya.DaireID = IcraDairesi.DaireID;
