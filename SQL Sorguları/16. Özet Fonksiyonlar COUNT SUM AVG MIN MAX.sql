-- Toplam dosya sayisi, toplam, ortalama, en dusuk ve en yuksek alacagi hesaplama
SELECT COUNT(*) AS Toplam_Dosya,
       SUM(ToplamAlacak) AS Genel_Toplam_Alacak,
       AVG(ToplamAlacak) AS Ortalama_Alacak,
       MIN(ToplamAlacak) AS En_Dusuk_Alacak,
       MAX(ToplamAlacak) AS En_Yuksek_Alacak
FROM IcraDosya;
