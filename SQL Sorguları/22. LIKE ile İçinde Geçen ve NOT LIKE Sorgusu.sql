-- Icinde 'an' gecen veya 2. harfi 'a' olan, avukat olmayan taraflari listeleme
SELECT TarafID, AdSoyad
FROM Taraf
WHERE (AdSoyad LIKE '%an%' OR AdSoyad LIKE '_a%')
  AND AdSoyad NOT LIKE 'Av.%';
