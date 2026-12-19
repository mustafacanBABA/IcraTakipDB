-- Birden fazla finans hareketi olan dosyalari gruplama
SELECT DosyaID,
       COUNT(*) AS Hareket_Sayisi,
       SUM(Tutar) AS Toplam_Tutar
FROM FinansHareket
GROUP BY DosyaID
HAVING COUNT(*) > 1;
