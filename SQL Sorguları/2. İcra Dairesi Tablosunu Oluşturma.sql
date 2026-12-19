-- Icra dairesi tablosunu olusturma
CREATE TABLE IcraDairesi
(
    DaireID INT PRIMARY KEY,
    DaireAdi VARCHAR(100) NOT NULL UNIQUE,
    Sehir VARCHAR(50) NOT NULL
);
