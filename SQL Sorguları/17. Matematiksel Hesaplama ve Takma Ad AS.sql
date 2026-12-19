-- Acik dosyalarda %10 vekalet ucreti ve %20 faizli toplami hesaplama
SELECT EsasNo,
       ToplamAlacak,
       (ToplamAlacak * 0.10) AS Vekalet_Ucreti,
       (ToplamAlacak * 1.20) AS Faizli_Toplam
FROM IcraDosya
WHERE Durum = 'Acik';
