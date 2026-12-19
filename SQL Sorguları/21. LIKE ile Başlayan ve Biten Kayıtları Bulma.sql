-- Adi 'A' ile baslayan veya 'a' ile biten taraflari listeleme
SELECT TarafID, AdSoyad
FROM Taraf
WHERE AdSoyad LIKE 'A%' OR AdSoyad LIKE '%a';
