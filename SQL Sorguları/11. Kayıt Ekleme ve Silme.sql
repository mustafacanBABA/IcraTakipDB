-- Gecici icra dairesi kaydi ekleme ve geri silme
INSERT INTO IcraDairesi (DaireID, DaireAdi, Sehir)
VALUES (99, 'Yildirim 1. Icra Dairesi', 'Bursa');

DELETE FROM IcraDairesi WHERE DaireID = 99;
