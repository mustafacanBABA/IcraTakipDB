-- 1005 numarali dosyanin durumunu guncelleme ve eski haline getirme
UPDATE IcraDosya SET Durum = 'Hacizde' WHERE DosyaID = 1005;
UPDATE IcraDosya SET Durum = 'Acik' WHERE DosyaID = 1005;
